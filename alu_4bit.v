module alu_4bit(
    input [3:0] a, b,
    input [2:0] sel,
    output reg [4:0] result
);
always @(*)
begin
    case(sel)
        3’b000: result = a + b;
        3’b001: result = a - b;
        3’b010: result = a & b;
        3’b011: result = a | b;
        3’b100: result = a ^ b;
        3’b101: result = ~a;
        default: result = 5’b00000;
    endcase
end
endmodule
