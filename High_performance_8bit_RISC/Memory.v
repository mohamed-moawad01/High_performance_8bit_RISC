module Memory (
    input wire clk ,

    input wire rst , 

    input wire [7 : 0] PC , 

    input wire [7 : 0] wr_data_addr ,

    input wire [7 : 0] wr_data ,

    input wire wr_en ,

    input wire [7 : 0] rd_addr ,

    output wire [7 : 0] inst_ea ,

    output wire [7 : 0] Data 
);

/************* Variables *************/
integer i ; // used as loop iterator

initial
begin
    $readmemh("E:/faculty/3rd year/Advanced_Microprocessor/Project/instructions.txt" ,MEM) ;
end


/************* internal signals *************/
reg [7 : 0] MEM [0 : 255] ; // The memory


/************* MEM logic *************/
always @(posedge clk or negedge rst)
    begin
        if(!rst)
            begin
                for(i = 127 ; i < 256 ; i = i + 1)
                    begin
                      MEM[i] <= 'b0 ;
                    end
            end
        else if(wr_en)
            begin
                MEM[wr_data_addr] <= wr_data ;
            end
    end



/************* Outputs logic *************/
assign inst_ea = MEM[PC] ;

assign Data = MEM[rd_addr] ;

endmodule