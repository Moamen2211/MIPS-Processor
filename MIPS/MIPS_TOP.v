module MIPS_TOP
(
	input wire        CLK, 
	input wire        RST,
	input wire [31:0] Inst,
	input wire [31:0] Read_Data,
	
	
	output wire [31:0] ALU_OUT,
	output wire [31:0] Write_Data,
	output wire [31:0] PC, 
    output wire        Mem_Write // To Main Memory
);

///////////// Internal Signals /////////
wire        Zero      ;
wire        Reg_Write ;
wire        Reg_Dst   ;
wire        Alu_Src   ;
wire        PCS_rc    ;
wire        Mem_To_Reg;
wire [2:0]  ALU_Cont  ;
wire        Jump      ;


//////////////////////////////////////////


Data_Path data_path
(
  .CLK       (CLK),
  .RST       (RST),
  .Inst      (Inst),
  .Read_Data (Read_Data),
  .Reg_Write (Reg_Write),
  .Reg_Dst   (Reg_Dst),
  .Alu_Src   (Alu_Src),
  .PCS_rc    (PCS_rc),
  .Mem_To_Reg(Mem_To_Reg),
  .ALU_Cont  (ALU_Cont),
  .Jump      (Jump),
  .ALU_OUT   (ALU_OUT),
  .Write_Data(Write_Data),
  .Current_PC(PC),
  .Zero      (Zero)
 );

 
Controller contr
(
  .OP_Code   (Inst[31:26]),
  .FUNC      (Inst[5:0]),
  .Zero      (Zero),
  .Reg_Write (Reg_Write),
  .Reg_Dst   (Reg_Dst),
  .Alu_Src   (Alu_Src),
  .PCS_rc    (PCS_rc),
  .Mem_To_Reg(Mem_To_Reg),
  .ALU_Cont  (ALU_Cont),
  .Jump      (Jump),
  .Mem_Write (Mem_Write)
  
  );
  
endmodule