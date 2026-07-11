`timescale 1ns/1ps

module program_counter_tb;

reg clk;
reg rst;

wire [3:0] pc;

program_counter uut(

    .clk(clk),
    .rst(rst),
    .pc(pc)

);

// Clock Generation
always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    $display("---------------------------");
    $display("Time\tReset\tPC");
    $display("---------------------------");

    #10;
    rst = 0;

    repeat(10)
    begin
        #10;
        $display("%0t\t%b\t%d", $time, rst, pc);
    end

    $finish;

end

endmodule