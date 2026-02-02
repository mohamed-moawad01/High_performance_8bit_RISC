module Forwarding_Unit (
    input wire [7:0] EX_instr,      // Instruction in Execute stage
    input wire [7:0] EX_MEM_instr,  // Instruction in Memory stage
    input wire [7:0] MEM_WB_instr,  // Instruction in Writeback stage
    output reg [1:0] ForwardA,      // Forwarding control for Operand A
    output reg [1:0] ForwardB ,      // Forwarding control for Operand B
    output reg       ForwardP  ,
    output reg       ForwardPO 
);

    // ============================================================
    // 1. INSTRUCTION DECODING WIRES
    // ============================================================
    // Execute Stage (Current Instruction)
    wire [3:0] EX_opcode = EX_instr[7:4];
    wire [1:0] EX_ra     = EX_instr[3:2];
    wire [1:0] EX_rb     = EX_instr[1:0];

    // Memory Stage (Previous Instruction)
    wire [3:0] EX_MEM_opcode = EX_MEM_instr[7:4];
    wire [1:0] EX_MEM_ra     = EX_MEM_instr[3:2];
    wire [1:0] EX_MEM_rb     = EX_MEM_instr[1:0];

    // Writeback Stage (Oldest Instruction)
    wire [3:0] MEM_WB_opcode = MEM_WB_instr[7:4];
    wire [1:0] MEM_WB_ra     = MEM_WB_instr[3:2];
    wire [1:0] MEM_WB_rb     = MEM_WB_instr[1:0];

    wire L_Format ;

    assign L_Format = (EX_MEM_instr[7 : 2] == 'h30) ||
                      (EX_MEM_instr[7 : 2]== 'h31)  ;

    // Internal signals for decoded attributes
    reg [1:0] EX_srcA, EX_srcB;
    reg [1:0] EX_MEM_dst, MEM_WB_dst;
    reg EX_MEM_writes, MEM_WB_writes;

    // ============================================================
    // 2. DECODE SOURCE REGISTERS FOR EX STAGE
    // ============================================================
    
    always @(*) begin
        case(EX_opcode)
            4'b0010, 4'b0011,       // ADD, SUB
            4'b0100, 4'b0101:       // AND, OR
                EX_srcA = EX_ra;
            
            4'b1010:                // LOOP
                EX_srcA = EX_ra;
            
            4'b1101, 4'b1110:       // LDI, STI (indirect addressing)
                EX_srcA = EX_ra;
                
            default: EX_srcA = 2'b00;
        endcase
    end

    always @(*) begin
        case(EX_opcode)
            4'b0001: EX_srcB = EX_rb; // MOV
            
            4'b0010, 4'b0011,       // ADD, SUB
            4'b0100, 4'b0101:       // AND, OR
                EX_srcB = EX_rb;
            
            4'b0110: begin          // OP6 (Shifts)
                case(EX_ra)
                    2'b00, 2'b01: EX_srcB = EX_rb; // RLC, RRC
                    default:      EX_srcB = 2'b00;
                endcase
            end
            
            4'b0111: begin          // OP7 (Stack/IO)
                case(EX_ra)
                    2'b00:   EX_srcB = EX_rb; // PUSH
                    2'b10:   EX_srcB = EX_rb; // OUT
                    default: EX_srcB = 2'b00;
                endcase
            end
            
            4'b1000: EX_srcB = EX_rb; // OP8 (Unary)
            4'b1001: EX_srcB = EX_rb; // OP9 (Branch)
            4'b1010: EX_srcB = EX_rb; // LOOP
            
            4'b1011: begin          // OP11 (Jumps)
                case(EX_ra)
                    2'b00, 2'b01: EX_srcB = EX_rb; // JMP, CALL
                    default:      EX_srcB = 2'b00;
                endcase
            end
            
            4'b1100: begin          // OP12 (Mem)
                if (EX_ra == 2'b10) EX_srcB = EX_rb; // STD
                else                EX_srcB = 2'b00;
            end
            
            4'b1110: EX_srcB = EX_rb; // STI
            
            default: EX_srcB = 2'b00;
        endcase
    end

    // ============================================================
    // 3. DECODE DESTINATION AND WRITE ENABLE FOR EX_MEM STAGE
    // ============================================================
    always @(*) begin
        // Default values
        EX_MEM_writes = 1'b0;
        EX_MEM_dst = 2'b00;

        case(EX_MEM_opcode)
            4'b0001: begin // MOV
                EX_MEM_writes = 1'b1;
                EX_MEM_dst = EX_MEM_ra;
            end
            
            4'b0010, 4'b0011, 4'b0100, 4'b0101: begin // ADD, SUB, AND, OR
                EX_MEM_writes = 1'b1;
                EX_MEM_dst = EX_MEM_ra;
            end
            
            4'b0110: begin // OP6
                if (EX_MEM_ra == 2'b00 || EX_MEM_ra == 2'b01) begin // RLC, RRC
                    EX_MEM_writes = 1'b1;
                    EX_MEM_dst = EX_MEM_rb;
                end
            end
            
            4'b0111: begin // OP7
                if (EX_MEM_ra == 2'b01 || EX_MEM_ra == 2'b11) begin // POP, IN
                    EX_MEM_writes = 1'b1;
                    EX_MEM_dst = EX_MEM_rb;
                end
            end
            
            4'b1000: begin // OP8 (Unary)
                EX_MEM_writes = 1'b1;
                EX_MEM_dst = EX_MEM_rb;
            end
            
            4'b1010: begin // LOOP
                EX_MEM_writes = 1'b1;
                EX_MEM_dst = EX_MEM_ra;
            end
            
            4'b1100: begin // OP12
                if (EX_MEM_ra == 2'b00 || EX_MEM_ra == 2'b01) begin // LDM, LDD
                    EX_MEM_writes = 1'b1;
                    EX_MEM_dst = EX_MEM_rb;
                end
            end
            
            4'b1101: begin // LDI
                EX_MEM_writes = 1'b1;
                EX_MEM_dst = EX_MEM_rb;
            end
            
            default: begin
                EX_MEM_writes = 1'b0;
                EX_MEM_dst = 2'b00;
            end
        endcase
    end

    // ============================================================
    // 4. DECODE DESTINATION AND WRITE ENABLE FOR MEM_WB STAGE
    // ============================================================
    // Same logic as section 3, but applied to MEM_WB instruction signals
    
    always @(*) begin
        // Default values
        MEM_WB_writes = 1'b0;
        MEM_WB_dst = 2'b00;

        case(MEM_WB_opcode)
            4'b0001: begin // MOV
                MEM_WB_writes = 1'b1;
                MEM_WB_dst = MEM_WB_ra;
            end
            
            4'b0010, 4'b0011, 4'b0100, 4'b0101: begin // ADD, SUB, AND, OR
                MEM_WB_writes = 1'b1;
                MEM_WB_dst = MEM_WB_ra;
            end
            
            4'b0110: begin // OP6
                if (MEM_WB_ra == 2'b00 || MEM_WB_ra == 2'b01) begin // RLC, RRC
                    MEM_WB_writes = 1'b1;
                    MEM_WB_dst = MEM_WB_rb;
                end
            end
            
            4'b0111: begin // OP7
                if (MEM_WB_ra == 2'b01 || MEM_WB_ra == 2'b11) begin // POP, IN
                    MEM_WB_writes = 1'b1;
                    MEM_WB_dst = MEM_WB_rb;
                end
            end
            
            4'b1000: begin // OP8 
                MEM_WB_writes = 1'b1;
                MEM_WB_dst = MEM_WB_rb;
            end
            
            4'b1010: begin // LOOP
                MEM_WB_writes = 1'b1;
                MEM_WB_dst = MEM_WB_ra;
            end
            
            4'b1100: begin // OP12
                if (MEM_WB_ra == 2'b00 || MEM_WB_ra == 2'b01) begin // LDM, LDD
                    MEM_WB_writes = 1'b1;
                    MEM_WB_dst = MEM_WB_rb;
                end
            end
            
            4'b1101: begin // LDI
                MEM_WB_writes = 1'b1;
                MEM_WB_dst = MEM_WB_rb;
            end
            
            default: begin
                MEM_WB_writes = 1'b0;
                MEM_WB_dst = 2'b00;
            end
        endcase
    end

    // ============================================================
    // 5. FORWARDING COMPARISON LOGIC
    // ============================================================
    always @(*) begin
        ForwardA = 2'b00;
        if(L_Format)
         begin
            if (MEM_WB_writes && (MEM_WB_dst == EX_srcA)) 
            begin
                ForwardA = 2'b01 ;
            end
         end
        else
        begin
            if (EX_MEM_writes && (EX_MEM_dst == EX_srcA)) begin
                ForwardA = 2'b10; // Forward from EX/MEM stage  
            end
            else if (MEM_WB_writes && (MEM_WB_dst == EX_srcA)) begin
                ForwardA = 2'b01; // Forward from MEM/WB stage  
            end
        end
    end

    always @(*)
    begin 
        ForwardB = 2'b00;
        if(L_Format)
         begin
            if (MEM_WB_writes && (MEM_WB_dst == EX_srcB)) 
            begin
                if(MEM_WB_instr[7:2] == 'h30)
                    begin
                        ForwardB = 'b11 ;
                    end
                else
                    ForwardB = 'b01;
            end
         end
        else
        begin
        if (EX_MEM_writes && (EX_MEM_dst == EX_srcB)) begin
            ForwardB = 2'b10; // Forward from EX/MEM stage
        end
        else if (MEM_WB_writes && (MEM_WB_dst == EX_srcB)) begin
            ForwardB = 2'b01; // Forward from MEM/WB stage
        end
        end
    end

always @(*)
    begin
        ForwardP = 'b0 ;
        if((EX_MEM_instr[7:2] == 'h1C) && (EX_MEM_dst == EX_srcB) )
            begin
                ForwardP = 'b1 ;
            end
        else
            begin
                ForwardP = 'b0 ;
            end
    end

always @(*)
    begin
        ForwardPO = 'b0 ;
        if((EX_MEM_instr[7:2] == 'h1D) && (EX_MEM_dst == EX_srcA) )
            begin
                ForwardPO = 'b1 ;
            end
        else
            begin
                ForwardPO = 'b0 ;
            end
    end

endmodule