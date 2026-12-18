
`timescale 1ns/1ps

module tb_uart_top;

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

    // UART signals
    wire uart_txd;
    wire irq;

    // Loopback connection
    wire uart_rxd;
    assign uart_rxd = uart_txd;

    integer timeout_count;
    integer irq_seen;

    // DUT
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

    // Clock generation: 100 MHz
    always #5 clk = ~clk;

    // Monitor interrupt events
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

            // Wait until both channels are ready
            while (!(AWREADY && WREADY))
                @(negedge clk);

            @(posedge clk);
            @(negedge clk);

            AWVALID = 1'b0;
            WVALID  = 1'b0;

            // Wait for write response
            while (!BVALID)
                @(negedge clk);

            if (BRESP !== 2'b00) begin
                $display("FAIL: AXI write response at address %h", address);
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
            while (!RVALID)
                @(negedge clk);

            if (RRESP !== 2'b00) begin
                $display("FAIL: AXI read response at address %h", address);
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
    // MAIN TEST
    // --------------------------------------------

    reg [31:0] read_value;

    initial begin

        clk = 0;
        rst_n = 0;

        AWADDR = 0;
        AWVALID = 0;

        WDATA = 0;
        WSTRB = 0;
        WVALID = 0;

        BREADY = 0;

        ARADDR = 0;
        ARVALID = 0;
        RREADY = 0;

        irq_seen = 0;

        $display("----------------------------------");
        $display(" UART TOP-LEVEL LOOPBACK TEST");
        $display("----------------------------------");

        // TEST 1: Reset

        repeat (5) @(posedge clk);

        @(negedge clk);
        rst_n = 1;

        repeat (3) @(posedge clk);

        if (uart_txd !== 1'b1) begin
            $display("FAIL: UART TX reset state");
            $finish;
        end

        $display("PASS: Reset test");

        // TEST 2: Configure baud divisor

        axi_write(8'h08, 32'd13);

        axi_read(8'h08, read_value);

        if (read_value !== 32'd13) begin
            $display("FAIL: Baud divisor configuration");
            $finish;
        end

        $display("PASS: Baud divisor configuration");

        // TEST 3: Enable UART, TX and RX

        axi_write(8'h00, 32'h00000007);

        axi_read(8'h00, read_value);

        if (read_value !== 32'h00000007) begin
            $display("FAIL: UART enable configuration");
            $finish;
        end

        $display("PASS: UART TX/RX enable");

        // TEST 4: Transmit byte 0xA5

        $display("INFO: Transmitting 0xA5");

        axi_write(8'h0C, 32'h000000A5);

        // Wait for receiver to validate the byte
        timeout_count = 0;

        while ((dut.rx_valid !== 1'b1) &&
               (timeout_count < 5000)) begin

            @(posedge clk);
            timeout_count = timeout_count + 1;

        end

        if (dut.rx_valid !== 1'b1) begin
            $display("FAIL: UART receive timeout");
            $finish;
        end

        // Allow register bank to capture RX data
        @(posedge clk);
        @(negedge clk);

        $display("PASS: UART loopback reception");

        // TEST 5: Read received data through AXI

        axi_read(8'h10, read_value);

        if (read_value[7:0] !== 8'hA5) begin

            $display("FAIL: RX data mismatch");
            $display("Expected: A5");
            $display("Received: %h", read_value[7:0]);

            $finish;

        end

        $display("PASS: AXI RX_DATA verification");

        // TEST 6: Interrupt generation

        if (irq_seen !== 1) begin
            $display("FAIL: Interrupt was not generated");
            $finish;
        end

        $display("PASS: Interrupt generation");

        // Final result

        $display("----------------------------------");
        $display(" ALL UART TOP-LEVEL TESTS PASSED");
        $display("----------------------------------");

        $finish;

    end

endmodule
