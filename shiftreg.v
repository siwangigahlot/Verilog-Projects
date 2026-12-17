`timescale 1ns/1ns
module shift_register (
    input wire clk,        // Clock input
    input wire reset,      // Synchronous reset
    input wire data_in,    // Serial data input
    output reg data_out,   // Serial data output
    output reg [3:0] reg_content // Current register content
);

    // 4-bit shift register
    reg [3:0] shift_reg;

    always @(posedge clk) begin
        if (reset) begin
            shift_reg <= 4'b0000;
            data_out <= 1'b0;
        end
        else begin
            // Shift left and insert new data
            shift_reg <= {shift_reg[2:0], data_in};
            data_out <= shift_reg[3];
        end
    end

    // Assign register content to output
    always @(*) begin
        reg_content = shift_reg;
    end

endmodule
