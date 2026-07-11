`timescale 1ns/1ps

module instruction_memory_tb;

reg [3:0] addr;

wire [15:0] instruction;

instruction_memory uut(

    .addr(addr),
    .instruction(instruction)

);

initial
begin

    $display("-----------------------------------------------");
    $display("Address\tInstruction");
    $display("-----------------------------------------------");

    addr = 4'd0;
    #10;
    $display("%d\t%b", addr, instruction);

    addr = 4'd1;
    #10;
    $display("%d\t%b", addr, instruction);

    addr = 4'd2;
    #10;
    $display("%d\t%b", addr, instruction);

    addr = 4'd3;
    #10;
    $display("%d\t%b", addr, instruction);

    addr = 4'd4;
    #10;
    $display("%d\t%b", addr, instruction);

    addr = 4'd5;
    #10;
    $display("%d\t%b", addr, instruction);

    $finish;

end

endmodule