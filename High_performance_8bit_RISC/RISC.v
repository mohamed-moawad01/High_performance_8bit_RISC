module RISC (
input   wire [7 : 0] IN , // input port 

input   wire        rst , // Reset signal 

input   wire        clk , // clock signal

input   wire        intrn , // interupt signal

output  wire [7 : 0] out  // interupt signal

);

wire [7 : 0] PC_Data ;

wire [7 : 0] PC ;

wire [7 : 0] inst_ea ;

wire lf_stall ;

wire [7 : 0] inst_ea_addr ;

wire [7 : 0] Inst_ID ;

wire [7 : 0] Data_ra ;

wire [7 : 0] Data_wra ;

wire [7 : 0] Mem_wr_Data ;

wire  [ 5 : 0 ] INST_Format  ; 

wire PC_SEL ;

wire PC_Data_en ;

wire  [ 1 : 0 ] MEM_Data_ra_SEL ;

wire   MEM_wradd_SEL ;

wire MEM_wren ;

wire MEM_wr_Data_SEL ;

wire SP_DEC ;

wire SP_INC ;

wire expose ;

wire REG_wr_addr_SEL ;

wire [ 2 : 0 ] REG_wr_Data_SEL;

wire REG_wren ;

wire [ 5 : 0 ] ALU_FUN ;

wire OUT_en ;  

wire PC_SEL_EX;

wire  MEM_Data_ra_SEL_EX ;

wire  MEM_wradd_SEL_EX ;

wire MEM_wren_EX ;

wire MEM_wr_Data_SEL_EX ;

wire SP_DEC_EX ;

wire expose_EX ;

wire REG_wr_addr_SEL_EX ;

wire [2:0] REG_wr_Data_SEL_EX ;

wire REG_wren_EX ;

wire [5:0] ALU_FUN_EX ;

wire OUT_en_EX ;

wire [7:0] Imm_EX ;

wire [7:0] instruction_EX ;

wire [7:0] PC_EX ;

wire flush  ;

wire stall ;

wire [1:0] ForwardA ;

wire [1:0] ForwardB ;

wire [7 : 0] IN_ID ;

wire [7 : 0] IN_EX ;

wire PC_SEL_MEM;

wire  MEM_wradd_SEL_MEM;

wire MEM_wren_MEM;

wire MEM_wr_Data_SEL_MEM;

wire REG_wr_addr_SEL_MEM;

wire [2:0] REG_wr_Data_SEL_MEM;

wire REG_wren_MEM;

wire [5:0] ALU_FUN_MEM;

wire OUT_en_MEM;

wire [7:0] Imm_MEM;

wire [7:0] instruction_MEM;

wire [7:0] PC_MEM;

wire [7:0] ALU_OUT_MEM ;

wire flush_MEM ;

wire PC_Data_en_MEM ;

wire  MEM_Data_ra_SEL_MEM;

wire [7:0] MEM_Data_MEM ;

wire [7:0] IN_MEM ;

wire [7:0] R_ra_MEM ; 

wire [7:0] R_rb_MEM ; 

wire PC_SEL_WB;

wire REG_wr_addr_SEL_WB;

wire [2:0] REG_wr_Data_SEL_WB;

wire REG_wren_WB;

wire flush_WB;

wire PC_Data_en_WB;

wire [7:0] Imm_WB;

wire [7:0] ALU_OUT_WB;

wire [7:0] R_rb_WB;

wire [7:0] IN_WB ;

wire [7:0] MEM_Data_WB ;

wire [7:0] MEM_Data ;

wire [7:0] R_ra ;

wire [7:0] R_rb ;

wire [1:0] ra ;

wire [1:0] Reg_wr_addr ;

wire [7:0] Reg_Data ;

wire [7:0] A ;

wire [7:0] B ;

wire [7:0] B_i ;

wire ALU_OP ;

wire ALU_OP_EX ;

wire [7:0] Flags_OUT_CCR ;

wire [7:0] ALU_OUT ;

wire [3:0] Flags_OUT ;

wire [7:0] ALU_Flags_IN ;

wire [7:0] instruction_WB ;

