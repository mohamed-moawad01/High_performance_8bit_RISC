module EX (
    input wire clk,
    input wire rst,
    input wire flush ,
	

    // ==========================================================
    // CONTROL SIGNALS 
    // ==========================================================
    
	input wire PC_SEL_EX,
    input wire  MEM_Data_ra_SEL_EX,
	input wire MEM_wradd_SEL_EX,
	input wire MEM_wren_EX,
	input wire MEM_wr_Data_SEL_EX,
	input wire REG_wr_addr_SEL_EX,
	input wire [2:0] REG_wr_Data_SEL_EX,
	input wire REG_wren_EX,
	input wire [5:0] ALU_FUN_EX,
	input wire OUT_en_EX,
    input wire flush_EX , 
    input wire PC_Data_en ,
    


   
    // ==========================================================
    // DATA SIGNALS 
    // ==========================================================
 
    input wire [7:0] Imm_EX,              
    input wire [7:0] instruction_EX ,               
    input wire [7:0] PC_EX ,
	input wire [7:0] ALU_OUT_EX,
    input wire [7:0] intrn_PC_EX ,
    input wire     intrn_EX , 
    input wire [7:0] IN_EX ,
    input wire [7:0] R_ra , 
    input wire [7:0] R_rb ,     

    // ==========================================================
    // OUTPUTS (To Execute Stage)
    // ==========================================================
    
    output reg PC_SEL_MEM,
    output reg MEM_wradd_SEL_MEM,
    output reg MEM_wren_MEM,
    output reg MEM_wr_Data_SEL_MEM,
    output reg REG_wr_addr_SEL_MEM,
    output reg [2:0] REG_wr_Data_SEL_MEM,
    output reg REG_wren_MEM,
    output reg [5:0] ALU_FUN_MEM,
    output reg OUT_en_MEM,
	output reg [7:0] Imm_MEM,              
    output reg [7:0] instruction_MEM,               
    output reg [7:0] PC_MEM,
	output reg [7:0] ALU_OUT_MEM ,
    output reg flush_MEM , 
    output reg PC_Data_en_MEM ,
    output reg MEM_Data_ra_SEL_MEM,
    output reg [7:0] IN_MEM ,
    output reg [7:0] R_ra_MEM , 
    output reg [7:0] R_rb_MEM  ,
    output reg [7:0] intrn_PC_MEM ,
    output reg       intrn_MEM  
);

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            ALU_FUN_MEM          <= 'b0 ;
            PC_SEL_MEM           <= 'b0 ; 
            MEM_wradd_SEL_MEM    <= 'b0 ;
            MEM_wren_MEM         <= 'b0 ;
            MEM_wr_Data_SEL_MEM  <= 'b0 ;
			REG_wr_addr_SEL_MEM  <= 'b0 ;
			REG_wr_Data_SEL_MEM  <= 'b0 ;
			REG_wren_MEM         <= 'b0 ;
			OUT_en_MEM           <= 'b0 ;
			Imm_MEM              <= 'b0 ;
			instruction_MEM      <= 'b0 ;
			PC_MEM               <= 'b0 ;
			ALU_OUT_MEM          <= 'b0 ;
            flush_MEM            <= 'b0 ; 
            PC_Data_en_MEM       <= 'b0 ;
            MEM_Data_ra_SEL_MEM  <= 'b0 ;
            IN_MEM                <= 'b0 ;
            R_ra_MEM              <= 'b0 ;
            R_rb_MEM              <= 'b0 ; 
            intrn_PC_MEM          <= 'b0 ;
            intrn_MEM             <= 'b0 ;
        end
        else if(flush)
            begin
                ALU_FUN_MEM          <= 'b0 ;
                PC_SEL_MEM           <= 'b0 ; 
                MEM_wradd_SEL_MEM    <= 'b0 ;
                MEM_wren_MEM         <= 'b0 ;
                MEM_wr_Data_SEL_MEM  <= 'b0 ;
			    REG_wr_addr_SEL_MEM  <= 'b0 ;
			    REG_wr_Data_SEL_MEM  <= 'b0 ;
			    REG_wren_MEM         <= 'b0 ;
			    OUT_en_MEM           <= 'b0 ;
			    Imm_MEM              <= 'b0 ;
			    instruction_MEM      <= 'b0 ;
			    PC_MEM               <= 'b0 ;
			    ALU_OUT_MEM          <= 'b0 ;
                flush_MEM            <= 'b0 ; 
                PC_Data_en_MEM       <= 'b0 ;
                MEM_Data_ra_SEL_MEM  <= 'b0 ;
                IN_MEM                <= 'b0 ;
                R_ra_MEM              <= 'b0 ;
                R_rb_MEM              <= 'b0 ; 
                intrn_PC_MEM          <= 'b0 ;
                intrn_MEM             <= 'b0 ;
            end
	    else 
		  begin
		    ALU_FUN_MEM          <= ALU_FUN_EX;
            PC_SEL_MEM           <= PC_SEL_EX; 
            MEM_wradd_SEL_MEM    <= MEM_wradd_SEL_EX;
            MEM_wren_MEM         <= MEM_wren_EX;
            MEM_wr_Data_SEL_MEM  <= MEM_wr_Data_SEL_EX ;
			REG_wr_addr_SEL_MEM  <= REG_wr_addr_SEL_EX ;
			REG_wr_Data_SEL_MEM  <= REG_wr_Data_SEL_EX ;
			REG_wren_MEM         <= REG_wren_EX ;
			OUT_en_MEM           <= OUT_en_EX ;
			Imm_MEM              <= Imm_EX ;
			instruction_MEM      <= instruction_EX ;
			PC_MEM               <= PC_EX ;
			ALU_OUT_MEM          <= ALU_OUT_EX ;
            flush_MEM            <= flush_EX ;
            PC_Data_en_MEM       <= PC_Data_en ;
            MEM_Data_ra_SEL_MEM  <= MEM_Data_ra_SEL_EX ;
            IN_MEM               <= IN_EX ;
            R_ra_MEM             <= R_ra ;
            R_rb_MEM             <= R_rb ;
            intrn_PC_MEM         <= intrn_PC_EX ;

          end
    end

endmodule