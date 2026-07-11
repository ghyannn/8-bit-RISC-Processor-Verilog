module alu(
    input [7:0] A,
    input [7:0] B,
    input [2:0] alu_sel,
    output reg [7:0] result
);

always @(*)
begin
    case(alu_sel)

        3'b000:    // ADD
            result = A + B;

        3'b001:    // SUB
            result = A - B;

        3'b010:    // AND
            result = A & B;

        3'b011:    // OR
            result = A | B;

        default:
            result = 8'b00000000;

    endcase
end

endmodule