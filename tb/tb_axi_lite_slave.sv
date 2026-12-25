<<<<<<< HEAD

=======
<<<<<<< HEAD

=======
<<<<<<< HEAD

=======
<<<<<<< HEAD

=======
	
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
`timescale 1ns/1ps

module tb_axi_lite_slave;

<<<<<<< HEAD
    // Clock and reset
=======
<<<<<<< HEAD
    // Clock and reset
=======
<<<<<<< HEAD
    // Clock and reset
=======
<<<<<<< HEAD
    // Clock and reset
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    reg ACLK = 0;
    reg ARESETN = 0;

    always #5 ACLK = ~ACLK;

<<<<<<< HEAD
    // AXI Write Address Channel
=======
<<<<<<< HEAD
    // AXI Write Address Channel
=======
<<<<<<< HEAD
    // AXI Write Address Channel
=======
<<<<<<< HEAD
    // AXI Write Address Channel
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    reg [7:0] AWADDR;
    reg AWVALID;
    wire AWREADY;

<<<<<<< HEAD
    // AXI Write Data Channel
=======
<<<<<<< HEAD
    // AXI Write Data Channel
=======
<<<<<<< HEAD
    // AXI Write Data Channel
=======
<<<<<<< HEAD
    // AXI Write Data Channel
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    reg [31:0] WDATA;
    reg [3:0] WSTRB;
    reg WVALID;
    wire WREADY;

<<<<<<< HEAD
    // AXI Write Response Channel
=======
<<<<<<< HEAD
    // AXI Write Response Channel
=======
<<<<<<< HEAD
    // AXI Write Response Channel
=======
<<<<<<< HEAD
    // AXI Write Response Channel
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    wire [1:0] BRESP;
    wire BVALID;
    reg BREADY;

<<<<<<< HEAD
    // AXI Read Address Channel
=======
<<<<<<< HEAD
    // AXI Read Address Channel
=======
<<<<<<< HEAD
    // AXI Read Address Channel
=======
<<<<<<< HEAD
    // AXI Read Address Channel
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    reg [7:0] ARADDR;
    reg ARVALID;
    wire ARREADY;

<<<<<<< HEAD
    // AXI Read Data Channel
=======
<<<<<<< HEAD
    // AXI Read Data Channel
=======
<<<<<<< HEAD
    // AXI Read Data Channel
=======
<<<<<<< HEAD
    // AXI Read Data Channel
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    wire [31:0] RDATA;
    wire [1:0] RRESP;
    wire RVALID;
    reg RREADY;

<<<<<<< HEAD
    // Register interface
=======
<<<<<<< HEAD
    // Register interface
=======
<<<<<<< HEAD
    // Register interface
=======
<<<<<<< HEAD
    // Register interface
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    wire [7:0] reg_addr;
    wire reg_wr_en;
    wire reg_rd_en;
    wire [31:0] reg_wr_data;
    reg [31:0] reg_rd_data;

<<<<<<< HEAD
    // Mock register bank
=======
<<<<<<< HEAD
    // Mock register bank
=======
<<<<<<< HEAD
    // Mock register bank
=======
<<<<<<< HEAD
    // Mock register bank
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    reg [31:0] registers [0:4];

    integer i;

<<<<<<< HEAD
    // DUT
=======
<<<<<<< HEAD
    // DUT
=======
<<<<<<< HEAD
    // DUT
=======
<<<<<<< HEAD
    // DUT
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
    // Mock register bank: combinational read
=======
<<<<<<< HEAD
    // Mock register bank: combinational read
=======
<<<<<<< HEAD
    // Mock register bank: combinational read
=======
<<<<<<< HEAD
    // Mock register bank: combinational read
=======
    // Mock register bank
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
    // Mock register bank: synchronous write
=======
<<<<<<< HEAD
    // Mock register bank: synchronous write
=======
<<<<<<< HEAD
    // Mock register bank: synchronous write
=======
<<<<<<< HEAD
    // Mock register bank: synchronous write
=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
    // --------------------------------------------
    // TASK 1: Send write address
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 1: Send write address
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 1: Send write address
    // --------------------------------------------
=======
<<<<<<< HEAD
    // ------------------------------------------------
    // TASK 1: Send write address
    // ------------------------------------------------
    task send_aw(input [7:0] address);
        begin
            @(negedge ACLK);

            AWADDR = address;
            AWVALID = 1'b1;
=======
    // Send write address
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    task send_aw(input [7:0] address);
        begin
            @(negedge ACLK);
            AWADDR = address;
<<<<<<< HEAD
            AWVALID = 1'b1;

            while (AWREADY !== 1'b1)
=======
<<<<<<< HEAD
            AWVALID = 1'b1;

            while (AWREADY !== 1'b1)
=======
<<<<<<< HEAD
            AWVALID = 1'b1;

            while (AWREADY !== 1'b1)
=======
            AWVALID = 1;
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01

            while (!AWREADY)
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD

>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
            AWVALID = 1'b0;
        end
    endtask

<<<<<<< HEAD
    // --------------------------------------------
    // TASK 2: Send write data
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 2: Send write data
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 2: Send write data
    // --------------------------------------------
=======
    // ------------------------------------------------
    // TASK 2: Send write data
    // ------------------------------------------------
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    task send_w(
        input [31:0] data,
        input [3:0] strobe
    );
        begin
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
            WDATA = data;
            WSTRB = strobe;
            WVALID = 1'b1;

            while (WREADY !== 1'b1)
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======

            WDATA = data;
            WSTRB = strobe;
            WVALID = 1'b1;
=======
            AWVALID = 0;
        end
    endtask

    // Send write data
    task send_w(input [31:0] data, input [3:0] strobe);
        begin
            @(negedge ACLK);
            WDATA = data;
            WSTRB = strobe;
            WVALID = 1;
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01

            while (!WREADY)
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD

>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
            WVALID = 1'b0;
        end
    endtask

<<<<<<< HEAD
    // --------------------------------------------
    // TASK 3: Send AW and W together
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 3: Send AW and W together
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 3: Send AW and W together
    // --------------------------------------------
=======
    // ------------------------------------------------
    // TASK 3: Send AW and W together
    // ------------------------------------------------
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // --------------------------------------------
    // TASK 4: Accept write response
    // --------------------------------------------
    task accept_b(input [1:0] expected);
        begin
            while (BVALID !== 1'b1)
                @(negedge ACLK);

            if (BRESP !== expected)
                $fatal(1,
                    "Write response mismatch: got %b expected %b",
                    BRESP, expected);

            // Check response stability while BREADY is low
            repeat (3) begin
                @(negedge ACLK);

                if (BVALID !== 1'b1)
                    $fatal(1, "BVALID did not remain asserted");

                if (BRESP !== expected)
                    $fatal(1, "BRESP changed while BREADY was low");
            end

            // Complete response handshake
            BREADY = 1'b1;
            @(posedge ACLK);
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
    // ------------------------------------------------
    // TASK 4: Accept write response
    // Also checks BVALID stability
    // ------------------------------------------------
=======
            WVALID = 0;
        end
    endtask

    // Wait for and accept write response
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
    task accept_b(input [1:0] expected);
        begin
            while (!BVALID)
                @(negedge ACLK);

            if (BRESP !== expected)
<<<<<<< HEAD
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

>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
            BREADY = 1'b0;
        end
    endtask

<<<<<<< HEAD
    // --------------------------------------------
    // TASK 5: Read register
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 5: Read register
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // TASK 5: Read register
    // --------------------------------------------
=======
    // ------------------------------------------------
    // TASK 5: Read register
    // Also checks RVALID and RDATA stability
    // ------------------------------------------------
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    task read_register(
        input [7:0] address,
        input [31:0] expected_data,
        input [1:0] expected_response
    );
        begin
            @(negedge ACLK);

            ARADDR = address;
            ARVALID = 1'b1;
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce

            while (ARREADY !== 1'b1)
                @(negedge ACLK);

            // Address handshake
            @(posedge ACLK);
            @(negedge ACLK);
            ARVALID = 1'b0;

            // Wait for read response
            while (RVALID !== 1'b1)
                @(negedge ACLK);

            if (RRESP !== expected_response)
                $fatal(1,
                    "Read response mismatch: got %b expected %b",
                    RRESP, expected_response);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
=======
                $fatal(1, "Write response mismatch: got %b expected %b",
                       BRESP, expected);

            repeat (3) begin
    @(negedge ACLK);

    if (!RVALID)
        $fatal(1, "RVALID did not remain asserted");

    if (RDATA !== expected_data)
        $fatal(1, "RDATA changed while RREADY was low");
end

            BREADY = 1;
            @(posedge ACLK);
            @(negedge ACLK);
            BREADY = 0;
        end
    endtask

    // Perform a read
    task read_register(input [7:0] address,
                       input [31:0] expected_data,
                       input [1:0] expected_response);
        begin
            @(negedge ACLK);
            ARADDR = address;
            ARVALID = 1;
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01

            while (!ARREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
<<<<<<< HEAD

            ARVALID = 1'b0;
=======
            ARVALID = 0;
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01

            while (!RVALID)
                @(negedge ACLK);

            if (RRESP !== expected_response)
<<<<<<< HEAD
                $fatal(1,
                    "Read response mismatch: got %b expected %b",
                    RRESP, expected_response
                );
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce

            if (RDATA !== expected_data)
                $fatal(1,
                    "Read data mismatch: got %h expected %h",
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
                    RDATA, expected_data);

            // Check response stability
            repeat (3) begin
                @(negedge ACLK);

                if (RVALID !== 1'b1)
                    $fatal(1, "RVALID did not remain asserted");

                if (RDATA !== expected_data)
                    $fatal(1, "RDATA changed while RREADY was low");

                if (RRESP !== expected_response)
                    $fatal(1, "RRESP changed while RREADY was low");
            end

            // Complete read response handshake
            RREADY = 1'b1;
            @(posedge ACLK);
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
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

>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
            RREADY = 1'b0;
        end
    endtask

<<<<<<< HEAD
    // --------------------------------------------
    // MAIN TEST SEQUENCE
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // MAIN TEST SEQUENCE
    // --------------------------------------------
=======
<<<<<<< HEAD
    // --------------------------------------------
    // MAIN TEST SEQUENCE
    // --------------------------------------------
=======
    // ------------------------------------------------
    // MAIN TEST SEQUENCE
    // ------------------------------------------------
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
                $fatal(1, "Read response mismatch");

            if (RDATA !== expected_data)
                $fatal(1, "Read data mismatch: got %h expected %h",
                       RDATA, expected_data);

            repeat (3) begin
                @(negedge ACLK);
                if (!RVALID)
                    $fatal(1, "RVALID did not remain asserted");
            end

            RREADY = 1;
            @(posedge ACLK);
            @(negedge ACLK);
            RREADY = 0;
        end
    endtask

    initial begin

        AWADDR = 0;
        AWVALID = 0;
        WDATA = 0;
        WSTRB = 0;
        WVALID = 0;
        BREADY = 0;
        ARADDR = 0;
        ARVALID = 0;
        RREADY = 0;

        for (i = 0; i < 5; i = i + 1)
            registers[i] = 0;

        repeat (3) @(posedge ACLK);
        @(negedge ACLK);
        ARESETN = 1;

        // TEST 1: AW arrives before W
        send_aw(8'h08);
        send_w(32'h0000000D, 4'b1111);
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        accept_b(2'b00);

        if (registers[2] !== 32'h0000000D)
            $fatal(1, "AW-first write failed");

        $display("PASS: AW before W");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // --------------------------------------------
        // TEST 2: W arrives before AW
        // --------------------------------------------
        send_w(
            32'h12345678,
            4'b1111
        );

        send_aw(8'h00);

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
        // TEST 2: W arrives before AW
        send_w(32'h12345678, 4'b1111);
        send_aw(8'h00);
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        accept_b(2'b00);

        if (registers[0] !== 32'h12345678)
            $fatal(1, "W-first write failed");

        $display("PASS: W before AW");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
        // TEST 3: Read register
        read_register(8'h08, 32'h0000000D, 2'b00);
        $display("PASS: AXI read");

        // TEST 4: Invalid write address
        send_aw(8'h20);
        send_w(32'hAAAAAAAA, 4'b1111);
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        accept_b(2'b11);

        $display("PASS: Invalid write address");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // --------------------------------------------
        // TEST 6: Partial write rejected
        // --------------------------------------------
        send_aw(8'h08);

        send_w(
            32'hFFFFFFFF,
            4'b0011
        );

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
        repeat (2) @(negedge ACLK);
        $display("DEBUG AFTER WRITE: BVALID=%b BRESP=%b",
                 BVALID, BRESP);

                 $display("DEBUG: AWREADY=%b WREADY=%b BVALID=%b BRESP=%b",
                 AWREADY, WREADY, BVALID, BRESP);
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // --------------------------------------------
        // TEST 8: Simultaneous read and write requests
        // --------------------------------------------

        // Present write and read requests together
        @(negedge ACLK);

        AWADDR = 8'h08;
        AWVALID = 1'b1;

        WDATA = 32'h00000055;
        WSTRB = 4'b1111;
        WVALID = 1'b1;

        ARADDR = 8'h08;
        ARVALID = 1'b1;

        // Read must wait while write request is active
        #1;

        if (ARREADY !== 1'b0)
            $fatal(1, "Read accepted while write request active");

        // Complete AW and W handshakes
        @(posedge ACLK);
        @(negedge ACLK);

        AWVALID = 1'b0;
        WVALID = 1'b0;

        // Write response must be pending
        #1;

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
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
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        if (BVALID !== 1'b1)
            $fatal(1, "Write response not generated");

        if (ARREADY !== 1'b0)
            $fatal(1, "Read accepted before write response");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // Accept write response
        accept_b(2'b00);

        // Read request is still asserted.
        // Wait for read address channel to become ready.
        while (ARREADY !== 1'b1)
            @(negedge ACLK);

        // Complete read address handshake
        @(posedge ACLK);
        @(negedge ACLK);

        ARVALID = 1'b0;

        // Wait for read response
        while (RVALID !== 1'b1)
            @(negedge ACLK);
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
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
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce

        if (RDATA !== 32'h00000055)
            $fatal(1, "Simultaneous read/write data mismatch");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // IMPORTANT: Assert RREADY and allow a rising edge
        // before deasserting it.
        @(negedge ACLK);
        RREADY = 1'b1;

        @(posedge ACLK);

        @(negedge ACLK);
        RREADY = 1'b0;

        if (RVALID !== 1'b0)
            $fatal(1, "Read response was not cleared after handshake");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
        RREADY = 1'b1;
        @(negedge ACLK);
        RREADY = 1'b0;

>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        if (registers[2] !== 32'h00000055)
            $fatal(1, "Simultaneous read/write register update failed");

        $display("PASS: Simultaneous read/write requests");

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        // --------------------------------------------
        // TEST 9: Write to read-only STATUS register
        // --------------------------------------------
        send_aw(8'h04);

        send_w(
            32'hDEADBEEF,
            4'b1111
        );

        accept_b(2'b10);

        if (registers[1] !== 32'd0)
            $fatal(1, "Read-only STATUS register was modified");

        $display("PASS: Write to read-only register rejected");

        // --------------------------------------------
        // FINAL RESULT
        // --------------------------------------------
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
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
=======
        // TEST 5: Partial write
        send_aw(8'h08);
        send_w(32'hFFFFFFFF, 4'b0011);
        accept_b(2'b10);

        $display("PASS: Partial write rejected");

        // TEST 6: Invalid read address
        read_register(8'h20, 32'd0, 2'b11);
        $display("PASS: Invalid read address");

>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        $display("--------------------------------");
        $display("ALL AXI TESTS PASSED");
        $display("--------------------------------");

        $finish;
    end

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // --------------------------------------------
    // Simulation timeout protection
    // --------------------------------------------
    initial begin
        #100000;
        $fatal(1, "Simulation timeout!");
    end

<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
=======
<<<<<<< HEAD
    // Simulation timeout protection
    initial begin
        #100000;

        $fatal(1, "Simulation timeout!");
    end

=======
>>>>>>> 0a876111c0674ba8282e417f86c52f7f61cb1c01
>>>>>>> 0852e21791c956ad94593d9d469b5133d95d2aea
>>>>>>> 7248a1491418cb709f5d77d914752d3d67b3b0cd
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
endmodule

