
`timescale 1ns/1ps

module uart_top (

    // System interface
    input wire clk,
    input wire rst_n,

    // AXI4-Lite Write Address
    input wire [7:0] AWADDR,
    input wire AWVALID,
    output wire AWREADY,

    // AXI4-Lite Write Data
    input wire [31:0] WDATA,
    input wire [3:0] WSTRB,
    input wire WVALID,
    output wire WREADY,

    // AXI4-Lite Write Response
    output wire [1:0] BRESP,
    output wire BVALID,
    input wire BREADY,

    // AXI4-Lite Read Address
    input wire [7:0] ARADDR,
    input wire ARVALID,
    output wire ARREADY,

    // AXI4-Lite Read Data
    output wire [31:0] RDATA,
    output wire [1:0] RRESP,
    output wire RVALID,
    input wire RREADY,

    // UART serial interface
    input wire uart_rxd,
    output wire uart_txd,

    // Interrupt
    output wire irq

);

    // ------------------------------------------------
    // Internal AXI register interface
    // ------------------------------------------------

    wire [7:0] reg_addr;
    wire reg_wr_en;
    wire reg_rd_en;
    wire [31:0] reg_wr_data;
    wire [31:0] reg_rd_data;

    // ------------------------------------------------
    // UART register outputs
    // ------------------------------------------------

    wire uart_enable;
    wire tx_enable;
    wire rx_enable;

    wire [31:0] baud_div;

    wire tx_start;
    wire [7:0] tx_data;

    wire rx_data_read;

    // ------------------------------------------------
    // UART status signals
    // ------------------------------------------------

    wire tx_busy;
    wire rx_busy;

    wire tx_done;
    wire rx_valid;
    wire framing_error;

    wire [7:0] rx_data;

    // ------------------------------------------------
    // Baud generator
    // ------------------------------------------------

    wire baud_tick;

    // ------------------------------------------------
    // AXI4-Lite Slave
    // ------------------------------------------------

    axi_lite_slave axi_slave (

        .ACLK(clk),
        .ARESETN(rst_n),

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

    // ------------------------------------------------
    // UART Register Bank
    // ------------------------------------------------

    uart_registers registers (

        .clk(clk),
        .rst_n(rst_n),

        .addr(reg_addr),
        .wr_en(reg_wr_en),
        .rd_en(reg_rd_en),
        .wr_data(reg_wr_data),
        .rd_data(reg_rd_data),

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

    // ------------------------------------------------
    // Baud Generator
    // ------------------------------------------------

    baud_generator baud_gen (

        .clk(clk),
        .rst_n(rst_n),

        .enable(uart_enable && tx_enable && tx_busy),
        .divisor(baud_div),

        .baud_tick(baud_tick)

    );

    // ------------------------------------------------
    // UART Transmitter
    // ------------------------------------------------

    uart_tx transmitter (

        .clk(clk),
        .rst_n(rst_n),
        .baud_tick(baud_tick),

        .tx_start(tx_start),
        .tx_data(tx_data),

        .txd(uart_txd),
        .tx_busy(tx_busy),
        .tx_done(tx_done)

    );

    // ------------------------------------------------
    // UART Receiver
    // ------------------------------------------------

    // Keep the RX input idle-high while reception is
    // disabled. The receiver itself has no enable port.

    wire rx_input;

    assign rx_input =
        (uart_enable && rx_enable) ? uart_rxd : 1'b1;

    uart_rx receiver (

        .clk(clk),
        .rst_n(rst_n),

        .rx_serial(rx_input),
        .clks_per_bit(baud_div),

        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .framing_error(framing_error),
        .rx_busy(rx_busy)

    );

    // ------------------------------------------------
    // Interrupt Controller
    // ------------------------------------------------

    interrupt_controller interrupt_ctrl (

        .clk(clk),
        .rst_n(rst_n),

        .tx_done(tx_done),
        .rx_valid(rx_valid),
        .framing_error(framing_error),

        .irq(irq)

    );

endmodule
