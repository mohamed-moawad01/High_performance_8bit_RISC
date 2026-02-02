module L_format(
    input wire clk , //clock signal 

    input wire rst , //reset signal

    input wire [7 : 0] ID_ins , // fetched instruction 

    input wire [7 : 0] EX_ins , 

    input wire [7 : 0] imm , //imm value

    output reg stall , // Stall signal

    output reg L_stall
);

wire L_Format ;

wire LD ;

assign L_Format = (ID_ins[7 : 2] == 'h30) || (ID_ins[7 : 2]== 'h31) || (ID_ins[7 : 2] == 'h32)  ;

assign LD = (EX_ins[7:4] == 'd13) ; 
// ============================================================
    // 1. INSTRUCTION DECODING WIRES
    // ============================================================
    // Execute Stage (Current Instruction)
    wire [3:0] EX_opcode = EX_ins[7:4];
    wire [1:0] EX_ra     = EX_ins[3:2];
    wire [1:0] EX_rb     = EX_ins[1:0];

    // Memory Stage (Previous Instruction)
    wire [3:0] ID_opcode = ID_ins[7:4];
    wire [1:0] ID_ra     = ID_ins[3:2];
    wire [1:0] ID_rb     = ID_ins[1:0];

    // Internal signals for decoded attributes
    reg [1:0] ID_srcA, ID_srcB;
    reg [1:0] EX_dst ;
    reg EX_writes ;

    // ============================================================
    // 2. DECODE SOURCE REGISTERS FOR EX STAGE
    // ============================================================
    
    always @(*) begin
        case(ID_opcode)
            4'b0010, 4'b0011,       // ADD, SUB
            4'b0100, 4'b0101:       // AND, OR
                ID_srcA = EX_ra;
            
            4'b1010:                // LOOP
                ID_srcA = EX_ra;
            
            4'b1101, 4'b1110:       // LDI, STI (indirect addressing)
                ID_srcA = EX_ra;
                
            default: ID_srcA = 2'b00;
        endcase
    end

    always @(*) begin
        case(ID_opcode)
            4'b0001: ID_srcB = EX_rb; // MOV
            
            4'b0010, 4'b0011,       // ADD, SUB
            4'b0100, 4'b0101:       // AND, OR
                ID_srcB = EX_rb;
            
            4'b0110: begin          // OP6 (Shifts)
                case(ID_ra)
                    2'b00, 2'b01: ID_srcB = EX_rb; // RLC, RRC
                    default:      ID_srcB = 2'b00;
                endcase
            end
            
            4'b0111: begin          // OP7 (Stack/IO)
                case(ID_ra)
                    2'b00:   ID_srcB = EX_rb; // PUSH
                    2'b10:   ID_srcB = EX_rb; // OUT
                    default: ID_srcB = 2'b00;
                endcase
            end
            
            4'b1000: ID_srcB = EX_rb; // OP8 (Unary)
            4'b1001: ID_srcB = EX_rb; // OP9 (Branch)
            4'b1010: ID_srcB = EX_rb; // LOOP
            
            4'b1011: begin          // OP11 (Jumps)
                case(ID_ra)
                    2'b00, 2'b01: ID_srcB = EX_rb; // JMP, CALL
                    default:      ID_srcB = 2'b00;
                endcase
            end
            
            4'b1100: begin          // OP12 (Mem)
                if (ID_ra == 2'b10) ID_srcB = EX_rb; // STD
                else                ID_srcB = 2'b00;
            end
            
            4'b1110: ID_srcB = EX_rb; // STI
            
            default: ID_srcB = 2'b00;
        endcase
    end

    // ============================================================
    // 3. DECODE DESTINATION AND WRITE ENABLE FOR EX_MEM STAGE
    // ============================================================
    always @(*) begin
        // Default values
        EX_writes = 1'b0;
        EX_dst = 2'b00;

        case(EX_opcode)
            4'b0001: begin // MOV
                EX_writes = 1'b1;
                EX_dst = ID_ra;
            end
            
            4'b0010, 4'b0011, 4'b0100, 4'b0101: begin // ADD, SUB, AND, OR
                EX_writes = 1'b1;
                EX_dst = ID_ra;
            end
            
            4'b0110: begin // OP6
                if (EX_ra == 2'b00 || EX_ra == 2'b01) begin // RLC, RRC
                    EX_writes = 1'b1;
                    EX_dst = ID_rb;
                end
            end
            
            4'b0111: begin // OP7
                if (EX_ra == 2'b01 || EX_ra == 2'b11) begin // POP, IN
                    EX_writes = 1'b1;
                    EX_dst = ID_rb;
                end
            end
            
            4'b1000: begin // OP8 (Unary)
                EX_writes = 1'b1;
                EX_dst = ID_rb;
            end
            
            4'b1010: begin // LOOP
                EX_writes = 1'b1;
                EX_dst = ID_ra;
            end
            
            4'b1100: begin // OP12
                if (EX_ra == 2'b00 || EX_ra == 2'b01) begin // LDM, LDD
                    EX_writes = 1'b1;
                    EX_dst = ID_rb;
                end
            end
            
            4'b1101: begin // LDI
                EX_writes = 1'b1;
                EX_dst = ID_rb;
            end
            
            default: begin
                EX_writes = 1'b0;
                EX_dst = 2'b00;
            end
        endcase
    end

always @(*)
    begin
        if(L_Format && (ID_ins == imm))
            begin
                stall = 'b1 ;
            end
        else
            begin
                stall = 'b0 ;
            end
    end
    
always @(*)
    begin
        if(LD && ((ID_srcA == EX_dst) || (ID_srcB == EX_dst)))
            begin
                L_stall = 'b1 ;
            end
        else
            begin
                L_stall = 'b0 ;
            end
    end

    
endmodule