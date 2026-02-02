module ALU                             
(
  input       wire                     [ 7 : 0 ]             Operand_A       ,   
  input       wire                     [ 7 : 0 ]             Operand_B       ,
  input       wire                     [ 3 : 0 ]             Flags_IN        ,      
  input       wire                     [ 5 : 0 ]             ALU_FUN         ,   
  output      reg                      [ 7 : 0 ]             ALU_OUT         ,   
  output      reg                      [ 3 : 0 ]             Flags_OUT                                   
) ;       

localparam     [ 3 : 0 ]    NOP  = 'b0000 ,
                            MOV  = 'b0001 ,
                            ADD  = 'b0010 ,
                            SUB  = 'b0011 ,
                            AND  = 'b0100 ,
                            OR   = 'b0101 ,
                            OP6  = 'b0110 ,
                            OP8  = 'b1000 ;
                            
localparam     [ 5 : 0 ]    RLC  = 'b011000 ,
                            RRC  = 'b011001 ,
                            SETC = 'b011010 ,
                            CLRC = 'b011011 ,
                            NOT  = 'b100000 ,
                            NEG  = 'b100001 ,
                            INC  = 'b100010 ,
                            DEC  = 'b100011 ;      
                            

reg       [ 8 : 0 ]       OUT ;
                            
always @ ( * )
 begin
   OUT = 'b0              ;
   Flags_OUT = Flags_IN   ;
   ALU_OUT = Operand_B ;
          case ( ALU_FUN[5:2]  )
            
            NOP: begin
                    ALU_OUT   = Operand_B ;
                 end
            
            MOV: begin
                    ALU_OUT   = Operand_B ;
                 end
                 
            ADD: begin
                    OUT = { 1'b0 , Operand_A } + { 1'b0 , Operand_B } ;
                    ALU_OUT  = OUT[ 7 : 0 ] ;
                    Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                    Flags_OUT[1] = ALU_OUT[7] ;
                    Flags_OUT[2] = OUT[8] ;
                    Flags_OUT[3] = ( Operand_A [7] == Operand_B [7] ) && ( ALU_OUT[7] != Operand_A [7] ) ;
                 end 
                 
            SUB: begin
                    OUT = { 1'b0 , Operand_A } - { 1'b0 , Operand_B } ;
                    ALU_OUT = OUT[ 7 : 0 ] ;
                    Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                    Flags_OUT[1] = ALU_OUT[7] ;
                    Flags_OUT[2] = !OUT[8] ;
                    Flags_OUT[3] = ( Operand_A [7] != Operand_B [7] ) && ( ALU_OUT[7] != Operand_A [7] ) ;
                 end 
                 
            AND: begin
                    ALU_OUT  =  Operand_A & Operand_B  ;
                    Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                    Flags_OUT[1] = ALU_OUT[7] ;
                 end
            
            OR: begin
                    ALU_OUT  =  Operand_A | Operand_B  ;
                    Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                    Flags_OUT[1] = ALU_OUT[7] ;
                 end   
            
            OP6: begin
                    case ( ALU_FUN )
                      RLC: begin
                               Flags_OUT[2] = Operand_B[7] ;
                               ALU_OUT  = { Operand_B[6:0] , Flags_IN[2] } ; 
                           end
      
                      RRC: begin
                               Flags_OUT[2] = Operand_B[0] ;
                               ALU_OUT  = { Flags_IN[2] , Operand_B[7:1] } ; 
                           end 
                           
                      SETC: begin
                               ALU_OUT  = Operand_B ; 
                               Flags_OUT[2] = 'b1  ;
                            end
                      
                      CLRC: begin
                               ALU_OUT  = Operand_B  ; 
                               Flags_OUT[2] = 'b0  ;
                            end  
                            
                      default : begin
                                    ALU_OUT   = Operand_B  ; 
                                    Flags_OUT = Flags_IN  ;
                                end 
                    endcase
                end
            
           OP8: begin 
                  case ( ALU_FUN )
                      NOT: begin 
                               ALU_OUT      =  ~Operand_B        ; 
                               Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                               Flags_OUT[1] = ALU_OUT[7]         ;
                           end
      
                      NEG: begin
                               ALU_OUT  = (~Operand_B) + 'd1 ; 
                               Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                               Flags_OUT[1] = ALU_OUT[7] ;
                           end 
                           
                      INC: begin
                               OUT  = { 1'b0 , Operand_B } + 9'b000000001  ;
                               ALU_OUT = OUT[ 7 : 0 ] ; 
                               Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                               Flags_OUT[1] = ALU_OUT[7] ;
                               Flags_OUT[2] = OUT[8] ;
                               Flags_OUT[3] = ( Operand_B [7] == 0 ) && ( ALU_OUT[7] != Operand_B [7] ) ;
                            end
                      
                      DEC: begin
                               OUT  = { 1'b0 , Operand_B } - 9'b000000001  ;
                               ALU_OUT = OUT[ 7 : 0 ] ; 
                               Flags_OUT[0] = ( ALU_OUT == 'b0 ) ;
                               Flags_OUT[1] = ALU_OUT[7] ;
                               Flags_OUT[2] = OUT[8] ;
                               Flags_OUT[3] = ( Operand_B [7] != 0 ) && ( ALU_OUT[7] != Operand_B [7] ) ;
                            end  
                            
                      default : begin
                                    ALU_OUT   = Operand_B  ; 
                                    Flags_OUT = Flags_IN  ;
                                end 
                    endcase
                end
              
            default : begin
                         ALU_OUT   = Operand_B  ; 
                         Flags_OUT = Flags_IN  ;
                      end 
                      
        endcase
 end
 
 
endmodule
                      
            