module control_unit(

    input [2:0] opcode,

    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg [2:0] alu_sel

);

always @(*)
begin

    // Default values
    reg_write = 0;
    mem_read  = 0;
    mem_write = 0;
    alu_sel   = 3'b000;

    case(opcode)

        // ADD
        3'b000:
        begin
            reg_write = 1;
            alu_sel = 3'b000;
        end

        // SUB
        3'b001:
        begin
            reg_write = 1;
            alu_sel = 3'b001;
        end

        // AND
        3'b010:
        begin
            reg_write = 1;
            alu_sel = 3'b010;
        end

        // OR
        3'b011:
        begin
            reg_write = 1;
            alu_sel = 3'b011;
        end

        // LOAD
        3'b100:
        begin
            reg_write = 1;
            mem_read = 1;
        end

        // STORE
        3'b101:
        begin
            mem_write = 1;
        end

        // Invalid opcode
        default:
        begin
            reg_write = 0;
            mem_read = 0;
            mem_write = 0;
            alu_sel = 3'b000;
        end

    endcase

end

endmodule