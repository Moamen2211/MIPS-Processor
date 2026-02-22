module Data_Path
(
	input wire 		  CLK, 
	input wire        RST,
	input wire [31:0] Inst,
	input wire [31:0] Read_Data,
	input wire        Reg_Write,
	input wire        Reg_Dst,
	input wire        Alu_Src,
	input wire        PCS_rc,
	input wire        Mem_To_Reg,
	input wire [2:0]  ALU_Cont,
	input wire        Jump,
	
	
	output wire [31:0] ALU_OUT,
	output wire [31:0] Write_Data,
	output wire [31:0] Current_PC, 
	output wire        Zero 

);
///////////////////////////////  Internal Wires /////////////////////

wire [31:0]SrcA;
wire [31:0]Reg_RD_2;          
wire [31:0]Src_B;
wire [4:0] MUX_Reg_Dst;
wire [31:0] MUX_Read_Data;
wire [31:0] O_Sign_Ex;

//////////////////////////  MUX_Read_Data --> MUX Select from ALU_out or Memory_out  ///////////////////

assign MUX_Read_Data = Mem_To_Reg ?  Read_Data : ALU_OUT;


///////////////////////////    Sign_Extention   //////////////////////////////////

assign O_Sign_Ex = {{16{Inst[15]}}, Inst[15:0]};

//////////////////////////   MUX_Src_B  ///////////////////////////////


assign Src_B = Alu_Src ?  O_Sign_Ex : Reg_RD_2;


//////////////////////////   MUX_Reg_Dst  ///////////////////////////////

assign MUX_Reg_Dst = Reg_Dst ?  Inst[15:11] : Inst[20:16];

/////////////////////////////////////////////////////////////////////

ALU alu
(
  .SrcA    (SrcA),
  .SrcB    (Src_B),
  .ALU_Cont(ALU_Cont),
  .Zero    (Zero),
  .Result  (ALU_OUT)
    
);
Reg_File register_file
(

  .CLK (CLK),
  .RST (RST),
  .A_1 (Inst[25:21]),
  .A_2 (Inst[20:16]),
  .A_3 (MUX_Reg_Dst),
  .WD_3(MUX_Read_Data),
  .WE_3(Reg_Write),
  .RD_1(SrcA),
  .RD_2(Reg_RD_2)    
);
assign Write_Data = Reg_RD_2;

wire [31:0] Next_PC;
//////////////////////////  Program_Counter  //////////////////////////////////
reg [31:0] Prog_Count;
always @(posedge CLK , negedge RST)
begin
		if (!RST)
			begin
			Prog_Count <= 32'b0;
			end
		else
			begin			
			Prog_Count <= Next_PC ;
			end 
	end
	
assign Current_PC = Prog_Count; 

///////////////////////////////    PC_Branch   //////////////////////////////////
wire [31:0]PC_Branch;

assign PC_Branch = ( (Prog_Count + 32'd4) + (O_Sign_Ex << 2) );

///////////////////////////    MUX_1   //////////////////////////////////
wire [31:0] Mux_1_Out; 

assign Mux_1_Out = PCS_rc ? PC_Branch : Prog_Count + 32'd4;

///////////////////////////    MUX_2   //////////////////////////////////

assign Next_PC = Jump ? {Prog_Count[31:28], Inst[25:0], 2'b00} : Mux_1_Out;


endmodule