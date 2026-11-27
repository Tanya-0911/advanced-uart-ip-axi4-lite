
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

    initial begin

        $dumpfile("sim/fifo.vcd");
        $dumpvars(0, tb_fifo);

        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        // Reset
        #12;
        rst_n = 1;
        #3;

        if (!empty || count != 0)
            $fatal(1, "FAIL: Reset test");

        $display("PASS: Reset test");

        // Write 16 entries
        for (integer i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            din = i + 1;
        end

        @(negedge clk);
        wr_en = 0;

        if (!full || count != 16)
            $fatal(1, "FAIL: Full flag test");

        $display("PASS: FIFO full test");

        // Read 16 entries
        for (integer i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;

            @(posedge clk);
            #1;

            if (dout !== i + 1)
                $fatal(1, "FAIL: Data mismatch at %0d", i);
        end

        @(negedge clk);
        rd_en = 0;

        if (!empty || count != 0)
            $fatal(1, "FAIL: Empty flag test");

        $display("PASS: FIFO empty test");
                // Simultaneous read and write test

        // First write one value
        @(negedge clk);
        wr_en = 1;
        rd_en = 0;
        din = 8'hA1;

        @(posedge clk);
        #1;

        if (count != 1)
            $fatal(1, "FAIL: Initial write before simultaneous test");

        // Read old value and write new value simultaneously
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

        // Read the newly written value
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
        $display("ALL TESTS COMPLETED");
        $finish;

    end

endmodule
