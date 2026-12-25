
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
    // TX FIFO BURST SCOREBOARD TEST

        $display("INFO: Starting TX FIFO burst test");

        burst_received = 0;
        burst_monitor = 1;

        // Queue five bytes without waiting for TX to become idle.
        for (burst_i = 0; burst_i < 5; burst_i = burst_i + 1) begin
            axi_write(8'h0C, {24'd0, burst_expected[burst_i]});
            $display("INFO: Queued byte %h", burst_expected[burst_i]);
        end

        // Wait for all five bytes to be received.
        burst_wait = 0;

        while ((burst_received < 5) && (burst_wait < 10000)) begin
            @(negedge clk);
            burst_wait = burst_wait + 1;
        end

        burst_monitor = 0;

        if (burst_received != 5) begin
            $display("FAIL: TX FIFO burst received %0d/5 bytes",
                     burst_received);
            $finish;
        end

        $display("PASS: TX FIFO burst scoreboard 5/5");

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

