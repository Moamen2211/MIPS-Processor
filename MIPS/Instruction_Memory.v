module Instruction_Memory
(
	input wire [31:0] A,
	
	output wire [31:0] RD
);

reg [31:0] I_Mem [31:0]; 


assign RD = I_Mem[A[6:2]]; 

endmodule