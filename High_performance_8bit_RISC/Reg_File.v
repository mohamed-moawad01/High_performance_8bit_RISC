module Reg_File (
    input wire clk , // clock signal

    input wire rst , //reset signal

    input wire wr_en , //write enbale 

    input wire [1 : 0] r_a , //first read adddress 

    input wire [1 : 0] r_b , //second read adddress

    input wire [1 : 0] w_addr , //write address

    input wire [7 : 0] w_data , //write data 

    input wire SP_inc ,          // increment SP

    input wire SP_dec ,          // decrement SP

    output wire [7 : 0] R_ra , //first read output 

    output wire [7 : 0] R_rb  //second read output 
);

/************* Variables *************/
integer i ; // used as loop iterator


/************* internal signals *************/
reg [7 : 0] R [0 : 3] ; // The Register file 


/************* R logic *************/
always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
               for ( i  = 0 ; i < 3 ; i = i + 1 ) 
               begin
                R[i] <= 'b0 ; 
               end 
            end
        else if(wr_en)
            begin
                if (w_addr != 3) //protection
                    R[w_addr] <= w_data ;
     end           
    end

always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                R[3] <= 'hFF ;
            end
        else if(SP_inc & ~SP_dec)
            begin
                R[3] <= R[3] + 'd1 ;
            end
        else if(~SP_inc & SP_dec)
            begin
                R[3] <= R[3] - 'd1 ;
            end
    end


/************* Outputs logic *************/
assign R_ra = R[r_a] ;
assign R_rb = R[r_b] ;
    
endmodule