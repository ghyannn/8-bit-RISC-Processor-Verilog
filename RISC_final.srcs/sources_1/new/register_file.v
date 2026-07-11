module register_file(

    input clk,
    input reg_write,

    input [1:0] read_addr1,
    input [1:0] read_addr2,

    input [1:0] write_addr,
    input [7:0] write_data,

    output reg [7:0] read_data1,
    output reg [7:0] read_data2

);

reg [7:0] reg_mem [0:3];

integer i;

// Initialize registers
initial
begin
    reg_mem[0] = 8'd5;
    reg_mem[1] = 8'd10;
    reg_mem[2] = 8'd15;
    reg_mem[3] = 8'd20;
end

// Write operation
always @(posedge clk)
begin
    if(reg_write)
        reg_mem[write_addr] <= write_data;
end

// Read operation
always @(*)
begin
    read_data1 = reg_mem[read_addr1];
    read_data2 = reg_mem[read_addr2];
end

endmodule