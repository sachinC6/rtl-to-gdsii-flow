// Registered 4-bit ALU
module alu_4bit (
    input  wire       clk,
    input  wire       rst_n,   // synchronous, active low
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] op,
    output reg  [3:0] result,
    output reg        carry,   // carry out (ADD) or borrow (SUB)
    output reg        zero
);
    reg [4:0] next;

    always @(*) begin
        case (op)
            3'b000:  next = {1'b0, a} + {1'b0, b};   // ADD
            3'b001:  next = {1'b0, a} - {1'b0, b};   // SUB
            3'b010:  next = {1'b0, a & b};           // AND
            3'b011:  next = {1'b0, a | b};           // OR
            3'b100:  next = {1'b0, a ^ b};           // XOR
            3'b101:  next = {1'b0, ~a};              // NOT A
            3'b110:  next = {a, 1'b0};               // shift left
            default: next = {2'b00, a[3:1]};         // shift right
        endcase
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            result <= 4'd0;
            carry  <= 1'b0;
            zero   <= 1'b1;
        end else begin
            result <= next[3:0];
            carry  <= next[4];
            zero   <= (next[3:0] == 4'd0);
        end
    end
endmodule
