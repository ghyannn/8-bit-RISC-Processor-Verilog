`timescale 1ns/1ps

module control_unit_tb;

reg [2:0] opcode;

wire reg_write;
wire mem_read;
wire mem_write;
wire [2:0] alu_sel;

control_unit uut(

    .opcode(opcode),
    .reg_write(reg_write),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .alu_sel(alu_sel)

);

initial
begin

    $display("-------------------------------------------------------");
    $display("Opcode\tRegWrite\tMemRead\tMemWrite\tALUSel");
    $display("-------------------------------------------------------");

    opcode = 3'b000;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    opcode = 3'b001;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    opcode = 3'b010;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    opcode = 3'b011;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    opcode = 3'b100;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    opcode = 3'b101;
    #10;
    $display("%b\t%b\t\t%b\t\t%b\t\t%b",
             opcode, reg_write, mem_read, mem_write, alu_sel);

    $finish;

end

endmodule