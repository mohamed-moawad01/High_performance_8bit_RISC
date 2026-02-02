module MEM (
    input wire clk,
    input wire rst,
	

    // ==========================================================
    // CONTROL SIGNALS 
    // ==========================================================
    
	input wire PC_SEL_MEM,
	input wire REG_wr_addr_SEL_MEM,
	input wire [2:0] REG_wr_Data_SEL_MEM,
	input wire REG_wren_MEM,
	input wire OUT_en_MEM,
	input wire flush_MEM, 
  input wire PC_Data_en_MEM,

   
    // ==========================================================
    // DATA SIGNALS 
    // ==========================================================
 
    input wire [7:0] Imm_MEM,              
    input wire [7:0] instruction_MEM ,               
    input wire [7:0] PC_MEM ,
	  input wire [7:0] ALU_OUT_MEM,
	  input wire [7:0] R_rb_MEM,
    input wire [7:0] IN_MEM ,
    input wire [7:0] MEM_Data_MEM ,
    input wire [7:0] R_ra_MEM ,
    input wire [7:0] intrn_PC_MEM ,
    input wire       intrn_MEM ,

    // ==========================================================
    // OUTPUT
    // ==========================================================
    
    output reg PC_SEL_WB,
    output reg REG_wr_addr_SEL_WB,
    output reg [2:0] REG_wr_Data_SEL_WB,
    output reg REG_wren_WB,
    output reg flush_WB, 
    output reg PC_Data_en_WB,
	  output reg [7:0] Imm_WB,                             
	  output reg [7:0] ALU_OUT_WB,
	  output reg [7:0] R_rb_WB,
	  output reg [7:0] OUT ,
    output reg [7:0] IN_WB ,
    output reg [7:0] MEM_Data_WB , 
    output reg [7:0] instruction_WB  ,
    output reg [7:0] R_ra_WB   ,
    output reg [7:0] intrn_PC_WB ,
    output reg       intrn_WB 
    


);

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
                    PC_SEL_WB           <= 'b0;
                    REG_wr_addr_SEL_WB  <= 'b0;
                    REG_wr_Data_SEL_WB  <= 'b0;
                    REG_wren_WB         <= 'b0;
                    flush_WB            <= 'b0;
                    PC_Data_en_WB       <= 'b0;
                    Imm_WB              <= 'b0;
                    instruction_WB      <= 'b0;
                    ALU_OUT_WB          <= 'b0;
                    R_rb_WB             <= 'b0;
                    IN_WB               <= 'b0;
                    MEM_Data_WB         <= 'b0;
                    R_ra_WB             <= 'b0 ;
                    intrn_PC_WB         <= 'b0 ;
                    intrn_WB            <= 'b0 ;
                  end
	    else 
		          begin
		                PC_SEL_WB           <= PC_SEL_MEM;
                    REG_wr_addr_SEL_WB  <= REG_wr_addr_SEL_MEM;
                    REG_wr_Data_SEL_WB  <= REG_wr_Data_SEL_MEM;
                    REG_wren_WB         <= REG_wren_MEM;
                    flush_WB            <= flush_MEM;
                    PC_Data_en_WB       <= PC_Data_en_MEM;
                    Imm_WB              <= Imm_MEM;
                    instruction_WB      <= instruction_MEM;
                    ALU_OUT_WB          <= ALU_OUT_MEM;
                    R_rb_WB             <= R_rb_MEM;
                    IN_WB               <= IN_MEM;
                    MEM_Data_WB         <= MEM_Data_MEM;
                    R_ra_WB             <= R_ra_MEM ;
                    intrn_PC_WB         <= intrn_PC_MEM ;
                    intrn_WB            <= intrn_MEM ;
                  end
    end
	
    always @(posedge clk or negedge rst) begin
        if (!rst) 
		begin
		  OUT <= 'b0 ;
		end
		else if (OUT_en_MEM)
		begin
		  OUT <= R_rb_MEM ;
		end
	end

endmodule