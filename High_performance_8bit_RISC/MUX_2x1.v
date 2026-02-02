module MUX_2x1 (
    input wire [7 : 0] in0 , //first input 

    input wire [7 : 0] in1 , //second input 

    input wire sel , //selection line

    output reg [7 : 0] out // output data
);

/************* Outputs logic *************/
always @(*)
    begin
        if(sel)
            begin
                out = in1 ;
            end
        else
            begin
                out = in0 ; 
            end
    end
    
endmodule