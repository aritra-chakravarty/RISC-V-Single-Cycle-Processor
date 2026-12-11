module alu_decoder(
    input [1:0] ALUOp,
    input OP5,
    input Funct7,
    input [2:0] Funct3,
    output reg [2:0] ALUControl
);

    wire [1:0] concatenation;
    assign concatenation = {OP5, Funct7};

    always @(*) begin
        case(ALUOp)
            2'b00: ALUControl = 3'b000; 
            2'b01: ALUControl = 3'b001; 
            2'b10: begin
                case(Funct3)
                    3'b000: ALUControl = (concatenation == 2'b11) ? 3'b001 : 3'b000; 
                    3'b010: ALUControl = 3'b101; 
                    3'b110: ALUControl = 3'b011; 
                    3'b111: ALUControl = 3'b010; 
                    default: ALUControl = 3'b000;
                endcase
            end
            default: ALUControl = 3'b000;
        endcase
    end

endmodule