module ALU_Decoder
(
	input wire [1:0] ALU_OP, 
	input wire [5:0] FUNC,
	
	output reg [2:0] ALU_Cont	
);

always @ (*) 
	begin 
		ALU_Cont = 3'b000;
		case (ALU_OP)
		2'b00 : ALU_Cont = 3'b010; 
		2'b01 : ALU_Cont = 3'b110; 
		2'b10 : begin              
			case(FUNC)
			   6'b100000 : ALU_Cont = 3'b010; 
			   6'b100010 : ALU_Cont = 3'b110; 
			   6'b100100 : ALU_Cont = 3'b000; 
			   6'b100101 : ALU_Cont = 3'b001; 
			   6'b101010 : ALU_Cont = 3'b111;
			default      : ALU_Cont = 3'b000;
			endcase
			end

		default   : ALU_Cont = 3'b000;				 
		endcase	       
	end
endmodule