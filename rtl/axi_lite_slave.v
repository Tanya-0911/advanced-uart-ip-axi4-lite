`timescale 1ns/1ps

module axi_lite_slave (
    input wire ACLK,
    input wire ARESETN,

    // AXI Write Address Channel
    input wire [7:0] AWADDR,
    input wire AWVALID,
    output wire AWREADY,

    // AXI Write Data Channel
    input wire [31:0] WDATA,
    input wire [3:0] WSTRB,
    input wire WVALID,
    output wire WREADY,

    // AXI Write Response Channel
    output reg [1:0] BRESP,
    output reg BVALID,
    input wire BREADY,

    // AXI Read Address Channel
    input wire [7:0] ARADDR,
    input wire ARVALID,
    output wire ARREADY,

    // AXI Read Data Channel
    output reg [31:0] RDATA,
    output reg [1:0] RRESP,
    output reg RVALID,
    input wire RREADY,

    // UART Register Interface
    output reg [7:0] reg_addr,
    output reg reg_wr_en,
    output reg reg_rd_en,
    output reg [31:0] reg_wr_data,
    input wire [31:0] reg_rd_data
);

    // AXI response codes
    localparam OKAY   = 2'b00;
    localparam SLVERR = 2'b10;
    localparam DECERR = 2'b11;

    // Write address/data buffers
    reg [7:0] awaddr_buf;
    reg [31:0] wdata_buf;
    reg [3:0] wstrb_buf;

    reg aw_pending;
    reg w_pending;

    // Select buffered or currently arriving values
    wire aw_available;
    wire w_available;

    wire [7:0] selected_awaddr;
    wire [31:0] selected_wdata;
    wire [3:0] selected_wstrb;

    assign AWREADY = !aw_pending && !BVALID &&
                     !RVALID && !reg_rd_en;

    assign WREADY = !w_pending && !BVALID &&
                    !RVALID && !reg_rd_en;

    assign ARREADY = !RVALID && !BVALID &&
                 !aw_pending && !w_pending &&
                 !reg_rd_en && !AWVALID && !WVALID;

    assign aw_available = aw_pending || (AWVALID && AWREADY);
    assign w_available  = w_pending || (WVALID && WREADY);

    assign selected_awaddr =
        aw_pending ? awaddr_buf : AWADDR;

    assign selected_wdata =
        w_pending ? wdata_buf : WDATA;

    assign selected_wstrb =
        w_pending ? wstrb_buf : WSTRB;

    // Check whether an address is a valid register address
    function valid_address;
        input [7:0] address;
        begin
            case (address)
                8'h00, 8'h04, 8'h08, 8'h0C, 8'h10:
                    valid_address = 1'b1;
                default:
                    valid_address = 1'b0;
            endcase
        end
    endfunction

    // Check whether an address is writable
    function writable_address;
        input [7:0] address;
        begin
            case (address)
                8'h00, 8'h08, 8'h0C:
                    writable_address = 1'b1;
                default:
                    writable_address = 1'b0;
            endcase
        end
    endfunction

    // Write response generation
    function [1:0] write_response;
        input [7:0] address;
        input [3:0] strobe;
        begin
            if (address[1:0] != 2'b00 ||
                !valid_address(address))
                write_response = DECERR;
            else if (!writable_address(address) ||
                     strobe != 4'b1111)
                write_response = SLVERR;
            else
                write_response = OKAY;
        end
    endfunction

    // Read response generation
    function [1:0] read_response;
        input [7:0] address;
        begin
            if (address[1:0] != 2'b00 ||
                !valid_address(address))
                read_response = DECERR;
            else
                read_response = OKAY;
        end
    endfunction

    // Main AXI controller
    always @(posedge ACLK or negedge ARESETN) begin
        if (!ARESETN) begin
            awaddr_buf <= 8'd0;
            wdata_buf  <= 32'd0;
            wstrb_buf  <= 4'd0;

            aw_pending <= 1'b0;
            w_pending  <= 1'b0;

            BRESP  <= OKAY;
            BVALID <= 1'b0;

            RDATA  <= 32'd0;
            RRESP  <= OKAY;
            RVALID <= 1'b0;

            reg_addr    <= 8'd0;
            reg_wr_en   <= 1'b0;
            reg_rd_en   <= 1'b0;
            reg_wr_data <= 32'd0;
        end
        else begin
            // Default to inactive register strobes
            reg_wr_en <= 1'b0;
            reg_rd_en <= 1'b0;

            // Accept write address independently
            if (AWVALID && AWREADY) begin
                awaddr_buf <= AWADDR;
                aw_pending <= 1'b1;
            end

            // Accept write data independently
            if (WVALID && WREADY) begin
                wdata_buf  <= WDATA;
                wstrb_buf  <= WSTRB;
                w_pending  <= 1'b1;
            end

            // Execute write when both channels are available
            if (aw_available && w_available && !BVALID) begin
                aw_pending <= 1'b0;
                w_pending  <= 1'b0;

                BRESP  <= write_response(
                    selected_awaddr,
                    selected_wstrb
                );

                BVALID <= 1'b1;

                if (write_response(
                    selected_awaddr,
                    selected_wstrb
                ) == OKAY) begin
                    reg_addr    <= selected_awaddr;
                    reg_wr_data <= selected_wdata;
                    reg_wr_en   <= 1'b1;
                end
            end

            // Hold write response until accepted
            if (BVALID && BREADY) begin
                BVALID <= 1'b0;
            end

            // Accept read address
            if (ARVALID && ARREADY) begin
                reg_addr <= ARADDR;

                RRESP <= read_response(ARADDR);

                if (read_response(ARADDR) == OKAY) begin
    reg_rd_en <= 1'b1;
end
else begin
    RDATA  <= 32'd0;
    RVALID <= 1'b1;
end
            end

            // Capture register data one cycle after read request
            if (reg_rd_en) begin
                RDATA  <= reg_rd_data;
                RVALID <= 1'b1;
            end

            // Hold read response until accepted
            if (RVALID && RREADY) begin
                RVALID <= 1'b0;
            end
        end
    end

endmodule
