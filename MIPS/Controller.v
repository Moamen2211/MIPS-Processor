module Controller
(

 input wire [5:0] OP_Code,
 input wire [5:0] FUNC,
 input wire       Zero,

 output wire      Reg_Write,
 output wire      Reg_Dst,
 output wire      Alu_Src,
 output wire      PCS_rc,
 output wire      Mem_To_Reg,
 output wire [2:0]ALU_Cont,
 output wire      Jump,
 output wire      Mem_Write


);


wire [1:0] ALU_OP;
wire Branch;




ALU_Decoder alu_decoder
(
 .ALU_OP  (ALU_OP),
 .FUNC    (FUNC),
 .ALU_Cont(ALU_Cont)
  
);



Main_Decoder main_decoder
(
  .OP_Code   (OP_Code   ),
  .Reg_Write (Reg_Write ),
  .Reg_Dst   (Reg_Dst   ),
  .Alu_Src   (Alu_Src   ),
  .Branch    (Branch    ),
  .Mem_Write (Mem_Write ),
  .Mem_To_Reg(Mem_To_Reg),
  .ALU_OP    (ALU_OP    ),
  .Jump      (Jump      )
);

assign PCS_rc = Branch && Zero;

endmodule