`timescale 1ns/1ps

module processor_tb;

reg clk;
reg rst;

// Instantiate Processor
processor_top uut(

    .clk(clk),
    .rst(rst)

);

// Clock generation (10 ns period)
always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    // Apply reset
    #10;
    rst = 0;

    // Run simulation for 120 ns
    #120;

    $finish;

end

// Display values every positive edge of clock
always @(posedge clk)
begin

    $display("--------------------------------------------");
    $display("Time = %0t", $time);
    $display("PC = %d", uut.pc);
    $display("Instruction = %h", uut.instruction);
    $display("Opcode = %b", uut.opcode);
    $display("ALU Result = %d", uut.alu_result);
    $display("Memory Data = %d", uut.mem_data);

    $display("R0 = %d", uut.rf1.reg_mem[0]);
    $display("R1 = %d", uut.rf1.reg_mem[1]);
    $display("R2 = %d", uut.rf1.reg_mem[2]);
    $display("R3 = %d", uut.rf1.reg_mem[3]);

end

endmodule