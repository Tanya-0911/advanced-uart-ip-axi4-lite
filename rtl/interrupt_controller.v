`timescale 1ns/1ps
module interrupt_controller (

    input wire clk,
    input wire rst_n,

    input wire tx_done,
    input wire rx_valid,
    input wire framing_error,

    output wire irq

);

    // Event-based interrupt generation.
    // Each event is already a one-clock-cycle pulse.

    assign irq = tx_done | rx_valid | framing_error;

endmodule
