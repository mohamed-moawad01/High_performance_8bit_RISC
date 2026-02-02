module Control_Unit
(
  input       wire       [ 5 : 0 ]       INST_Format     ,
  input       wire                       stall           ,
  input       wire                       L_stall         ,
  input       wire                       intrn           ,
  output      reg                        PC_SEL          ,       
  output      reg                        MEM_Data_ra_SEL ,
  output      reg                        MEM_wradd_SEL   ,
  output      reg                        MEM_wren        ,
  output      reg                        MEM_wr_Data_SEL ,
  output      reg                        SP_DEC          ,
  output      reg                        SP_INC          ,
  output      reg                        expose          ,
  output      reg                        REG_wr_addr_SEL ,
  output      reg        [ 2 : 0 ]       REG_wr_Data_SEL ,
  output      reg                        REG_wren        ,
  output      reg        [ 5 : 0 ]       ALU_FUN         , 
  output      reg                        OUT_en          ,
  output      reg                        ALU_OP            
);

                                
localparam      [ 3 : 0 ]        NOP  = 'b0000 ,
                                 MOV  = 'b0001 ,
                                 ADD  = 'b0010 ,
                                 SUB  = 'b0011 ,
                                 AND  = 'b0100 ,
                                 OR   = 'b0101 ,
                                 OP6  = 'b0110 ,
                                 OP7  = 'b0111 ,
                                 OP8  = 'b1000 ,
                                 OP9  = 'b1001 ,
                                 LOOP = 'b1010 ,
                                 OP11 = 'b1011 ,
                                 OP12 = 'b1100 ,
                                 LDI  = 'b1101 ,
                                 STI  = 'b1110 ;
                            
localparam      [ 5 : 0 ]        RLC  = 'b011000 ,
                                 RRC  = 'b011001 ,
                                 SETC = 'b011010 ,
                                 CLRC = 'b011011 ,
                                 PUSH = 'b011100 ,
                                 POP  = 'b011101 ,
                                 OUT  = 'b011110 ,
                                 IN   = 'b011111 ,
                                 NOT  = 'b100000 ,
                                 NEG  = 'b100001 ,
                                 INC  = 'b100010 ,
                                 DEC  = 'b100011 ,
                                 JZ   = 'b100100 ,
                                 JN   = 'b100101 ,
                                 JC   = 'b100110 ,
                                 JV   = 'b100111 ,
                                 JMP  = 'b101100 ,
                                 CALL = 'b101101 ,
                                 RET  = 'b101110 ,
                                 RTI  = 'b101111 ,
                                 LDM  = 'b110000 ,
                                 LDD  = 'b110001 ,
                                 STD  = 'b110010 ;
                                 
                                 
                                 
                                                               
