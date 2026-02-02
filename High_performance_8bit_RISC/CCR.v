module CCR (
    input wire clk , // clock signal 

    input wire rst , // reset signal 

    input wire intr , // when inturpet assetrted

    input wire Taken_Branch , 

    input wire [3 : 0] Flags_in , // input data 

    output reg [7 : 0] Flags_out // output flags
);

/*********************************************/
/*           output signals                  */
/*********************************************/
always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                Flags_out <= 'b0 ;
            end
        else if (Taken_Branch) 
            begin
                Flags_out <= Flags_out ;
            end
        else if(intr)
            begin
                Flags_out[7 : 4] <= Flags_in ;
            end
        else
            begin
                Flags_out[3 : 0] <= Flags_in ;
            end 
    end


endmodule