wire [7:0] R_ra_WB ;

wire [7:0] intrn_PC_ID ;

wire [7:0] intrn_PC_EX ;

wire [7:0] intrn_PC_MEM ;

wire [7:0] intrn_PC_WB ;

wire  intrn_WB ;

wire intrn_MEM ; 

wire  intrn_EX ; 

wire intrn_ID ;

wire [7 : 0] F_MEM_Data ;

wire L_stall ;

wire intrn_state ;

wire ForwardP ;

wire [7:0] Forward_Rb ;

wire ForwardPO ;

wire [7:0] ex_mem_value ;

/*********************************************/
/*        Program_counter instantiation      */
/*********************************************/
Program_Counter u_Program_Counter (
    .clk            (clk),
    // clock signal

    .rst            (rst),
    // reset signal

    .intr           (intrn_WB),
    // interupt signal

    .L_stall        (L_stall) ,

    .Data           (PC_Data),
    //for JMP

    .rst_ea_data    (inst_ea),
    // Memory data for M[0] 

    .Data_en        (PC_Data_en_WB),
    // Data read enable 

    .PC             (PC)
);

/*********************************************/
/*   Program_counter_Data_mux instantiation  */
/*********************************************/
MUX_2x1 u_MUX_2x1 (
    .in0    (R_rb_WB),
    .in1    (MEM_Data_WB), 
    .sel    (PC_SEL_WB),
    .out    (PC_Data)
);


