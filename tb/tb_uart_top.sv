
`timescale 1ns/1ps

module tb_uart_top;
    initial begin
        $dumpfile("sim/uart_top.vcd");
        $dumpvars(0, tb_uart_top);
    end

    reg clk;
    reg rst_n;

    // AXI write address
    reg [7:0] AWADDR;
    reg AWVALID;
    wire AWREADY;

    // AXI write data
    reg [31:0] WDATA;
    reg [3:0] WSTRB;
    reg WVALID;
    wire WREADY;

    // AXI write response
    wire [1:0] BRESP;
    wire BVALID;
    reg BREADY;

    // AXI read address
    reg [7:0] ARADDR;
    reg ARVALID;
    wire ARREADY;

    // AXI read data
    wire [31:0] RDATA;
    wire [1:0] RRESP;
    wire RVALID;
    reg RREADY;

    // UART interface
    wire uart_txd;
    wire uart_rxd;
    wire irq;

    // Loopback connection
    assign uart_rxd = uart_txd;

    integer timeout_count;
    integer irq_seen;

    reg [31:0] read_value;
    // BURST SCOREBOARD TEST

    reg burst_monitor = 0;
    reg [7:0] burst_expected [0:4];
    integer burst_received = 0;
    integer burst_i;
    integer burst_wait;

    initial begin
        burst_expected[0] = 8'h12;
        burst_expected[1] = 8'h34;
        burst_expected[2] = 8'h56;
        burst_expected[3] = 8'h78;
        burst_expected[4] = 8'h9A;
    end

    always @(posedge clk) begin
        if (burst_monitor && dut.rx_valid) begin

            if (burst_received >= 5) begin
                $display("FAIL: Unexpected extra RX byte");
                $finish;
            end

            if (dut.rx_data !== burst_expected[burst_received]) begin
                $display("FAIL: Burst byte %0d expected %h received %h",
                         burst_received,
                         burst_expected[burst_received],
                         dut.rx_data);
                $finish;
            end

            $display("PASS: Burst RX[%0d] = %h",
                     burst_received, dut.rx_data);

            burst_received = burst_received + 1;
        end
    end



    // --------------------------------------------
    // DUT INSTANTIATION
    // --------------------------------------------

    uart_top dut (

        .clk(clk),
        .rst_n(rst_n),

        .AWADDR(AWADDR),
        .AWVALID(AWVALID),
        .AWREADY(AWREADY),

        .WDATA(WDATA),
        .WSTRB(WSTRB),
        .WVALID(WVALID),
        .WREADY(WREADY),

        .BRESP(BRESP),
        .BVALID(BVALID),
        .BREADY(BREADY),

        .ARADDR(ARADDR),
        .ARVALID(ARVALID),
        .ARREADY(ARREADY),

        .RDATA(RDATA),
        .RRESP(RRESP),
        .RVALID(RVALID),
        .RREADY(RREADY),

        .uart_rxd(uart_rxd),
        .uart_txd(uart_txd),

        .irq(irq)

    );

    // --------------------------------------------
    // CLOCK GENERATION: 100 MHz
    // --------------------------------------------

    always #5 clk = ~clk;

    // --------------------------------------------
    // INTERRUPT MONITOR
    // --------------------------------------------

    always @(posedge clk) begin

        if (irq)
            irq_seen = 1;

    end

    // --------------------------------------------
    // AXI WRITE TASK
    // --------------------------------------------

    task axi_write;

        input [7:0] address;
        input [31:0] data;

        begin

            @(negedge clk);

            AWADDR  = address;
            AWVALID = 1'b1;

            WDATA   = data;
            WSTRB   = 4'b1111;
            WVALID  = 1'b1;

            // Wait for both channels to be ready
            while (!(AWREADY && WREADY))
                @(negedge clk);

            @(posedge clk);
            @(negedge clk);

            AWVALID = 1'b0;
            WVALID  = 1'b0;

            // Wait for write response
            timeout_count = 0;

            while (!BVALID && timeout_count < 100) begin
                @(negedge clk);
                timeout_count = timeout_count + 1;
            end

            if (!BVALID) begin
                $display("FAIL: AXI write timeout at address %h",
                         address);
                $finish;
            end

            if (BRESP !== 2'b00) begin
                $display("FAIL: AXI write response at address %h",
                         address);
                $finish;
            end

            BREADY = 1'b1;

            @(posedge clk);
            @(negedge clk);

            BREADY = 1'b0;

        end

    endtask

    // --------------------------------------------
    // AXI READ TASK
    // --------------------------------------------

    task axi_read;

        input [7:0] address;
        output [31:0] data;

        begin

            @(negedge clk);

            ARADDR  = address;
            ARVALID = 1'b1;

            while (!ARREADY)
                @(negedge clk);

            @(posedge clk);
            @(negedge clk);

            ARVALID = 1'b0;

            // Wait for read response
            timeout_count = 0;

            while (!RVALID && timeout_count < 100) begin
                @(negedge clk);
                timeout_count = timeout_count + 1;
            end

            if (!RVALID) begin
                $display("FAIL: AXI read timeout at address %h",
                         address);
                $finish;
            end

            if (RRESP !== 2'b00) begin
                $display("FAIL: AXI read response at address %h",
                         address);
                $finish;
            end

            data = RDATA;

            RREADY = 1'b1;

            @(posedge clk);
            @(negedge clk);

            RREADY = 1'b0;

        end

    endtask

    // --------------------------------------------
    // UART LOOPBACK TEST TASK
    // --------------------------------------------

    task uart_loopback_test;

        input [7:0] test_byte;

        reg [31:0] received_data;

        begin

            $display("INFO: Testing byte 0x%h", test_byte);

            // Clear previous interrupt observation
            irq_seen = 0;

            // Transmit byte through AXI
            axi_write(8'h0C, {24'd0, test_byte});

            // Wait for receiver to validate byte
            timeout_count = 0;

            while ((dut.rx_valid !== 1'b1) &&
                   (timeout_count < 5000)) begin

                @(posedge clk);
                timeout_count = timeout_count + 1;

            end

            if (dut.rx_valid !== 1'b1) begin

                $display("FAIL: Receive timeout for 0x%h",
                         test_byte);

                $finish;

            end

            // Allow register bank to capture RX data
            @(posedge clk);
            @(negedge clk);

            // Read received data through AXI
            axi_read(8'h10, received_data);

            if (received_data[7:0] !== test_byte) begin

                $display("FAIL: Data mismatch");
                $display("Expected: %h", test_byte);
                $display("Received: %h", received_data[7:0]);

                $finish;

            end

            $display("PASS: Loopback 0x%h", test_byte);

        end

    endtask

    // --------------------------------------------
    // MAIN TEST
    // --------------------------------------------

    initial begin

        clk = 1'b0;
        rst_n = 1'b0;

        AWADDR = 8'd0;
        AWVALID = 1'b0;

        WDATA = 32'd0;
        WSTRB = 4'd0;
        WVALID = 1'b0;

        BREADY = 1'b0;

        ARADDR = 8'd0;
        ARVALID = 1'b0;

        RREADY = 1'b0;

        irq_seen = 0;
        timeout_count = 0;

        $display("----------------------------------");
        $display(" UART TOP-LEVEL LOOPBACK TEST");
        $display("----------------------------------");

        // TEST 1: RESET

        repeat (5) @(posedge clk);

        @(negedge clk);
        rst_n = 1'b1;

        repeat (3) @(posedge clk);

        if (uart_txd !== 1'b1) begin

            $display("FAIL: UART TX reset state");
            $finish;

        end

        $display("PASS: Reset test");

        // TEST 2: BAUD DIVISOR

        axi_write(8'h08, 32'd13);

        axi_read(8'h08, read_value);

        if (read_value !== 32'd13) begin

            $display("FAIL: Baud divisor configuration");
            $finish;

        end

        $display("PASS: Baud divisor configuration");

        // TEST 3: UART ENABLE

        axi_write(8'h00, 32'h00000007);

        axi_read(8'h00, read_value);

        if (read_value !== 32'h00000007) begin

            $display("FAIL: UART enable configuration");
            $finish;

        end

        $display("PASS: UART TX/RX enable");

        // TEST 4: DIFFERENT DATA PATTERNS

        uart_loopback_test(8'h00);
        uart_loopback_test(8'hFF);
        uart_loopback_test(8'h55);
        uart_loopback_test(8'hAA);
        uart_loopback_test(8'hA5);

        $display("PASS: All five data patterns");

        // TEST 5: MINIMUM-GAP SEQUENTIAL FRAMES

        $display("INFO: Starting additional sequential loopback test");

        uart_loopback_test(8'h12);
        uart_loopback_test(8'h34);
        uart_loopback_test(8'h56);
        uart_loopback_test(8'h78);
        uart_loopback_test(8'h9A);

        $display("PASS: Additional sequential loopback");

        // TEST 6: INTERRUPT GENERATION

        if (irq_seen !== 1) begin

            $display("FAIL: Interrupt was not generated");
            $finish;

        end

        $display("PASS: Interrupt generation");


        // BURST SCOREBOARD TEST

        $display("INFO: Starting burst scoreboard test");

        burst_received = 0;
        burst_monitor = 1;

        // Send five bytes as soon as TX is available.
        for (burst_i = 0; burst_i < 5; burst_i = burst_i + 1) begin

            burst_wait = 0;

            while ((dut.tx_busy !== 1'b0) &&
                   (burst_wait < 5000)) begin
                @(negedge clk);
                burst_wait = burst_wait + 1;
            end

            if (dut.tx_busy !== 1'b0) begin
                $display("FAIL: Burst TX idle timeout");
                $finish;
            end

            axi_write(8'h0C, {24'd0, burst_expected[burst_i]});

            // Ensure transmitter actually starts.
            burst_wait = 0;

            while ((dut.tx_busy !== 1'b1) &&
                   (burst_wait < 5000)) begin
                @(negedge clk);
                burst_wait = burst_wait + 1;
            end

            if (dut.tx_busy !== 1'b1) begin
                $display("FAIL: Burst TX did not start");
                $finish;
            end

        end

        // Wait for final reception.
        burst_wait = 0;

        while ((burst_received < 5) &&
               (burst_wait < 5000)) begin
            @(negedge clk);
            burst_wait = burst_wait + 1;
        end

        burst_monitor = 0;

        if (burst_received != 5) begin
            $display("FAIL: Burst received %0d/5 bytes",
                     burst_received);
            $finish;
        end

        $display("PASS: Burst scoreboard 5/5");

        // FINAL RESULT

        $display("----------------------------------");
        $display(" ALL UART TOP-LEVEL TESTS PASSED");
        $display("----------------------------------");

        $finish;

    end

    // --------------------------------------------
    // GLOBAL SIMULATION TIMEOUT
    // --------------------------------------------

    initial begin

        #2000000;

        $display("FAIL: Global simulation timeout");
        $finish;

    end

endmodule

