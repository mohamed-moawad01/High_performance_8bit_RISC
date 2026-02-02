module ID (
    input wire clk,
    input wire rst,
	input wire flush,
	input wire stall,
    input wire L_stall , 

    // ==========================================================
    // CONTROL SIGNALS (From Control_Unit)
    // ==========================================================
    
	input wire PC_SEL_ID,
	input wire  MEM_Data_ra_SEL_ID,
	input wire  MEM_wradd_SEL_ID,
	input wire MEM_wren_ID,
	input wire MEM_wr_Data_SEL_ID,
	input wire SP_DEC_ID,
	input wire expose_ID,
	input wire REG_wr_addr_SEL_ID,
	input wire [2:0] REG_wr_Data_SEL_ID,
	input wire REG_wren_ID,
	input wire [5:0] ALU_FUN_ID,
	input wire OUT_en_ID,
    input wire [7:0] IN_ID ,
    input wire ALU_OP ,
    input wire [7:0] intrn_PC_ID ,
    input wire  intrn_ID ,  

    // ==========================================================
    // DATA SIGNALS (From Reg_File & Instruction)
    // ==========================================================
 
    input wire [7:0] Imm_ID,              
    input wire [7:0] instruction_ID ,               
    input wire [7:0] PC_ID ,

    // ==========================================================
    // OUTPUTS (To Execute Stage)
    // ==========================================================
    
    output reg PC_SEL_EX,
    output reg  MEM_Data_ra_SEL_EX,
    output reg  MEM_wradd_SEL_EX,
    output reg MEM_wren_EX,
    output reg MEM_wr_Data_SEL_EX,
    output reg SP_DEC_EX,
    output reg expose_EX,
    output reg REG_wr_addr_SEL_EX,
    output reg [2:0] REG_wr_Data_SEL_EX,
    output reg REG_wren_EX,
    output reg [5:0] ALU_FUN_EX,
    output reg OUT_en_EX,
	output reg [7:0] Imm_EX,              
    output reg [7:0] instruction_EX,               
    output reg [7:0] PC_EX ,
    output reg [7:0] IN_EX ,
    output reg ALU_OP_EX ,
    output reg [7:0] intrn_PC_EX ,
    output reg       intrn_EX  

);

    always @(posedge clk or negedge rst) begin
        if (!rst || flush) begin
            ALU_FUN_EX          <= 'b0 ;
            PC_SEL_EX           <= 'b0 ; 
            MEM_Data_ra_SEL_EX  <= 'b0 ;
            MEM_wradd_SEL_EX    <= 'b0 ;
            MEM_wren_EX         <= 'b0 ;
            MEM_wr_Data_SEL_EX  <= 'b0 ;
            SP_DEC_EX           <= 'b0 ;
			expose_EX           <= 'b0 ;
			REG_wr_addr_SEL_EX  <= 'b0 ;
			REG_wr_Data_SEL_EX  <= 'b0 ;
			REG_wren_EX         <= 'b0 ;
			OUT_en_EX           <= 'b0 ;
			Imm_EX              <= 'b0 ;
			instruction_EX      <= 'b0 ;
			PC_EX               <= 'b0 ;
            IN_EX               <= 'b0 ;
            ALU_OP_EX           <= 'b0 ;
            intrn_EX            <= 'b0 ;
            intrn_PC_EX         <= 'b0 ;
        end
        else if (stall) 
		  begin 
            ALU_FUN_EX          <= 'b0 ;
            PC_SEL_EX           <= 'b0 ;
            MEM_Data_ra_SEL_EX  <= MEM_Data_ra_SEL_ID ;
            MEM_wradd_SEL_EX    <= MEM_wradd_SEL_ID ;
            MEM_wren_EX         <= MEM_wren_ID ;
            MEM_wr_Data_SEL_EX  <= MEM_wr_Data_SEL_ID ; 
            SP_DEC_EX           <= 'b0 ;
			expose_EX           <= 'b0 ;
			REG_wr_addr_SEL_EX  <= REG_wr_addr_SEL_ID ; 
			REG_wr_Data_SEL_EX  <= REG_wr_Data_SEL_ID ; 
			REG_wren_EX         <= REG_wren_ID ;
			OUT_en_EX           <= 'b0 ;
			Imm_EX              <= Imm_ID ;
			instruction_EX      <= instruction_ID ;
			PC_EX               <= 'b0 ;
            IN_EX               <= 'b0 ;
            ALU_OP_EX           <= 'b0 ;
            intrn_EX            <= 'b0 ;
            intrn_PC_EX         <= 'b0 ;
          end
        else if(L_stall)
            begin
                ALU_FUN_EX          <= 'b0 ;
                PC_SEL_EX           <= 'b0 ;
                MEM_Data_ra_SEL_EX  <= MEM_Data_ra_SEL_ID ;
                MEM_wradd_SEL_EX    <= MEM_wradd_SEL_ID ;
                MEM_wren_EX         <= MEM_wren_ID ;
                MEM_wr_Data_SEL_EX  <= MEM_wr_Data_SEL_ID ; 
                SP_DEC_EX           <= 'b0 ;
			    expose_EX           <= 'b0 ;
			    REG_wr_addr_SEL_EX  <= REG_wr_addr_SEL_ID ; 
			    REG_wr_Data_SEL_EX  <= REG_wr_Data_SEL_ID ; 
			    REG_wren_EX         <= REG_wren_ID ;
			    OUT_en_EX           <= 'b0 ;
			    Imm_EX              <= 'b0 ;
			    instruction_EX      <= 'b0 ;
			    PC_EX               <= 'b0 ;
                IN_EX               <= 'b0 ;
                ALU_OP_EX           <= 'b0 ;
                intrn_EX            <= 'b0 ;
                intrn_PC_EX         <= 'b0 ;
            end
	    else 
		  begin
		    ALU_FUN_EX          <= ALU_FUN_ID;
            PC_SEL_EX           <= PC_SEL_ID; 
            MEM_Data_ra_SEL_EX  <= MEM_Data_ra_SEL_ID;
            MEM_wradd_SEL_EX    <= MEM_wradd_SEL_ID;
            MEM_wren_EX         <= MEM_wren_ID;
            MEM_wr_Data_SEL_EX  <= MEM_wr_Data_SEL_ID ;
            SP_DEC_EX           <= SP_DEC_ID ;
			expose_EX           <= expose_ID ;
			REG_wr_addr_SEL_EX  <= REG_wr_addr_SEL_ID ;
			REG_wr_Data_SEL_EX  <= REG_wr_Data_SEL_ID ;
			REG_wren_EX         <= REG_wren_ID ;
			OUT_en_EX           <= OUT_en_ID ;
			Imm_EX              <= Imm_ID ;
			instruction_EX      <= instruction_ID ;
			PC_EX               <= PC_ID ;
            IN_EX               <= IN_ID ;
            ALU_OP_EX           <= ALU_OP ;
            intrn_EX            <= intrn_ID ;
            intrn_PC_EX         <= intrn_PC_ID ;
          end
    end

endmodule
