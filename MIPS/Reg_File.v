module Reg_File
(
	input wire        CLK,
	input wire        RST,
	input wire [4:0]  A_1,
	input wire [4:0]  A_2,
	input wire [4:0]  A_3,
	input wire [31:0] WD_3,
	input wire        WE_3,

	output wire [31:0] RD_1,
	output wire  [31:0] RD_2


);

reg [31:0] reg_file [31:0];
integer i;

always @ (posedge CLK, negedge RST) 
	begin
		if (!RST)
			begin
				for(i=0; i < 32; i=i+1  )
					begin
						reg_file[i] <= 32'b0;
					end	
			end
		else if ((WE_3) && (A_3 != 5'b00000))
			begin
				reg_file[A_3] <= WD_3;
			end
	end
	
	
	assign RD_1 = reg_file[A_1];
	assign RD_2 = reg_file[A_2];
	
	
endmodule