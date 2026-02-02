module Forwarding_MUX (
    // Input values from different sources
    input wire [7:0] regfile_value,      
    input wire [7:0] ex_mem_value,       
    input wire [7:0] mem_wb_value, 
    input wire [7:0] imm_wb_value,      
    
    // Forwarding control signal (from Forwarding Unit)
    // 00 = No forwarding (use regfile_value)
    // 01 = Forward from MEM/WB stage
    // 10 = Forward from EX/MEM stage
    input wire [1:0] forward_signal,
    
    // Output: The forwarded value
    output reg [7:0] forwarded_value
);

always @(*) begin
    case (forward_signal)
        2'b00: begin
            // No forwarding needed - use value from register file
            forwarded_value = regfile_value;
        end
        
        2'b01: begin
            // Forward from MEM/WB stage (older instruction)
            forwarded_value = mem_wb_value;
        end
        
        2'b10: begin
            // Forward from EX/MEM stage (newer instruction)
            forwarded_value = ex_mem_value;
        end

        2'b11 : begin
            forwarded_value = imm_wb_value;
        end
    endcase
end

endmodule