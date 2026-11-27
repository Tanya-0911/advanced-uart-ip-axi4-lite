
`timescale 1ns/1ps

module uart_registers (
    input wire clk,
    input wire rst_n,

    // Simple register interface (AXI bridge will connect later)
    input wire [7:0] addr,
    input wire wr_en,
    input wire rd_en,
    input wire [31:0] wr_data,
    output reg [31:0] rd_data,

    // UART status inputs
    input wire tx_busy,
    input wire rx_busy,
    input wire tx_done,
    input wire rx_valid,
    input wire framing_error,

    // UART control outputs
    output reg uart_enable,
    output reg tx_enable,
    output reg rx_enable,
    output reg [31:0] baud_div,

    // Transmitter interface
    output reg tx_start,
    output reg [7:0] tx_data,

    // Receiver interface
    input wire [7:0] rx_data,
    output reg rx_data_read
);

    // Register addresses
    localparam CTRL    = 8'h00;
    localparam STATUS  = 8'h04;
    localparam BAUD_DIV = 8'h08;
    localparam TX_DATA = 8'h0C;
    localparam RX_DATA = 8'h10;

    reg [31:0] rx_data_reg;

    // Register writes and control signals
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            uart_enable <= 1'b0;
            tx_enable   <= 1'b0;
            rx_enable   <= 1'b0;
            baud_div    <= 32'd13;
            tx_data     <= 8'd0;
            tx_start    <= 1'b0;
            rx_data_reg <= 32'd0;
            rx_data_read <= 1'b0;
        end
        else begin
            tx_start     <= 1'b0;
            rx_data_read <= 1'b0;

            if (wr_en) begin
                case (addr)
                    CTRL: begin
                        uart_enable <= wr_data[0];
                        tx_enable   <= wr_data[1];
                        rx_enable   <= wr_data[2];
                    end

                    BAUD_DIV: begin
                        baud_div <= wr_data;
                    end

                    TX_DATA: begin
                        if (uart_enable && tx_enable && !tx_busy) begin
                            tx_data  <= wr_data[7:0];
                            tx_start <= 1'b1;
                        end
                    end

                    default: begin
                    end
                endcase
            end

            if (rx_valid) begin
                rx_data_reg <= {24'd0, rx_data};
            end

            if (rd_en && addr == RX_DATA && rx_valid) begin
                rx_data_read <= 1'b1;
            end
        end
    end

    // Register reads
    always @(*) begin
        rd_data = 32'd0;

        if (rd_en) begin
            case (addr)
                CTRL: begin
                    rd_data = {
                        29'd0,
                        rx_enable,
                        tx_enable,
                        uart_enable
                    };
                end

                STATUS: begin
                    rd_data = {
                        27'd0,
                        framing_error,
                        rx_valid,
                        tx_done,
                        rx_busy,
                        tx_busy
                    };
                end

                BAUD_DIV: begin
                    rd_data = baud_div;
                end

                TX_DATA: begin
                    rd_data = {24'd0, tx_data};
                end

                RX_DATA: begin
                    rd_data = rx_data_reg;
                end

                default: begin
                    rd_data = 32'd0;
                end
            endcase
        end
    end

endmodule
