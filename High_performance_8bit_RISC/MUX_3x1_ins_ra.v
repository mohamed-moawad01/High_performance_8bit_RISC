module MUX_3x1_ins_ra (
    input wire [7 : 0] in0 , //first input 

    input wire [7 : 0] in1 , //second input

    input wire [7 : 0] in2 , //second input

    input wire [1 : 0] sel , //selection line

    output reg [7 : 0] out // output data
);

/************* Outputs logic *************/
always @(*)
    begin
        case(sel) // {rst , intr}
        'b00 : out = in2 ;

        'b01 : out = in2 ;

        'b10 : out = in0 ;
        
        'b11 : out = in1 ;

        default : out = in0 ;

        endcase
    end

/*



*/

endmodule