always @ ( * )
 begin
   
  MEM_Data_ra_SEL = 'd0 ;
  MEM_wradd_SEL  = 'd0 ;
  MEM_wren = 'd0 ;
  MEM_wr_Data_SEL = 'd0 ;
  SP_DEC = 'd0 ;
  SP_INC = 'd0 ;
  expose = 'd0 ;
  REG_wr_addr_SEL = 'd0 ;
  REG_wr_Data_SEL = 'd0 ;
  REG_wren = 'd0 ;
  ALU_FUN = 'd0  ;
  OUT_en = 'd0 ; 
  PC_SEL = 'd0 ;    
  ALU_OP = 'b0 ;
  if(intrn)
    begin
      SP_DEC = 'b1 ;
      MEM_wren = 'b1 ;
      expose = 'b1;
      MEM_wradd_SEL  = 'd1 ;
    end

    else if(stall | L_stall)
      begin
      case ( INST_Format )
          LDM :   begin
                    REG_wr_addr_SEL = 'd1 ;
                    REG_wr_Data_SEL = 'd3 ;
                    REG_wren = 'd1 ; 
                  end
          LDD :   begin
                    MEM_Data_ra_SEL = 'd0 ;
                    REG_wr_addr_SEL = 'd1 ;
                    REG_wr_Data_SEL = 'd2 ;
                    REG_wren = 'd1 ; 
                  end
          STD :   begin
                    MEM_wradd_SEL  = 'd0 ;
                    MEM_wren = 'd1 ;
                    MEM_wr_Data_SEL = 'd0 ;
                  end
          default : begin
                      MEM_Data_ra_SEL = 'd0 ;
                      MEM_wradd_SEL  = 'd0 ;
                      MEM_wren = 'd0 ;
                      MEM_wr_Data_SEL = 'd0 ;
                      SP_DEC = 'd0 ;
                      SP_INC = 'd0 ;
                      expose = 'd0 ;
                      REG_wr_addr_SEL = 'd0 ;
                      REG_wr_Data_SEL = 'd0 ;
                      REG_wren = 'd0 ;
                      ALU_FUN = 'd0  ;
                      OUT_en = 'd0 ; 
                      PC_SEL = 'd0 ;    
                      ALU_OP = 'b0 ;
                    end
      endcase
      end     
    else
      begin
        case ( INST_Format[ 5 : 2 ] )
        NOP : begin
                MEM_Data_ra_SEL = 'd0 ;
                MEM_wradd_SEL  = 'd0 ;
                MEM_wren = 'd0 ;
                MEM_wr_Data_SEL = 'd0 ;
                SP_DEC = 'd0 ;
                SP_INC = 'd0 ;
                expose = 'd0 ;
                REG_wr_addr_SEL = 'd0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'd0 ;
                ALU_FUN = {NOP , 2'b00} ;
              end
        MOV : begin
                REG_wr_addr_SEL = 'b0 ;
                REG_wr_Data_SEL = 'd4 ;
                REG_wren = 'd1 ;
                ALU_FUN = {NOP , 2'b00} ;
              end
        ADD : begin
                REG_wr_addr_SEL = 'b0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'd1 ;
                ALU_OP = 'b0 ;
                ALU_FUN = {ADD, 2'b00}  ;
              end
        SUB : begin
                REG_wr_addr_SEL = 'b0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'd1 ;
                ALU_OP = 'b0 ;
                ALU_FUN = {SUB , 2'b00} ;
              end
        AND : begin
                REG_wr_addr_SEL = 'b0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'd1 ;
                ALU_OP = 'b0 ;
                ALU_FUN = {AND , 2'b00} ;
              end
        OR  : begin
                REG_wr_addr_SEL = 'b0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'd1 ;
                ALU_OP = 'b0 ;
                ALU_FUN = {OR , 2'b00 } ;
              end
        OP6 : begin
                case ( INST_Format )
                  RLC : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = RLC           ; 
                          ALU_OP = 'b0 ;
                        end
                  RRC : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = RRC           ;
                          ALU_OP = 'b0 ; 
                        end
                  SETC : begin
                          ALU_FUN = SETC          ; 
                         end
                  CLRC : begin
                          ALU_FUN = CLRC          ;
                         end
                  default : begin
                              REG_wr_addr_SEL = 'b1 ;
                              REG_wr_Data_SEL = 'd0 ;
                              REG_wren = 'd0        ;
                              ALU_FUN = NOP         ;
                            end
                endcase
              end
        OP7 : begin
                case ( INST_Format )
                  PUSH : begin
                          expose = 'b1 ;
                          SP_DEC = 'b1 ;
                          MEM_wradd_SEL  = 'd1 ;
                          MEM_wren = 'd1 ;
                          MEM_wr_Data_SEL = 'd0 ;
                        end
                  POP : begin
                          expose = 'b1 ;
                          MEM_Data_ra_SEL = 'd1 ;
                          SP_INC = 'd1 ;
                          REG_wr_Data_SEL = 'd2 ;
                          REG_wr_addr_SEL = 'd1 ;
                          REG_wren = 'd1 ;
                        end
                  OUT : begin
                          OUT_en = 'b1 ;
                        end
                  IN : begin
                          REG_wr_addr_SEL = 'd1 ;
                          REG_wr_Data_SEL = 'd1 ;
                          REG_wren = 'd1 ;
                       end
                   default : begin
                              MEM_Data_ra_SEL = 'd0 ;
                              MEM_wradd_SEL  = 'd0 ;
                              MEM_wren = 'd0 ;
                              MEM_wr_Data_SEL = 'd0 ;
                              SP_DEC = 'd0 ;
                              SP_INC = 'd0 ;
                              expose = 'd0 ;
                              REG_wr_addr_SEL = 'd0 ;
                              REG_wr_Data_SEL = 'd0 ;
                              REG_wren = 'd0 ;
                              ALU_FUN = 'd0  ;
                              OUT_en = 'd0 ;
                            end
                endcase
              end
       OP8 : begin
                case ( INST_Format )
                  NOT : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = NOT  ;
                          ALU_OP = 'b0 ;
                        end
                  NEG : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = NEG           ;
                          ALU_OP = 'b0 ;
                        end
                  INC : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = INC           ;
                          ALU_OP = 'b0 ;
                        end
                  DEC : begin
                          REG_wr_addr_SEL = 'b1 ;
                          REG_wr_Data_SEL = 'd0 ;
                          REG_wren = 'd1 ;
                          ALU_FUN = DEC           ;
                          ALU_OP = 'b0 ;
                       end
                   default : begin
                                REG_wr_addr_SEL = 'b1 ;
                                REG_wr_Data_SEL = 'd0 ;
                                REG_wren = 'd0 ;
                                ALU_FUN = NOP ;
                                ALU_OP = 'b0 ;
                            end
                endcase
              end
       OP9 : begin
                case ( INST_Format )
                  JZ : begin
                        PC_SEL = 'b0     ;  
                       end
                       
                  JN : begin
                        PC_SEL = 'b0     ;  
                       end
                  JC : begin
                        PC_SEL = 'b0     ;  
                       end
                  JV : begin
                        PC_SEL = 'b0     ;  
                       end
                   default : begin
                              PC_SEL = 'b0     ;  
                             end
                endcase
              end
       LOOP : begin
                REG_wr_addr_SEL = 'd0 ;
                REG_wr_Data_SEL = 'd0 ;
                REG_wren = 'b1 ;
                ALU_FUN = DEC ;
                PC_SEL = 'b0     ; 
                ALU_OP = 'b1 ; 
              end
       OP11 : begin
                case ( INST_Format )
                  JMP : begin
                          PC_SEL = 'd0 ;  
                        end
                  CALL : begin
                          MEM_wradd_SEL  = 'd1 ;
                          MEM_wren = 'd1 ;
                          MEM_wr_Data_SEL = 'd1 ;
                          SP_DEC = 'd1 ;
                          PC_SEL = 'd0 ;  
                          expose = 'd1 ;
                         end
                  RET : begin
                          MEM_Data_ra_SEL = 'd1 ;
                          SP_INC = 'd1 ;
                          expose = 'd1 ; 
                          PC_SEL = 'd1 ;  
                        end
                  RTI : begin
                          MEM_Data_ra_SEL = 'd1 ;
                          SP_INC = 'd1 ;
                          expose = 'd1 ; 
                          PC_SEL = 'd1 ;  
                        end
                  default : begin
                              MEM_Data_ra_SEL = 'd0 ;
                              SP_INC = 'd0 ;
                              expose = 'd0 ; 
                              PC_SEL = 'd0 ;  
                            end
                endcase
              end
        OP12 : begin
                case ( INST_Format )
                  LDM : begin
                            REG_wr_addr_SEL = 'd1 ;
                            REG_wr_Data_SEL = 'd3 ;
                            REG_wren = 'd0 ; 
                        end
                  LDD : begin
                            MEM_Data_ra_SEL = 'd0 ;
                            REG_wr_addr_SEL = 'd1 ;
                            REG_wr_Data_SEL = 'd2 ;
                            REG_wren = 'd0 ; 
                         end
                  STD : begin
                            MEM_wradd_SEL  = 'd0 ;
                            MEM_wren = 'd0 ;
                            MEM_wr_Data_SEL = 'd0 ;
                        end
                  default : begin
                              MEM_Data_ra_SEL = 'd0 ;
                              MEM_wradd_SEL  = 'd0 ;
                              MEM_wren = 'd0 ;
                              MEM_wr_Data_SEL = 'd0 ;
                              REG_wr_addr_SEL = 'd0 ;
                              REG_wr_Data_SEL = 'd0 ;
                              REG_wren = 'd0 ;
                            end
                endcase
              end
       LDI : begin
              MEM_Data_ra_SEL = 'd1 ;
              REG_wr_addr_SEL = 'd1 ;
              REG_wr_Data_SEL = 'd2 ;
              REG_wren = 'd1 ; 
             end 
       STI : begin
              MEM_wradd_SEL  = 'd1 ;
              MEM_wren = 'd1 ;
              MEM_wr_Data_SEL = 'd0 ; 
             end 
       default : begin
                  MEM_Data_ra_SEL = 'd0 ;
                  MEM_wradd_SEL  = 'd0 ;
                  MEM_wren = 'd0 ;
                  MEM_wr_Data_SEL = 'd0 ;
                  REG_wr_addr_SEL = 'd0 ;
                  REG_wr_Data_SEL = 'd0 ;
                  REG_wren = 'd0 ;  
                 end
      endcase
      end
    end                    
endmodule          
          

  

