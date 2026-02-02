module Branch_Unit (
    input wire [5 : 0] ID_Ins , // instruction finished decode 

    input wire [3 : 0] Flags , // ALU flags 

    output reg PC_Data_en ,  // data enable for PC

    output reg flush   //flush signal

);


/************* Output logic *************/
always @(*)
    begin
        PC_Data_en = 'b0 ;
        flush = 'b0 ;
        casex(ID_Ins)
        'b100100 : begin
                    if(Flags[0])
                        begin
                            PC_Data_en = 'b1 ;
                            flush = 'b1 ;
                        end
                    else 
                        begin
                            PC_Data_en = 'b0 ;
                            flush = 'b0 ;
                        end
                    end

        'b100101 : begin
                    if(Flags[1])
                        begin
                            PC_Data_en = 'b1 ;
                            flush = 'b1 ;
                        end
                    else 
                        begin
                            PC_Data_en = 'b0 ;
                            flush = 'b0 ;
                        end
                    end
        'b100110 : begin
                    if(Flags[2])
                        begin
                            PC_Data_en = 'b1 ;
                            flush = 'b1 ;
                        end
                    else 
                        begin
                            PC_Data_en = 'b0 ;
                            flush = 'b0 ;
                        end
                    end
        'b100111 : begin
                    if(Flags[3])
                        begin
                            PC_Data_en = 'b1 ;
                            flush = 'b1 ;
                        end
                    else 
                        begin
                            PC_Data_en = 'b0 ;
                            flush = 'b0 ;
                        end
                    end
        'b1010xx :  begin
                    if(~Flags[0])
                        begin
                            PC_Data_en = 'b1 ;
                            flush = 'b1 ;
                        end
                    else 
                        begin
                            PC_Data_en = 'b0 ;
                            flush = 'b0 ;
                        end
                    end
        'b101100 :  begin
                        PC_Data_en = 'b1 ;
                        flush = 'b1 ;
                    end
        'b101101 :  begin
                        PC_Data_en = 'b1 ;
                        flush = 'b1 ;
                    end
        'b101110 :  begin
                        PC_Data_en = 'b1 ;
                        flush = 'b1 ;
                    end
        'b101111 :  begin
                        PC_Data_en = 'b1 ;
                        flush = 'b1 ;
                    end
        endcase

    end



    
endmodule