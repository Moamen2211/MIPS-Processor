module Data_Memory 
(
  input wire        CLK,
  input wire        RST,
  input wire        WE, 
  input wire [31:0] A,
  input wire [31:0] WD, 
  
  output wire[31:0] RD

);  

reg [31:0] Mem [255:0];
integer i;
always @(posedge CLK, negedge RST) 
	begin
		if (!RST)
			begin
				for(i=0; i<256; i=i+1 )
					begin
						Mem[i[7:0]] <= 32'b0;
					end	
			end
		else if (WE)
			begin
				Mem[A[9:2]] <= WD;
			end
	end
	

	
	assign RD = Mem[A[9:2]];
	
endmodule				
		