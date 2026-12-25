
`timescale 1ns/1ps

module uart_top (
<<<<<<< HEAD
=======

    // System interface
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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
<<<<<<< HEAD
);

    // ------------------------------------------------
    // AXI register interface
=======

);

    // ------------------------------------------------
    // Internal AXI register interface
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // ------------------------------------------------

    wire [7:0] reg_addr;
    wire reg_wr_en;
    wire reg_rd_en;
    wire [31:0] reg_wr_data;
    wire [31:0] reg_rd_data;

    // ------------------------------------------------
<<<<<<< HEAD
    // UART control registers
=======
    // UART register outputs
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // ------------------------------------------------

    wire uart_enable;
    wire tx_enable;
    wire rx_enable;
<<<<<<< HEAD
    wire [31:0] baud_div;

=======

    wire [31:0] baud_div;

    wire tx_start;
    wire [7:0] tx_data;

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    wire rx_data_read;

    // ------------------------------------------------
    // UART status signals
    // ------------------------------------------------

    wire tx_busy;
    wire rx_busy;
<<<<<<< HEAD
    wire tx_done;
    wire rx_valid;
    wire framing_error;
    wire [7:0] rx_data;

    // ------------------------------------------------
    // TX FIFO signals
    // ------------------------------------------------

    wire tx_fifo_wr_en;
    wire [7:0] tx_fifo_din;

    wire tx_fifo_rd_en;
    wire [7:0] tx_fifo_dout;

    wire tx_fifo_full;
    wire tx_fifo_empty;
    wire [4:0] tx_fifo_count;

    // ------------------------------------------------
    // TX controller signals
    // ------------------------------------------------

    reg tx_start;
    reg [7:0] tx_data;

    localparam TX_IDLE          = 3'd0;
    localparam TX_WAIT_FIFO     = 3'd1;
    localparam TX_START         = 3'd2;
    localparam TX_WAIT_BUSY_HIGH = 3'd3;
    localparam TX_WAIT_BUSY_LOW  = 3'd4;

    reg [2:0] tx_state;
    reg tx_fifo_rd_en_reg;

    assign tx_fifo_rd_en = tx_fifo_rd_en_reg;

    // ------------------------------------------------
=======

    wire tx_done;
    wire rx_valid;
    wire framing_error;

    wire [7:0] rx_data;

    // ------------------------------------------------
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // Baud generator
    // ------------------------------------------------

    wire baud_tick;

    // ------------------------------------------------
    // AXI4-Lite Slave
    // ------------------------------------------------

    axi_lite_slave axi_slave (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    );

    // ------------------------------------------------
    // UART Register Bank
    // ------------------------------------------------

    uart_registers registers (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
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

<<<<<<< HEAD
        .tx_fifo_full(tx_fifo_full),
        .tx_fifo_empty(tx_fifo_empty),
        .tx_fifo_count(tx_fifo_count),

        .tx_fifo_wr_en(tx_fifo_wr_en),
        .tx_fifo_din(tx_fifo_din),

=======
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        .uart_enable(uart_enable),
        .tx_enable(tx_enable),
        .rx_enable(rx_enable),
        .baud_div(baud_div),

<<<<<<< HEAD
        .rx_data(rx_data),
        .rx_data_read(rx_data_read)
    );

    // ------------------------------------------------
    // TX FIFO
    // ------------------------------------------------

    fifo #(
        .DATA_WIDTH(8),
        .DEPTH(16)
    ) tx_fifo (
        .clk(clk),
        .rst_n(rst_n),

        .wr_en(tx_fifo_wr_en),
        .rd_en(tx_fifo_rd_en),

        .din(tx_fifo_din),
        .dout(tx_fifo_dout),

        .full(tx_fifo_full),
        .empty(tx_fifo_empty),
        .count(tx_fifo_count)
    );

    // ------------------------------------------------
    // TX FIFO Controller
    // ------------------------------------------------

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_state          <= TX_IDLE;
            tx_fifo_rd_en_reg <= 1'b0;
            tx_start           <= 1'b0;
            tx_data            <= 8'd0;
        end
        else begin
            // Default pulse values
            tx_fifo_rd_en_reg <= 1'b0;
            tx_start           <= 1'b0;

            case (tx_state)

                TX_IDLE: begin
                    if (uart_enable && tx_enable &&
                        !tx_busy && !tx_fifo_empty) begin

                        tx_fifo_rd_en_reg <= 1'b1;
                        tx_state <= TX_WAIT_FIFO;
                    end
                end

                TX_WAIT_FIFO: begin
                    // FIFO updates dout on the read edge.
                    // The data is available after this edge.
                    tx_state <= TX_START;
                end

                TX_START: begin
                    tx_data  <= tx_fifo_dout;
                    tx_start <= 1'b1;
                    tx_state <= TX_WAIT_BUSY_HIGH;
                end

                TX_WAIT_BUSY_HIGH: begin
                    // Wait until transmitter accepts tx_start.
                    if (tx_busy)
                        tx_state <= TX_WAIT_BUSY_LOW;
                end

                TX_WAIT_BUSY_LOW: begin
                    // Wait until the complete frame is transmitted.
                    if (!tx_busy)
                        tx_state <= TX_IDLE;
                end

                default: begin
                    tx_state <= TX_IDLE;
                end

            endcase
        end
    end

    // ------------------------------------------------
=======
        .tx_start(tx_start),
        .tx_data(tx_data),

        .rx_data(rx_data),
        .rx_data_read(rx_data_read)

    );

    // ------------------------------------------------
>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    // Baud Generator
    // ------------------------------------------------

    baud_generator baud_gen (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        .clk(clk),
        .rst_n(rst_n),

        .enable(uart_enable && tx_enable && tx_busy),
        .divisor(baud_div),

        .baud_tick(baud_tick)
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    );

    // ------------------------------------------------
    // UART Transmitter
    // ------------------------------------------------

    uart_tx transmitter (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick(baud_tick),

        .tx_start(tx_start),
        .tx_data(tx_data),

        .txd(uart_txd),
        .tx_busy(tx_busy),
        .tx_done(tx_done)
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    );

    // ------------------------------------------------
    // UART Receiver
    // ------------------------------------------------

<<<<<<< HEAD
=======
    // Keep the RX input idle-high while reception is
    // disabled. The receiver itself has no enable port.

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    wire rx_input;

    assign rx_input =
        (uart_enable && rx_enable) ? uart_rxd : 1'b1;

    uart_rx receiver (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        .clk(clk),
        .rst_n(rst_n),

        .rx_serial(rx_input),
        .clks_per_bit(baud_div),

        .rx_data(rx_data),
        .rx_valid(rx_valid),
        .framing_error(framing_error),
        .rx_busy(rx_busy)
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    );

    // ------------------------------------------------
    // Interrupt Controller
    // ------------------------------------------------

    interrupt_controller interrupt_ctrl (
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
        .clk(clk),
        .rst_n(rst_n),

        .tx_done(tx_done),
        .rx_valid(rx_valid),
        .framing_error(framing_error),

        .irq(irq)
<<<<<<< HEAD
=======

>>>>>>> ccc7284963c1d644b0d4ce78392108e9fcc258ce
    );

endmodule
