module alu (A,B,ALU_control,Result,Z,N,V,C);
input [31:0] A,B;
input [2:0]ALU_control;
output [31:0] Result;
output Z, N, V, C;
wire [31:0] a_and_b;
wire [31:0] a_or_b;
wire [31:0] not_b;
wire [31:0] mux_1;
wire [31:0] sum;
wire [31:0] mux_2;
wire c_out;
wire [31:0] slt;
// for and gate result
assign a_and_b = A&B;
// for or gate result
assign a_or_b=A|B; 
// for not gate result
assign not_b= ~B;
// for getting mux result
assign mux_1=(ALU_control[0]==1'b0)?B:not_b;
//for getting sum and subtraction value , ALU_control[0] this part is included because we needed 2's compliment technique to solve A-B
assign {c_out,sum}= A+ mux_1+ALU_control[0];
//for zero extension
assign slt={{31{1'b0}},sum[31]};
//for getting values finally after mux_2
assign mux_2=(ALU_control[2:0]==3'b000)?sum:(ALU_control[2:0]==3'b001)?sum:(ALU_control[2:0]==3'b010)?a_and_b:(ALU_control[2:0]==3'b011)?a_or_b:(ALU_control[2:0]==3'b101)?slt:32'h00000000;
// for getting final result
assign Result = mux_2;
// zero flag assignment
assign Z=&(~Result);
// negative flag assignment
assign N=Result[31];
// carry flag assignment
assign C=c_out&(~ALU_control[1]);
//overflow flag assignment
assign V=(~(ALU_control[1]))&(B[31]^sum[31])&((A[31]&B[31]&ALU_control[0]));
endmodule