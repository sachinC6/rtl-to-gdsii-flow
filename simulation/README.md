Simulation output. From the repository root:

    iverilog -g2012 -o simulation/alu.out rtl/alu_4bit.v testbench/tb_alu_4bit.v
    vvp simulation/alu.out
