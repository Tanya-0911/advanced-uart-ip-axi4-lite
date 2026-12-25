
`timescale 1ns/1ps

module tb_uart_registers;

    reg clk, rst_n;
    reg [7:0] addr;
    reg wr_en, rd_en;
    reg [31:0] wr_data;
    wire [31:0] rd_data;

    reg tx_busy, rx_busy, tx_done;
    reg rx_valid, framing_error;
    reg [7:0] rx_data;

    wire uart_enable, tx_enable, rx_enable;
    wire [31:0] baud_div;
    wire tx_start;
    wire [7:0] tx_data;
    wire rx_data_read;

    // DUT
    uart_registers dut (
        .clk(clk),
        .rst_n(rst_n),
        .addr(addr),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .wr_data(wr_data),
        .rd_data(rd_data),
        .tx_busy(tx_busy),
        .rx_busy(rx_busy),
        .tx_done(tx_done),
        .rx_valid(rx_valid),
        .framing_error(framing_error),
        .uart_enable(uart_enable),
        .tx_enable(tx_enable),
        .rx_enable(rx_enable),
        .baud_div(baud_div),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .rx_data(rx_data),
        .rx_data_read(rx_data_read)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin

        $dumpfile("sim/uart_registers.vcd");
        $dumpvars(0, tb_uart_registers);

        // Initial values
        clk = 0;
        rst_n = 0;
        addr = 0;
        wr_en = 0;
        rd_en = 0;
        wr_data = 0;

        tx_busy = 0;
        rx_busy = 0;
        tx_done = 0;
        rx_valid = 0;
        framing_error = 0;
        rx_data = 0;

        // --------------------------------
        // TEST 1: RESET
        // --------------------------------

        repeat (2) @(negedge clk);
        rst_n = 1;
        @(negedge clk);

        if (uart_enable !== 0 ||
            tx_enable !== 0 ||
            rx_enable !== 0 ||
            baud_div !== 32'd13)
            $fatal(1, "FAIL: Reset values");

        $display("PASS: Reset test");

        // --------------------------------
        // TEST 2: CTRL REGISTER
        // --------------------------------

        addr = 8'h00;
        wr_data = 32'h00000007;
        wr_en = 1;

        @(negedge clk);
        wr_en = 0;
        rd_en = 1;
        #1;

        if (rd_data !== 32'h00000007)
            $fatal(1, "FAIL: CTRL read/write");

        $display("PASS: CTRL register test");

        // --------------------------------
        // TEST 3: BAUD_DIV REGISTER
        // --------------------------------

        addr = 8'h08;
        wr_data = 32'd100;
        wr_en = 1;

        @(negedge clk);
        wr_en = 0;
        #1;

        if (rd_data !== 32'd100)
            $fatal(1, "FAIL: BAUD_DIV read/write");

        $display("PASS: BAUD_DIV register test");

        // --------------------------------
        // TEST 4: TX DATA AND START PULSE
        // --------------------------------

        addr = 8'h0C;
        wr_data = 32'h000000A5;
        wr_en = 1;
        rd_en = 0;

        @(posedge clk);
        #1;

        if (tx_data !== 8'hA5 || tx_start !== 1'b1)
            $fatal(1, "FAIL: TX_DATA write/start");

        $display("PASS: TX_DATA write/start");

        // Disable write at falling edge
        @(negedge clk);
        wr_en = 0;

        // Check pulse at next rising edge
        @(posedge clk);
        #1;

        if (tx_start !== 1'b0)
            $fatal(1, "FAIL: TX start pulse width");

        $display("PASS: TX start pulse width");

        // --------------------------------
        // TEST 5: RX DATA CAPTURE
        // --------------------------------

        @(negedge clk);
        rx_data = 8'h5A;
        rx_valid = 1;

        @(posedge clk);
        #1;

        if (dut.rx_data_reg !== 32'h0000005A)
            $fatal(1, "FAIL: RX_DATA capture");

        $display("PASS: RX_DATA capture");

        // --------------------------------
        // TEST 6: RX DATA READ
        // --------------------------------

        @(negedge clk);
        rx_valid = 0;
        addr = 8'h10;
        rd_en = 1;
        #1;

        if (rd_data !== 32'h0000005A)
            $fatal(1, "FAIL: RX_DATA read");

        $display("PASS: RX_DATA read");

        // --------------------------------
        // TEST 7: RX DATA READ REQUEST
        // --------------------------------

        // Current RTL generates rx_data_read only
        // when rx_valid and RX_DATA read overlap.
        rx_valid = 1;

        @(posedge clk);
        #1;

        if (rx_data_read !== 1'b1)
            $fatal(1, "FAIL: RX data read request");

        $display("PASS: RX data read request");

        // --------------------------------
        // TEST 8: STATUS REGISTER
        // --------------------------------

        @(negedge clk);
        addr = 8'h04;
        tx_busy = 1;
        rx_busy = 1;
        tx_done = 1;
        rx_valid = 1;
        framing_error = 1;
        rd_en = 1;
        #1;

        if (rd_data !== 32'h0000001F)
            $fatal(1, "FAIL: STATUS register");

        $display("PASS: STATUS register test");

        // --------------------------------
        // ALL TESTS COMPLETE
        // --------------------------------

        $display("--------------------------------");
        $display("ALL REGISTER TESTS PASSED");
        $display("--------------------------------");

        $finish;

    end

endmodule

