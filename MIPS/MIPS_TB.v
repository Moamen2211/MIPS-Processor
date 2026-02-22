`timescale 1ns / 1ps

module MIPS_TB;
    
reg         CLK;
reg         RST;

wire [31:0]  Inst;        
wire [31:0]  Read_Data; 


wire [31:0] ALU_OUT;
wire [31:0] PC;          
wire [31:0] Write_Data;
wire        Mem_Write;
			 
MIPS_TOP MIPS_inst
(
    .CLK(CLK),
    .RST(RST),
    .Inst(Inst),
    .Read_Data(Read_Data),
	
    .ALU_OUT(ALU_OUT),
    .PC(PC),
    .Write_Data(Write_Data),
	.Mem_Write(Mem_Write)
);   
 
Instruction_Memory IMEM_inst 
(
    .A (PC), 
    .RD(Inst) 
);

Data_Memory DMEM_inst 
(
    .CLK(CLK),
    .RST(RST),
    .WE (Mem_Write),
    .A  (ALU_OUT),
    .WD (Write_Data),
    .RD (Read_Data) 
);


 initial begin
    $readmemh("simple_fibonacci.txt", IMEM_inst.I_Mem);
end

initial
 begin
    CLK = 1'b0;
 end

always #5 CLK = ~CLK;

initial
 begin
    RST = 0; 
    #10;
    RST = 1;
    #1100;
    $stop;
end



endmodule