`timescale 1ns/1ps
module tb_alu_4bit;
    reg clk = 0, rst_n = 0;
    reg [3:0] a, b;
    reg [2:0] op;
    wire [3:0] result;
    wire carry, zero;
    integer i, x, y, errors = 0;
    reg [4:0] exp;

    alu_4bit dut (.clk(clk), .rst_n(rst_n), .a(a), .b(b), .op(op),
                  .result(result), .carry(carry), .zero(zero));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("simulation/alu_4bit.vcd");
        $dumpvars(0, tb_alu_4bit);
        #1 {op, a, b} = 0;
        @(posedge clk); #1;
        if ({carry, result, zero} !== 6'b000001) errors = errors + 1;
        rst_n = 1;
        for (i = 0; i < 2048; i = i + 1) begin
            @(negedge clk);
            {op, a, b} = i;
            x = a; y = b;
            case (op)
                0: exp = x + y;
                1: exp = {(x < y), 4'((x - y + 16) % 16)};
                2: exp = x & y;
                3: exp = x | y;
                4: exp = x ^ y;
                5: exp = 15 - x;
                6: exp = x * 2;
                7: exp = x / 2;
            endcase
            @(posedge clk); #1;
            if ({carry, result} !== exp || zero !== (exp[3:0] == 0)) errors = errors + 1;
        end
        if (errors == 0) $display("PASS: reset and 2048 vectors");
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
