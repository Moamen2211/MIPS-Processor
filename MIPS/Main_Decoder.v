module Main_Decoder
(
	input wire [5:0] OP_Code,
	
	output reg       Reg_Write,
	output reg       Reg_Dst,
	output reg       Alu_Src,
	output reg       Branch,
	output reg       Mem_Write,
	output reg       Mem_To_Reg,
	output reg [1:0] ALU_OP,
	output reg       Jump
	
);


always @ (*)
	begin
	Reg_Write   = 1'b0;
	Reg_Dst     = 1'b0;
	Alu_Src     = 1'b0;
	Branch      = 1'b0;
	Mem_Write   = 1'b0;
	Mem_To_Reg  = 1'b0;
	ALU_OP      = 2'b00;
	Jump        = 1'b0;
	
	    case(OP_Code)
			6'b000000 :
			begin
				     Reg_Write   = 1'b1;
			         Reg_Dst     = 1'b1;
			         Alu_Src     = 1'b0;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b10;
			         Jump        = 1'b0;
			end
			   
			6'b100011 :
			begin
				     Reg_Write   = 1'b1;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b1;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b1;
			         ALU_OP      = 2'b00;
			         Jump        = 1'b0;
			end

			6'b101011 :
			begin
				     Reg_Write   = 1'b0;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b1;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b1;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b00;
			         Jump        = 1'b0;
			end

			6'b000100 :
			begin
				     Reg_Write   = 1'b0;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b0;
			         Branch      = 1'b1;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b01;
			         Jump        = 1'b0;
			end

			6'b001000 :
			begin
				     Reg_Write   = 1'b1;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b1;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b00;
			         Jump        = 1'b0;
			end

			6'b000010 :
			begin
				     Reg_Write   = 1'b0;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b0;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b00;
			         Jump        = 1'b1;
			end			
			   
			default :
			begin
				     Reg_Write   = 1'b0;
			         Reg_Dst     = 1'b0;
			         Alu_Src     = 1'b0;
			         Branch      = 1'b0;
			         Mem_Write   = 1'b0;
			         Mem_To_Reg  = 1'b0;
			         ALU_OP      = 2'b00;
			         Jump        = 1'b0;
			end
		endcase
			
			
	end		
	
endmodule