/*********************************************/
/*         inst_addr_MUX instantiation       */
/*********************************************/
MUX_3x1_ins_ra u_MUX_3x1_ins_ra (
    .in0    (PC),
    //first input 

    .in1    (8'b1),
    //second input

    .in2    (8'b0),
    //second input

    .sel    ({rst , intrn_WB}),
    //selection line

    // output data
    .out    (inst_ea_addr)
);

/*********************************************/
/*            Memory instantiation           */
/*********************************************/
Memory u_Memory (
    .clk             (clk),
    .rst             (rst),
    .PC              (inst_ea_addr),
    .wr_data_addr    (Data_wra),
    .wr_data         (F_MEM_Data),
    .wr_en           (MEM_wren_MEM),
    .rd_addr         (Data_ra),
    .inst_ea         (inst_ea),
    .Data            (MEM_Data)
);

/*********************************************/
/*        Mem_Data_ra_mux instantiation      */
/*********************************************/
MUX_2x1 Mem_Data_ra_mux (
    .in0    (Imm_MEM),
    //first input 

    .in1    (R_ra_MEM),
    //second input 

    .sel    (MEM_Data_ra_SEL_MEM),
    //selection line

    // output data
    .out    (Data_ra)
);

/*********************************************/
/*        Mem_Data_wra_mux instantiation      */
/*********************************************/
MUX_2x1 Mem_Data_wra_mux (
    .in0    (Imm_MEM),
    //first input 

    .in1    (R_ra_MEM),
    //second input 

    .sel    (MEM_wradd_SEL_MEM),
    //selection line

    // output data
    .out    (Data_wra)
);

/*********************************************/
/*     Mem_Data_wrdata_mux instantiation     */
/*********************************************/
MUX_2x1 Mem_Data_wrdata_mux (
    .in0    (Forward_Rb),
    //first input 

    .in1    (PC_MEM),
    //second input 

    .sel    (MEM_wr_Data_SEL_MEM),
    //selection line

    // output data
    .out    (Mem_wr_Data)
);

/*********************************************/
/*    interupt_MEM_data_MUX instantiation    */
/*********************************************/
MUX_2x1 interupt_MEM_data_MUX (
    .in0    (Mem_wr_Data),
    //first input 

    .in1    (intrn_PC_MEM),
    //second input 

    .sel    (intrn_MEM),
    //selection line

    // output data
    .out    (F_MEM_Data)
);

/*********************************************/
/*            IF instantiation               */
/*********************************************/
IF u_IF (
    .clk        (clk),
    // System Clock
    .rst        (rst),
    // System Reset (Active Low)
    .stall      (stall | L_stall),
    // Freeze pipeline (keep current instruction)
	.flush      (flush_MEM | flush_WB | intrn_MEM | intrn_WB),
    .IN         (IN) ,
    //flush the instruction
    // Inputs from Fetch Stage
    .Inst_IF    (inst_ea),
    .intrn_PC   (PC) ,
    .intrn      (intrn) ,
    // Instruction fetched from Memory module

    // Outputs to Decode Stage
    // Propagated Instruction for Control_Unit & Reg_File
    .Inst_ID    (Inst_ID) ,
    .IN_ID      (IN_ID) ,
    .intrn_PC_ID (intrn_PC_ID) ,
    .intrn_ID    (intrn_ID)
    
);


/*********************************************/
/*         L_Format instantiation            */
/*********************************************/
L_format u_L_format (
    .clk       (clk),
    .rst       (rst),
    .ID_ins    (Inst_ID),
    .imm       (Imm_EX) ,
    .EX_ins    (instruction_EX) ,
    .L_stall   (L_stall) ,
    .stall     (stall)
);

/*********************************************/
/*         Control_unit instantiation        */
/*********************************************/
Control_Unit u_Control_Unit (
    .INST_Format        (Inst_ID [7 : 2]),
    .PC_SEL             (PC_SEL),
    .MEM_Data_ra_SEL    (MEM_Data_ra_SEL),
    .MEM_wradd_SEL      (MEM_wradd_SEL),
    .MEM_wren           (MEM_wren),
    .MEM_wr_Data_SEL    (MEM_wr_Data_SEL),
    .intrn              (intrn_ID) ,
    .SP_DEC             (SP_DEC),
    .SP_INC             (SP_INC),
    .expose             (expose),
    .REG_wr_addr_SEL    (REG_wr_addr_SEL),
    .REG_wr_Data_SEL    (REG_wr_Data_SEL),
    .REG_wren           (REG_wren),
    .ALU_FUN            (ALU_FUN),
    .OUT_en             (OUT_en) ,
    .ALU_OP             (ALU_OP) ,
    .stall              (stall)  ,
    .L_stall            (L_stall) 
);


/*********************************************/
/*            ID instantiation               */
/*********************************************/
ID u_ID (
    .clk                   (clk),
    .rst                   (rst),
    .flush                 (flush_MEM | intrn_MEM),
    .stall                 (stall),
    .L_stall               (L_stall) ,
    .PC_SEL_ID             (PC_SEL),
    .MEM_Data_ra_SEL_ID    (MEM_Data_ra_SEL),
    .MEM_wradd_SEL_ID      (MEM_wradd_SEL),
    .MEM_wren_ID           (MEM_wren),
    .MEM_wr_Data_SEL_ID    (MEM_wr_Data_SEL),
    .SP_DEC_ID             (SP_DEC),
    .intrn_ID              (intrn_ID) ,
    .intrn_PC_ID           (intrn_PC_ID) ,
    .expose_ID             (expose),
    .REG_wr_addr_SEL_ID    (REG_wr_addr_SEL),
    .REG_wr_Data_SEL_ID    (REG_wr_Data_SEL),
    .REG_wren_ID           (REG_wren),
    .ALU_FUN_ID            (ALU_FUN),
    .OUT_en_ID             (OUT_en),
    .Imm_ID                (inst_ea),
    .ALU_OP                (ALU_OP) ,
    .instruction_ID        (Inst_ID),
    .PC_ID                 (PC),
    .IN_ID                 (IN_ID),
    .PC_SEL_EX             (PC_SEL_EX),
    .MEM_Data_ra_SEL_EX    (MEM_Data_ra_SEL_EX),
    .MEM_wradd_SEL_EX      (MEM_wradd_SEL_EX),
    .MEM_wren_EX           (MEM_wren_EX),
    .MEM_wr_Data_SEL_EX    (MEM_wr_Data_SEL_EX),
    .SP_DEC_EX             (SP_DEC_EX),
    .expose_EX             (expose_EX),
    .REG_wr_addr_SEL_EX    (REG_wr_addr_SEL_EX),
    .REG_wr_Data_SEL_EX    (REG_wr_Data_SEL_EX),
    .REG_wren_EX           (REG_wren_EX),
    .ALU_FUN_EX            (ALU_FUN_EX),
    .OUT_en_EX             (OUT_en_EX),
    .Imm_EX                (Imm_EX),
    .instruction_EX        (instruction_EX),
    .PC_EX                 (PC_EX) ,
    .IN_EX                 (IN_EX) ,
    .ALU_OP_EX             (ALU_OP_EX) ,
    .intrn_PC_EX           (intrn_PC_EX) ,
    .intrn_EX              (intrn_EX)  

);
/*********************************************/
/*          REG_File instantiation           */
/*********************************************/
Reg_File u_Reg_File (
    .clk       (clk),
    // clock signal

    .rst       (rst),
    //reset signal

    .wr_en     (REG_wren_WB),
    //write enbale 

    .r_a       (ra[1:0]),
    //first read adddress 

    .r_b       (instruction_EX[1:0]),
    //second read adddress

    .w_addr    (Reg_wr_addr),
    //write address

    .w_data    (Reg_Data),
    //write data 

    .SP_inc    (SP_INC),
    // increment SP

    .SP_dec    (SP_DEC_EX),
    // decrement SP

    .R_ra      (R_ra),
    //first read output 

    //second read output 
    .R_rb      (R_rb)
);

/*********************************************/
/*         ra_MUX instantiation              */
/*********************************************/
MUX_2x1_2bit ra_MUX (
    .in0    (instruction_EX[3:2]),
    //first input 

    .in1    ('b11),
    //second input 

    .sel    (expose_EX),
    //selection line

    // output data
    .out    (ra)
);

/*********************************************/
/*        wr_addr_Mux instantiation          */
/*********************************************/
MUX_2x1_2bit wr_addr_Mux (
    .in0    (instruction_WB[3:2]),
    //first input 

    .in1    (instruction_WB[1:0]),
    //second input 

    .sel    (REG_wr_addr_SEL_WB),
    //selection line

    // output data
    .out    (Reg_wr_addr)
);

/*********************************************/
/*      REG_File_Data_mux instantiation      */
/*********************************************/
MUX_5x1 REG_File_Data_mux (
    .in0    (ALU_OUT_WB),
    .in1    (IN_WB),
    .in2    (MEM_Data_WB),
    .in3    (Imm_WB),
    .in4    (R_rb_WB),
    .sel    (REG_wr_Data_SEL_WB),
    .out    (Reg_Data)
);



/*********************************************/
/*         Branch_Unit instantiation         */
/*********************************************/
Branch_Unit u_Branch_Unit (
    .ID_Ins     (instruction_EX[7 : 2]),
    // instruction finished decode 

    .Flags      (Flags_OUT),
    // ALU flags 

    .PC_Data_en    (PC_Data_en),
    // data enable for PC

    .flush      (flush)
    //flush signal

);

/*********************************************/
/*             ALU instantiation             */
/*********************************************/
ALU u_ALU (
    .Operand_A    (A),
    .Operand_B    (B),
    .Flags_IN     (ALU_Flags_IN[3:0]),
    .ALU_FUN      (ALU_FUN_EX),
    .ALU_OUT      (ALU_OUT),
    .Flags_OUT    (Flags_OUT)
);

/*********************************************/
/*       interupt_Unit instantiation         */
/*********************************************/
Interupt_Unit u_Interupt_Unit (
    .inst_ID        (Inst_ID),
    .clk            (clk),
    .rst            (rst),
    .intrn          (intrn),
    .intrn_state    (intrn_state)
);

/*********************************************/
/*             CCR instantiation             */
/*********************************************/
CCR u_CCR (
    .clk          (clk),
    // clock signal 

    .rst          (rst),
    // reset signal 

    .intr         (intrn_state),
    // when inturpet assetrted

    .Flags_in     (Flags_OUT),
    // input data 

    .Taken_Branch  (PC_Data_en_MEM | PC_Data_en_WB) ,

    // output flags
    .Flags_out    (Flags_OUT_CCR)
);
/*********************************************/
/*           CCR_MUX instantiation           */
/*********************************************/
MUX_2x1 CCR_MUX (
    .in0    (Flags_OUT_CCR[3:0]),
    //first input 

    .in1    (Flags_OUT_CCR[7:4]),
    //second input 

    .sel    (intrn_state),
    //selection line

    // output data
    .out    (ALU_Flags_IN)
);


/*********************************************/
/*         Foraward_Unit instantiation       */
/*********************************************/
Forwarding_Unit u_Forwarding_Unit (
    .EX_instr        (instruction_EX),
    // Instruction in Execute stage
    .EX_MEM_instr    (instruction_MEM),
    // Instruction in Memory stage
    .MEM_WB_instr    (instruction_WB),
    // Instruction in Writeback stage
    .ForwardA        (ForwardA),
    .ForwardP        (ForwardP) ,
    .ForwardPO       (ForwardPO) ,
    // Forwarding control for Operand A
    // Forwarding control for Operand B
    .ForwardB        (ForwardB) 
);
/*********************************************/
/*         Push_forwad_MUX instantiation     */
/*********************************************/
MUX_2x1 Push_MUX (
    .in0    (R_rb_MEM) ,
    .in1    (ALU_OUT_MEM) ,
    .sel    (ForwardP) ,
    .out    (Forward_Rb)
);

/*********************************************/
/*            FA_Mux instantiation           */
/*********************************************/
Forwarding_MUX FA_Mux (
    // Input values from different sources
    .regfile_value      (R_ra),
    .ex_mem_value       (ex_mem_value),
    .mem_wb_value       (MEM_Data_WB),
    // Forwarding control signal (from Forwarding Unit)
    // 00 = No forwarding (use regfile_value)
    // 01 = Forward from MEM/WB stage
    // 10 = Forward from EX/MEM stage
    .forward_signal     (ForwardA),
    // Output: The forwarded value
    .forwarded_value    (A) 
);
/*********************************************/
/*             POP_MUX instantiation         */
/*********************************************/
MUX_2x1 POP_MUX (
    .in0    (ALU_OUT_MEM),
    //first input 

    .in1    (MEM_Data),
    //second input 

    .sel    (ForwardPO),
    //selection line

    // output data
    .out    (ex_mem_value)
);
/*********************************************/
/*             MUX instantiation             */
/*********************************************/
MUX_2x1 MUX (
    .in0    (R_rb),
    //first input 

    .in1    (R_ra),
    //second input 

    .sel    (ALU_OP_EX),
    //selection line

    // output data
    .out    (B_i)
);

/*********************************************/
/*            FB_Mux instantiation           */
/*********************************************/
Forwarding_MUX FB_Mux (
    // Input values from different sources
    .regfile_value      (B_i),
    .ex_mem_value       (ALU_OUT_MEM),
    .mem_wb_value       (MEM_Data_WB),
    .imm_wb_value       (Imm_WB),
    // Forwarding control signal (from Forwarding Unit)
    // 00 = No forwarding (use regfile_value)
    // 01 = Forward from MEM/WB stage
    // 10 = Forward from EX/MEM stage
    .forward_signal     (ForwardB),
    // Output: The forwarded value
    .forwarded_value    (B)
);

/*********************************************/
/*            EX instantiation               */
/*********************************************/
EX u_EX (
    .clk                    (clk),
    .rst                    (rst),
    .PC_SEL_EX              (PC_SEL_EX),
    .MEM_Data_ra_SEL_EX     (MEM_Data_ra_SEL_EX),
    .MEM_wradd_SEL_EX       (MEM_wradd_SEL_EX),
    .MEM_wren_EX            (MEM_wren_EX),
    .MEM_wr_Data_SEL_EX     (MEM_wr_Data_SEL_EX),
    .flush                  (flush_MEM | intrn_MEM) ,
    .REG_wr_addr_SEL_EX     (REG_wr_addr_SEL_EX),
    .REG_wr_Data_SEL_EX     (REG_wr_Data_SEL_EX),
    .REG_wren_EX            (REG_wren_EX),
    .ALU_FUN_EX             (ALU_FUN_EX),
    .OUT_en_EX              (OUT_en_EX),
    .flush_EX               (flush),
    .PC_Data_en             (PC_Data_en),
    .intrn_PC_EX            (intrn_PC_EX) ,
    .intrn_EX               (intrn_EX) ,
    .Imm_EX                 (Imm_EX),
    .instruction_EX         (instruction_EX),
    .PC_EX                  (PC_EX),
    .ALU_OUT_EX             (ALU_OUT),
    .IN_EX                  (IN_EX),
    .R_ra                   (R_ra),
    .R_rb                   (R_rb),
    .PC_SEL_MEM             (PC_SEL_MEM),
    .MEM_wradd_SEL_MEM      (MEM_wradd_SEL_MEM),
    .MEM_wren_MEM           (MEM_wren_MEM),
    .MEM_wr_Data_SEL_MEM    (MEM_wr_Data_SEL_MEM),
    .REG_wr_addr_SEL_MEM    (REG_wr_addr_SEL_MEM),
    .REG_wr_Data_SEL_MEM    (REG_wr_Data_SEL_MEM),
    .REG_wren_MEM           (REG_wren_MEM),
    .ALU_FUN_MEM            (ALU_FUN_MEM),
    .OUT_en_MEM             (OUT_en_MEM),
    .Imm_MEM                (Imm_MEM),
    .instruction_MEM        (instruction_MEM),
    .PC_MEM                 (PC_MEM),
    .ALU_OUT_MEM            (ALU_OUT_MEM),
    .flush_MEM              (flush_MEM),
    .PC_Data_en_MEM         (PC_Data_en_MEM),
    .MEM_Data_ra_SEL_MEM    (MEM_Data_ra_SEL_MEM),
    .IN_MEM                 (IN_MEM),
    .R_ra_MEM               (R_ra_MEM),
    .R_rb_MEM               (R_rb_MEM) ,
    .intrn_PC_MEM           (intrn_PC_MEM) ,
    .intrn_MEM              (intrn_MEM) 
);


/*********************************************/
/*            MEM instantiation              */
/*********************************************/
MEM u_MEM (
    .clk                    (clk),
    .rst                    (rst),
    .PC_SEL_MEM             (PC_SEL_MEM),
    .REG_wr_addr_SEL_MEM    (REG_wr_addr_SEL_MEM),
    .REG_wr_Data_SEL_MEM    (REG_wr_Data_SEL_MEM),
    .REG_wren_MEM           (REG_wren_MEM),
    .OUT_en_MEM             (OUT_en_MEM),
    .instruction_MEM        (instruction_MEM) ,
    .flush_MEM              (flush_MEM),
    .intrn_PC_MEM           (intrn_PC_MEM) ,
    .intrn_MEM              (intrn_MEM) ,
    .PC_Data_en_MEM         (PC_Data_en_MEM),
    .R_ra_MEM               (R_ra_MEM) ,
    .Imm_MEM                (Imm_MEM),
    .PC_MEM                 (PC_MEM),
    .ALU_OUT_MEM            (ALU_OUT_MEM),
    .R_rb_MEM               (R_rb_MEM),
    .IN_MEM                 (IN_MEM),
    .MEM_Data_MEM           (MEM_Data),
    .PC_SEL_WB              (PC_SEL_WB),
    .REG_wr_addr_SEL_WB     (REG_wr_addr_SEL_WB),
    .REG_wr_Data_SEL_WB     (REG_wr_Data_SEL_WB),
    .REG_wren_WB            (REG_wren_WB),
    .flush_WB               (flush_WB),
    .PC_Data_en_WB          (PC_Data_en_WB),
    .Imm_WB                 (Imm_WB),
    .ALU_OUT_WB             (ALU_OUT_WB),
    .R_rb_WB                (R_rb_WB),
    .OUT                    (out),
    .IN_WB                  (IN_WB),
    .MEM_Data_WB            (MEM_Data_WB) ,
    .instruction_WB         (instruction_WB) ,
    .R_ra_WB                 (R_ra_WB) ,
    .intrn_PC_WB             (intrn_PC_WB) ,
    .intrn_WB                (intrn_WB)
);



endmodule
