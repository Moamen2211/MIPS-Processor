module ALU 
(
	input wire [31:0] SrcA,
	input wire [31:0] SrcB,
	input wire [2:0]  ALU_Cont,
	
	output wire 	      Zero,
	output reg [31:0] Result

);

assign Zero = (Result == 32'b0);

always @ (*)
	begin
		
		Result = 32'b0;
		case (ALU_Cont)
		
		3'b000 : begin
			      Result = (SrcA & SrcB);
				 end
				 
		3'b001 : begin
			      Result = (SrcA | SrcB);
				 end

		3'b010 : begin
			      Result = SrcA + SrcB;
				 end

		3'b110 : begin
				  Result = SrcA - SrcB;    
				 end

		3'b111 : begin
			         Result = ((SrcA) < (SrcB)) ? 32'd1 : 32'd0;
				 end				 
				 
		default : begin
			      Result = 32'b0;
				 
				 end				 
		endcase		 
	end
endmodule