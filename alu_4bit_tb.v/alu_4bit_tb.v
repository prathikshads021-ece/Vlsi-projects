`timescale 1ns/1ps

module alu_4bit_tb;

reg [3:0] a, b;
reg [2:0] sel;
wire [3:0] result;
wire zero, carry;

alu_4bit uut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result),
    .zero(zero),
    .carry(carry)
);

initial begin
    $display(“Testing 4-bit ALU”);
    
    a = 4’b1010; b = 4’b0101; sel = 3’b000; #10;
    $display(“ADD: a=%d b=%d result=%d”, a, b, result);
    
    a = 4’b1010; b = 4’b0011; sel = 3’b001; #10;
    $display(“SUB: a=%d b=%d result=%d”, a, b, result);
    
    a = 4’b1010; b = 4’b0101; sel = 3’b010; #10;
    $display(“AND: result=%d”, result);
    
    a = 4’b1010; b = 4’b0101; sel = 3’b011; #10;
    $display(“OR: result=%d”, result);
    
    a = 4’b1010; b = 4’b0101; sel = 3’b100; #10;
    $display(“XOR: result=%d”, result);
    
    a = 4’b1010; sel = 3’b101; #10;
    $display(“NOT A: result=%d”, result);
    
    $display(“Test Completed”);
    $finish;
end

endmodule
