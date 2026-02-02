module Interupt_Unit(
    input wire [7:0] inst_ID , // fetched instruction

    input wire clk , 

    input wire rst ,

    input wire intrn ,

    output reg intrn_state  
); 

reg intrn_prev_state ;

always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                intrn_prev_state <= 'b0 ;
            end
        else if(intrn)
            begin
                intrn_prev_state <= 'b1;
            end
        else if(inst_ID [7 : 2] == 'h2F) // RTI in hexadecimal
            begin
                intrn_prev_state <= 'b0 ;
            end

    end

always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                intrn_state <= 'b0 ;
            end
        else
            begin
                intrn_state <= intrn_prev_state ;
            end
    end


    
endmodule