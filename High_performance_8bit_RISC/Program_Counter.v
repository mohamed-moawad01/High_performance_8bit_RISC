module Program_Counter (
    input wire clk , // clock signal

    input wire rst , // reset signal

    input wire intr , // interupt signal

    input wire [7 : 0] Data , //for JMP

    input wire [7 : 0] rst_ea_data , // Memory data for M[0] and M[1]

    input wire L_stall ,

    input wire  Data_en , // Data read enable 

    output reg [7 : 0] PC 
);
/*********************************************/
/*               PC Logic                    */
/*********************************************/
always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                PC <= rst_ea_data ;
            end
        else if(intr)
            begin
                PC <= rst_ea_data ;
            end
        else if(L_stall)
            begin
                PC <= PC ;
            end
        else if(Data_en)
            begin
                PC <= Data ;
            end
        else
            begin
                PC <= PC + 'd1 ;
            end
    end
    
endmodule

