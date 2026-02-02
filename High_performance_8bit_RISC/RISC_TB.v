`timescale 1us/1ps
module RISC_TB();

localparam T = 10 ;

reg [7 : 0] IN ;

reg rst ;

reg clk ;

reg intrn ;

wire [7 : 0] out ;

initial
    begin
        
        IN = 'h20 ;
        intrn = 'b0 ;
        clk = 'b0 ;
        rst = 'b1 ;
        #1 ;
        rst = 'b0 ;
        #T ;
        rst = 'b1 ;

        #(100*T) ;
        $finish ;
    end

always #T clk = ~clk ;

RISC u_CPU (
    .IN       (IN),
    // input port 

    .rst      (rst),
    // Reset signal 

    .clk      (clk),
    // clock signal

    .intrn    (intrn),
    // interupt signal

    // interupt signal

    .out      (out)
);
    
endmodule