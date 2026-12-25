
`timescale 1ns/1ps

module tb_fifo;

    reg clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full;
    wire empty;
    wire [4:0] count;

    fifo #(
        .DATA_WIDTH(8),
        .DEPTH(16)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty),
        .count(count)
    );

    // Clock generation
    always #5 clk = ~clk;

    integer i;

    initial begin

        $dumpfile("sim/fifo.vcd");
        $dumpvars(0, tb_fifo);

        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        // ----------------------------------------
        // RESET TEST
        // ----------------------------------------

        #12;
        rst_n = 1;
        #3;

        if (!empty || count != 0)
            $fatal(1, "FAIL: Reset test");

        $display("PASS: Reset test");

        // ----------------------------------------
        // WRITE 16 ENTRIES
        // ----------------------------------------

        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            din = i + 1;
        end

        @(negedge clk);
        wr_en = 0;

        if (!full || count != 16)
            $fatal(1, "FAIL: FIFO full test");

        $display("PASS: FIFO full test");

        // ----------------------------------------
        // FULL FIFO SIMULTANEOUS READ/WRITE
        // ----------------------------------------

        @(negedge clk);
        wr_en = 1;
        rd_en = 1;
        din = 8'hEE;

        @(posedge clk);
        #1;

        if (dout !== 8'h01)
            $fatal(1, "FAIL: Full FIFO simultaneous read data incorrect");

        if (count != 16 || !full)
            $fatal(1, "FAIL: FIFO count/full incorrect after simultaneous operation");

        $display("PASS: Full FIFO simultaneous read/write");

        @(negedge clk);
        wr_en = 0;
        rd_en = 0;

        // ----------------------------------------
        // READ ALL 16 ENTRIES
        // Expected: 02, 03, ... 10, EE
        // ----------------------------------------

        for (i = 0; i < 16; i = i + 1) begin

            @(negedge clk);
            rd_en = 1;

            @(posedge clk);
            #1;

            if (i < 15) begin
                if (dout !== (i + 2))
                    $fatal(1,
                        "FAIL: Data mismatch at %0d. Expected %h, got %h",
                        i, i + 2, dout);
            end
            else begin
                if (dout !== 8'hEE)
                    $fatal(1, "FAIL: Final replacement byte incorrect");
            end

        end

        @(negedge clk);
        rd_en = 0;

        if (!empty || count != 0)
            $fatal(1, "FAIL: FIFO empty test");

        $display("PASS: FIFO empty test");

        // ----------------------------------------
        // NORMAL SIMULTANEOUS READ/WRITE
        // ----------------------------------------

        // Write initial value
        @(negedge clk);
        wr_en = 1;
        rd_en = 0;
        din = 8'hA1;

        @(posedge clk);
        #1;

        if (count != 1)
            $fatal(1, "FAIL: Initial write before simultaneous test");

        // Read A1 and write B2 simultaneously
        @(negedge clk);
        wr_en = 1;
        rd_en = 1;
        din = 8'hB2;

        @(posedge clk);
        #1;

        if (dout !== 8'hA1)
            $fatal(1, "FAIL: Simultaneous read data incorrect");

        if (count != 1)
            $fatal(1, "FAIL: Count incorrect after simultaneous operation");

        $display("PASS: Simultaneous read/write test");

        // Read newly written B2
        @(negedge clk);
        wr_en = 0;
        rd_en = 1;

        @(posedge clk);
        #1;

        if (dout !== 8'hB2)
            $fatal(1, "FAIL: New data not stored correctly");

        if (!empty || count != 0)
            $fatal(1, "FAIL: FIFO did not become empty");

        @(negedge clk);
        rd_en = 0;

        $display("PASS: FIFO final empty test");

        // ----------------------------------------
        // FINAL RESULT
        // ----------------------------------------

        $display("----------------------------------");
        $display(" ALL FIFO TESTS PASSED");
        $display("----------------------------------");

        $finish;

    end

endmodule

