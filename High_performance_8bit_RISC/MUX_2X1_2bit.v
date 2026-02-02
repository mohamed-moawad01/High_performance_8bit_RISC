module MUX_2x1_2bit (
    input wire [1 : 0] in0 , //first input 

    input wire [1 : 0] in1 , //second input 

    input wire sel , //selection line

    output reg [1 : 0] out // output data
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