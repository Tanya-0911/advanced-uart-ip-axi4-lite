	
`timescale 1ns/1ps

module tb_axi_lite_slave;

    reg ACLK = 0;
    reg ARESETN = 0;

    always #5 ACLK = ~ACLK;

    reg [7:0] AWADDR;
    reg AWVALID;
    wire AWREADY;

    reg [31:0] WDATA;
    reg [3:0] WSTRB;
    reg WVALID;
    wire WREADY;

    wire [1:0] BRESP;
    wire BVALID;
    reg BREADY;

    reg [7:0] ARADDR;
    reg ARVALID;
    wire ARREADY;

    wire [31:0] RDATA;
    wire [1:0] RRESP;
    wire RVALID;
    reg RREADY;

    wire [7:0] reg_addr;
    wire reg_wr_en;
    wire reg_rd_en;
    wire [31:0] reg_wr_data;
    reg [31:0] reg_rd_data;

    reg [31:0] registers [0:4];

    integer i;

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

    // Mock register bank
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

    // Send write address
    task send_aw(input [7:0] address);
        begin
            @(negedge ACLK);
            AWADDR = address;
            AWVALID = 1;

            while (!AWREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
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

            while (!WREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
            WVALID = 0;
        end
    endtask

    // Wait for and accept write response
    task accept_b(input [1:0] expected);
        begin
            while (!BVALID)
                @(negedge ACLK);

            if (BRESP !== expected)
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

            while (!ARREADY)
                @(negedge ACLK);

            @(posedge ACLK);
            @(negedge ACLK);
            ARVALID = 0;

            while (!RVALID)
                @(negedge ACLK);

            if (RRESP !== expected_response)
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
        accept_b(2'b00);

        if (registers[2] !== 32'h0000000D)
            $fatal(1, "AW-first write failed");

        $display("PASS: AW before W");

        // TEST 2: W arrives before AW
        send_w(32'h12345678, 4'b1111);
        send_aw(8'h00);
        accept_b(2'b00);

        if (registers[0] !== 32'h12345678)
            $fatal(1, "W-first write failed");

        $display("PASS: W before AW");

        // TEST 3: Read register
        read_register(8'h08, 32'h0000000D, 2'b00);
        $display("PASS: AXI read");

        // TEST 4: Invalid write address
        send_aw(8'h20);
        send_w(32'hAAAAAAAA, 4'b1111);
        accept_b(2'b11);

        $display("PASS: Invalid write address");

        // TEST 5: Partial write
        send_aw(8'h08);
        send_w(32'hFFFFFFFF, 4'b0011);
        accept_b(2'b10);

        $display("PASS: Partial write rejected");

        // TEST 6: Invalid read address
        read_register(8'h20, 32'd0, 2'b11);
        $display("PASS: Invalid read address");

        $display("--------------------------------");
        $display("ALL AXI TESTS PASSED");
        $display("--------------------------------");

        $finish;
    end

endmodule

