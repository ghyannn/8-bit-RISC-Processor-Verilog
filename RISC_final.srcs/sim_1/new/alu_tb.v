`timescale 1ns/1ps

module alu_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] alu_sel;

wire [7:0] result;

// Instantiate ALU
alu uut (
    .A(A),
    .B(B),
    .alu_sel(alu_sel),
    .result(result)
);

initial
begin
    $display("---------------------------------------------");
    $display("Time\tA\tB\tSel\tResult");
    $display("---------------------------------------------");

    // Test ADD
    A = 8'd15;
    B = 8'd10;
    alu_sel = 3'b000;
    #10;
    $display("%0t\t%d\t%d\t%b\t%d", $time, A, B, alu_sel, result);

    // Test SUB
    A = 8'd20;
    B = 8'd5;
    alu_sel = 3'b001;
    #10;
    $display("%0t\t%d\t%d\t%b\t%d", $time, A, B, alu_sel, result);

    // Test AND
    A = 8'b11001100;
    B = 8'b10101010;
    alu_sel = 3'b010;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b", $time, A, B, alu_sel, result);

    // Test OR
    A = 8'b11001100;
    B = 8'b10101010;
    alu_sel = 3'b011;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b", $time, A, B, alu_sel, result);

    // Invalid operation
    A = 8'd10;
    B = 8'd5;
    alu_sel = 3'b111;
    #10;
    $display("%0t\t%d\t%d\t%b\t%d", $time, A, B, alu_sel, result);

    $display("---------------------------------------------");
    $finish;
end

endmodule