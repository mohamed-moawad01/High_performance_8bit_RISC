module MUX_5x1 (
    input wire [7 : 0] in0 , 

    input wire [7 : 0] in1 ,

    input wire [7 : 0] in2 ,

    input wire [7 : 0] in3 ,

    input wire [7 : 0] in4 ,

    input wire [2 : 0] sel ,

    output reg [7 : 0] out  
);

always @(*)
    begin
        case (sel)
            'd0 : out = in0 ;

            'd1 : out = in1 ;

            'd2 : out = in2 ; 

            'd3 : out = in3 ;

            'd4 : out = in4 ;

            default : out = in0 ; 
        endcase
    end
    
endmodule