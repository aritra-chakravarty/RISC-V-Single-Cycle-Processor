//`include "cu_main_decoder.v"
//`include "cu_alu_decoder.v"
module cu_unit_top(OP,RegWrite,ImmSrc,ALUSrc,MemWrite,ResultSrc,Branch,Funct3,Funct7,ALUControl);
    input [6:0] OP,Funct7;
    input [2:0] Funct3;
    output RegWrite,ALUSrc,MemWrite,ResultSrc,Branch;
    output [1:0] ImmSrc;
    output  [2:0] ALUControl;
    wire [1:0] ALUOp;
  main_decoder main_decoder(
    
    .OP(OP),
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .ALUSrc(ALUSrc),
    .ImmSrc(ImmSrc),
    .RegWrite(RegWrite),
    .ALUOp(ALUOp),
    .Branch(Branch)
  );
  alu_decoder alu_decoder(
    .ALUOp(ALUOp),
    .OP5(OP[5]),
    .Funct7(Funct7[5]),
    .Funct3(Funct3),
    .ALUControl(ALUControl)
  );


endmodule