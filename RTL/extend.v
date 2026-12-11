module extend(IN,IMM_EXT);
//input 
 input [31:0]IN;
 output [31:0]IMM_EXT;
 assign IMM_EXT=(IN[31])?{{20{1'b1}},IN[31:20]}:
                 {{20{1'b0}},IN[31:20]};
endmodule 
//here we are basically sign extending depending on what the most significant bit is we we covering the rest with the same number
