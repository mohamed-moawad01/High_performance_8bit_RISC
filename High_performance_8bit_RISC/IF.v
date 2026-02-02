module IF (
    input wire clk,                  // System Clock
    input wire rst,                  // System Reset (Active Low)
    input wire stall,                // Freeze pipeline (keep current instruction)
	  input wire flush,                //flush the instruction
    input wire [7:0] IN , 
    input wire [7:0] intrn_PC ,
    input wire intrn ,
    
    // Inputs from Fetch Stage
    input wire [7:0] Inst_IF,        // Instruction fetched from Memory module

    // Outputs to Decode Stage
    output reg [7:0] Inst_ID ,        // Propagated Instruction for Control_Unit & Reg_File
    output reg [7:0] IN_ID ,
    output reg [7:0] intrn_PC_ID ,
    output reg intrn_ID  
);

    always @(posedge clk or negedge rst)
     begin
       if (!rst || flush) 
         begin
           Inst_ID <= 8'b0;
           IN_ID <= 'b0 ;
           intrn_PC_ID <= 'b0 ;
           intrn_ID <= 'b0 ;
         end 
       else if (stall) 
         begin
           Inst_ID <= Inst_ID;
           IN_ID   <= IN_ID ;
         end
       else
         begin
           Inst_ID <= Inst_IF ;
           IN_ID <= IN ;
           intrn_PC_ID <= intrn_PC ;
           intrn_ID <= intrn ;
         end
     end



endmodule