module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] Y
);

always @(*) begin
    case (sel)
        3'b000: Y = A + B;   // Addition
        3'b001: Y = A - B;   // Subtraction
        3'b010: Y = A & B;   // AND
        3'b011: Y = A | B;   // OR
        3'b100: Y = A ^ B;   // XOR
        3'b101: Y = ~A;      // NOT
        3'b110: Y = A + 1;   // Increment
        3'b111: Y = A - 1;   // Decrement
    endcase
end

endmodule
//With carry: Result = 0000, Carry = 1
//Without carry: Result = 0000 only (the carry bit is lost).

//So, yes, a basic ALU can be designed without a carry output, but it cannot indicate overflow in arithmetic operations.

/*
module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] Y,
    output reg carry
);

always @(*) begin
    carry = 1'b0;

    case (sel)
        3'b000: {carry, Y} = A + B;   // Addition
        3'b001: {carry, Y} = A - B;   // Subtraction
        3'b010: Y = A & B;            // AND
        3'b011: Y = A | B;            // OR
        3'b100: Y = A ^ B;            // XOR
        3'b101: Y = ~A;               // NOT
        3'b110: {carry, Y} = A + 1;   // Increment
        3'b111: {carry, Y} = A - 1;   // Decrement
    endcase
end

endmodule
*/


