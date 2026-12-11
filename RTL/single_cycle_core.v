//`include "program_counter.v"
//`include "Instruction_Memory.v"
//`include "register_file.v"
//`include "extend.v"
//`include "ALU.v"
//`include "cu_unit_top.v"
//`include "data_memory.v"
//`include "pc_adder.v"
module single_cycle_core(CLK,RST);

  input CLK,RST;
  wire [31:0] PC_TOP,RD_INSTR,RD1_TOP,IMM_EXT_TOP,ALU_RESULT,READ_DATA,PCPlus4;
  wire REG_WRITE;
  wire [2:0]ALUCONTROL_TOP;

  prg_counter pc(
    .PC_Next(PCPlus4),
    .PC(PC_TOP),
    .CLK(CLK),
    .RST(RST)
    );

  pc_adder pc_adder(
    .a(PC_TOP),
    .b(32'd4),
    .c(PCPlus4)
    );

  instr_memory instruction_mem(
    .A(PC_TOP),
    .RD(RD_INSTR),
    .RST(RST)
    );
   
    reg_file reg_file(
        .A1(RD_INSTR[19:15]),
        .A2(),
        .A3(RD_INSTR[11:7]),
        .WD3(READ_DATA),
        .WE3(REG_WRITE),
        .CLK(CLK),
        .RD1(RD1_TOP),
        .RD2(),
        .RST(RST)
    );
    
    extend  extend(
        .IN(RD_INSTR),
        .IMM_EXT(IMM_EXT_TOP)
    );
    
    alu  alu(
        .A(RD1_TOP),
        .B(IMM_EXT_TOP),
        .ALU_control(ALUCONTROL_TOP),
        .Result(ALU_RESULT),
        .Z(),
        .N(),
        .V(),
        .C());
    
    cu_unit_top cu_unit_top(
        .OP(RD_INSTR[6:0]),
        .RegWrite(REG_WRITE),
        .ImmSrc(),
        .ALUSrc(),
        .MemWrite(),
        .ResultSrc(),
        .Branch(),
        .Funct3(RD_INSTR[14:12]),
        .Funct7(),
        .ALUControl(ALUCONTROL_TOP)
        );
    
    Data_Memory Data_Memory(
        .rst(RST),
        .A(ALU_RESULT),
        .WD(),
        .clk(CLK),
        .WE(),
        .RD(READ_DATA) 
        );

    
endmodule