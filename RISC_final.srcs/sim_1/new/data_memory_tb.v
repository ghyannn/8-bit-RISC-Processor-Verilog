`timescale 1ns/1ps

module data_memory_tb;

reg clk;
reg mem_write;
reg [3:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;

data_memory uut(

    .clk(clk),
    .mem_write(mem_write),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)

);

// Clock generation
always #5 clk = ~clk;

initial
begin

    clk = 0;

    $display("-------------------------------------------");
    $display("Address\tData");
    $display("-------------------------------------------");

    // Read address 0
    mem_write = 0;
    addr = 4'd0;
    #10;
    $display("%d\t%d", addr, data_out);

    // Read address 1
    addr = 4'd1;
    #10;
    $display("%d\t%d", addr, data_out);

    // Write 100 into address 2
    mem_write = 1;
    addr = 4'd2;
    data_in = 8'd100;
    #10;

    // Read address 2
    mem_write = 0;
    addr = 4'd2;
    #10;
    $display("%d\t%d", addr, data_out);

    $finish;

end

endmodule