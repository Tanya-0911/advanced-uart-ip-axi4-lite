
`timescale 1ns/1ps

module tb_axi_lite_slave;

    // Clock and reset
    reg ACLK = 0;
    reg ARESETN = 0;

    always #5 ACLK = ~ACLK;

    // AXI Write Address Channel
    reg [7:0] AWADDR;
    reg AWVALID;
    wire AWREADY;

    // AXI Write Data Channel
    reg [31:0] WDATA;
    reg [3:0] WSTRB;
    reg WVALID;
    wire WREADY;

    // AXI Write Response Channel
    wire [1:0] BRESP;
    wire BVALID;
    reg BREADY;

    // AXI Read Address Channel
    reg [7:0] ARADDR;
    reg ARVALID;
    wire ARREADY;

    // AXI Read Data Channel
    wire [31:0] RDATA;
    wire [1:0] RRESP;
    wire RVALID;
    reg RREADY;

    // Register interface
    wire [7:0] reg_addr;
    wire reg_wr_en;
    wire reg_rd_en;
    wire [31:0] reg_wr_data;
    reg [31:0] reg_rd_data;

    // Mock register bank
    reg [31:0] registers [0:4];

    integer i;

    // DUT
    axi_lite_slave dut (
        .ACLK(ACLK),
        .ARESETN(ARESETN),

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

        .reg_addr(reg_addr),
        .reg_wr_en(reg_wr_en),
        .reg_rd_en(reg_rd_en),
        .reg_wr_data(reg_wr_data),
        .reg_rd_data(reg_rd_data)
    );

    // Mock register bank: combinational read
    always @(*) begin
        case (reg_addr)
            8'h00: reg_rd_data = registers[0];
            8'h04: reg_rd_data = registers[1];
            8'h08: reg_rd_data = registers[2];
            8'h0C: reg_rd_data = registers[3];
            8'h10: reg_rd_data = registers[4];
            default: reg_rd_data = 32'd0;
        endcase
    end

    // Mock register bank: synchronous write
    always @(posedge ACLK) begin
        if (reg_wr_en) begin
            case (reg_addr)
                8'h00: registers[0] <= reg_wr_data;
                8'h08: registers[2] <= reg_wr_data;
                8'h0C: registers[3] <= reg_wr_data;
                default: begin
                end
            endcase
        end
    end

    // ------------------------------------------------
    // TASK 1: Send write address
    // ------------------------------------------------
    task send_aw(input [7:0] address);
        begin
            @(negedge ACLK);

            AWADDR = address;
            AWVALID = 1'b1;

            while (!AWREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);

            AWVALID = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // TASK 2: Send write data
    // ------------------------------------------------
    task send_w(
        input [31:0] data,
        input [3:0] strobe
    );
        begin
            @(negedge ACLK);

            WDATA = data;
            WSTRB = strobe;
            WVALID = 1'b1;

            while (!WREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);

            WVALID = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // TASK 3: Send AW and W together
    // ------------------------------------------------
    task send_aw_w_together(
        input [7:0] address,
        input [31:0] data,
        input [3:0] strobe
    );
        begin
            @(negedge ACLK);

            AWADDR = address;
            AWVALID = 1'b1;

            WDATA = data;
            WSTRB = strobe;
            WVALID = 1'b1;

            while (!(AWREADY && WREADY))
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);

            AWVALID = 1'b0;
            WVALID = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // TASK 4: Accept write response
    // Also checks BVALID stability
    // ------------------------------------------------
    task accept_b(input [1:0] expected);
        begin
            while (!BVALID)
                @(negedge ACLK);

            if (BRESP !== expected)
                $fatal(1,
                    "Write response mismatch: got %b expected %b",
                    BRESP, expected
                );

            repeat (3) begin
                @(negedge ACLK);

                if (!BVALID)
                    $fatal(1,
                        "BVALID did not remain asserted"
                    );

                if (BRESP !== expected)
                    $fatal(1,
                        "BRESP changed while BREADY was low"
                    );
            end

            BREADY = 1'b1;

            @(posedge ACLK);
            @(negedge ACLK);

            BREADY = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // TASK 5: Read register
    // Also checks RVALID and RDATA stability
    // ------------------------------------------------
    task read_register(
        input [7:0] address,
        input [31:0] expected_data,
        input [1:0] expected_response
    );
        begin
            @(negedge ACLK);

            ARADDR = address;
            ARVALID = 1'b1;

            while (!ARREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);

            ARVALID = 1'b0;

            while (!RVALID)
                @(negedge ACLK);

            if (RRESP !== expected_response)
                $fatal(1,
                    "Read response mismatch: got %b expected %b",
                    RRESP, expected_response
                );

            if (RDATA !== expected_data)
                $fatal(1,
                    "Read data mismatch: got %h expected %h",
                    RDATA, expected_data
                );

            repeat (3) begin
                @(negedge ACLK);

                if (!RVALID)
                    $fatal(1,
                        "RVALID did not remain asserted"
                    );

                if (RDATA !== expected_data)
                    $fatal(1,
                        "RDATA changed while RREADY was low"
                    );

                if (RRESP !== expected_response)
                    $fatal(1,
                        "RRESP changed while RREADY was low"
                    );
            end

            RREADY = 1'b1;

            @(posedge ACLK);
            @(negedge ACLK);

            RREADY = 1'b0;
        end
    endtask

    // ------------------------------------------------
    // MAIN TEST SEQUENCE
    // ------------------------------------------------
    initial begin

        // Initialize AXI signals
        AWADDR = 0;
        AWVALID = 0;

        WDATA = 0;
        WSTRB = 0;
        WVALID = 0;

        BREADY = 0;

        ARADDR = 0;
        ARVALID = 0;

        RREADY = 0;

        // Initialize mock registers
        for (i = 0; i < 5; i = i + 1)
            registers[i] = 32'd0;

        // Reset
        repeat (3) @(posedge ACLK);

        @(negedge ACLK);
        ARESETN = 1'b1;

        // --------------------------------------------
        // TEST 1: AW arrives before W
        // --------------------------------------------
        send_aw(8'h08);

        send_w(
            32'h0000000D,
            4'b1111
        );

        accept_b(2'b00);

        if (registers[2] !== 32'h0000000D)
            $fatal(1, "AW-first write failed");

        $display("PASS: AW before W");

        // --------------------------------------------
        // TEST 2: W arrives before AW
        // --------------------------------------------
        send_w(
            32'h12345678,
            4'b1111
        );

        send_aw(8'h00);

        accept_b(2'b00);

        if (registers[0] !== 32'h12345678)
            $fatal(1, "W-first write failed");

        $display("PASS: W before AW");

        // --------------------------------------------
        // TEST 3: AW and W arrive together
        // --------------------------------------------
        send_aw_w_together(
            8'h08,
            32'h0000001A,
            4'b1111
        );

        accept_b(2'b00);

        if (registers[2] !== 32'h0000001A)
            $fatal(1, "Simultaneous AW/W write failed");

        $display("PASS: Simultaneous AW and W");

        // --------------------------------------------
        // TEST 4: Read register
        // --------------------------------------------
        read_register(
            8'h08,
            32'h0000001A,
            2'b00
        );

        $display("PASS: AXI read");

        // --------------------------------------------
        // TEST 5: Invalid write address
        // --------------------------------------------
        send_aw(8'h20);

        send_w(
            32'hAAAAAAAA,
            4'b1111
        );

        accept_b(2'b11);

        $display("PASS: Invalid write address");

        // --------------------------------------------
        // TEST 6: Partial write rejected
        // --------------------------------------------
        send_aw(8'h08);

        send_w(
            32'hFFFFFFFF,
            4'b0011
        );

        repeat (2) @(negedge ACLK);
        $display("DEBUG AFTER WRITE: BVALID=%b BRESP=%b",
                 BVALID, BRESP);

                 $display("DEBUG: AWREADY=%b WREADY=%b BVALID=%b BRESP=%b",
                 AWREADY, WREADY, BVALID, BRESP);
        accept_b(2'b10);

        if (registers[2] !== 32'h0000001A)
            $fatal(1, "Partial write modified register");

        $display("PASS: Partial write rejected");

        // --------------------------------------------
        // TEST 7: Invalid read address
        // --------------------------------------------
        read_register(
            8'h20,
            32'd0,
            2'b11
        );

        $display("PASS: Invalid read address");

                   // --------------------------------------------
        // TEST 8: Simultaneous read and write requests
        // --------------------------------------------

        // Present a write request and a read request together.
        @(negedge ACLK);

        AWADDR  = 8'h08;
        AWVALID = 1'b1;

        WDATA   = 32'h00000055;
        WSTRB   = 4'b1111;
        WVALID  = 1'b1;

        ARADDR  = 8'h08;
        ARVALID = 1'b1;

        // Read must wait while write request is active.
        #1;
        if (ARREADY !== 1'b0)
            $fatal(1, "Read accepted while write request active");

        // Complete AW and W handshakes.
        @(negedge ACLK);
        AWVALID = 1'b0;
        WVALID  = 1'b0;

        // Write response must be pending.
        #1;
        if (BVALID !== 1'b1)
            $fatal(1, "Write response not generated");

        if (ARREADY !== 1'b0)
            $fatal(1, "Read accepted before write response");

        // Accept write response.
        BREADY = 1'b1;
        @(negedge ACLK);
        BREADY = 1'b0;

        // Read request is still asserted.
        // Wait for read address handshake.
        wait (ARREADY === 1'b1);

        @(negedge ACLK);
        ARVALID = 1'b0;

        // Accept read response.
                // Accept read response.
        wait (RVALID === 1'b1);

        if (RDATA !== 32'h00000055)
            $fatal(1, "Simultaneous read/write data mismatch");

        RREADY = 1'b1;
        @(negedge ACLK);
        RREADY = 1'b0;

        if (registers[2] !== 32'h00000055)
            $fatal(1, "Simultaneous read/write register update failed");

        $display("PASS: Simultaneous read/write requests");

                 // --------------------------------------------
        // TEST 9: Write to read-only register
        // --------------------------------------------

        $display("TEST 9: Starting write to STATUS");
$display("DEBUG: AWREADY=%b WREADY=%b BVALID=%b RVALID=%b",
         AWREADY, WREADY, BVALID, RVALID);
send_aw(8'h04);
$display("TEST 9: AW channel completed");

send_w(32'hDEADBEEF, 4'b1111);
$display("TEST 9: W channel completed");

$display("TEST 9: BVALID=%b BRESP=%b", BVALID, BRESP);

accept_b(2'b10);
$display("TEST 9: B response accepted");

if (registers[1] !== 32'd0)
    $fatal(1, "Read-only STATUS register was modified");

$display("PASS: Write to read-only register rejected");
        // --------------------------------------------
        // FINAL RESULT
        // --------------------------------------------
        $display("--------------------------------");
        $display("ALL AXI TESTS PASSED");
        $display("--------------------------------");

        $finish;
    end

    // Simulation timeout protection
    initial begin
        #100000;

        $fatal(1, "Simulation timeout!");
    end

endmodule

