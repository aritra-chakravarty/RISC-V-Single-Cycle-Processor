module main_decoder(
    input Zero,
    input [6:0] OP,
    output PcSrc,
    output ResultSrc,
    output MemWrite,
    output ALUSrc,
    output [1:0] ImmSrc,
    output RegWrite,
    output [1:0] ALUOp,
    output  Branch

); 
  assign RegWrite = ((OP == 7'b0000011) | (OP == 7'b0110011)) ? 1'b1 : 1'b0;

    assign MemWrite = (OP == 7'b0100011) ? 1'b1 : 1'b0;

    assign ResultSrc = (OP == 7'b0000011) ? 1'b1 : 1'b0;

    assign ALUSrc = ((OP == 7'b0000011) | (OP == 7'b0100011)) ? 1'b1 : 1'b0;

    assign ImmSrc = (OP == 7'b0100011) ? 2'b01 :
                    (OP == 7'b1100011) ? 2'b10 : 2'b00;

    assign ALUOp = (OP == 7'b0110011) ? 2'b10 :
                   (OP == 7'b1100011) ? 2'b01 : 2'b00;

    assign Branch = (OP == 7'b1100011) ? 1'b1 : 1'b0;

    assign PcSrc = Branch & Zero;

endmodule