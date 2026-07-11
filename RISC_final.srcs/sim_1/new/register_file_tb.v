`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg reg_write;

reg [1:0] read_addr1;
reg [1:0] read_addr2;

reg [1:0] write_addr;
reg [7:0] write_data;

wire [7:0] read_data1;
wire [7:0] read_data2;

register_file uut(

    .clk(clk),
    .reg_write(reg_write),

    .read_addr1(read_addr1),
    .read_addr2(read_addr2),

    .write_addr(write_addr),
    .write_data(write_data),

    .read_data1(read_data1),
    .read_data2(read_data2)

);

// Clock
always #5 clk = ~clk;

initial
begin

    clk = 0;

    $display("--------------------------------------------");
    $display("Read1\tRead2");
    $display("--------------------------------------------");

    // Read initial values
    reg_write = 0;
    read_addr1 = 2'b00;
    read_addr2 = 2'b01;
    #10;

    $display("%d\t%d", read_data1, read_data2);

    // Write 50 into R2
    reg_write = 1;
    write_addr = 2'b10;
    write_data = 8'd50;
    #10;

    // Read R2 and R3
    reg_write = 0;
    read_addr1 = 2'b10;
    read_addr2 = 2'b11;
    #10;

    $display("%d\t%d", read_data1, read_data2);

    $finish;

end

endmodule