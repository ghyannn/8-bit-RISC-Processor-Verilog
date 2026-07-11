module data_memory(

    input clk,
    input mem_write,
    input [3:0] addr,
    input [7:0] data_in,

    output reg [7:0] data_out

);

reg [7:0] mem [0:15];

// Initialize memory
initial
begin
    mem[0] = 8'd25;
    mem[1] = 8'd40;
    mem[2] = 8'd15;
    mem[3] = 8'd60;

    mem[4] = 0;
    mem[5] = 0;
    mem[6] = 0;
    mem[7] = 0;

    mem[8] = 0;
    mem[9] = 0;
    mem[10] = 0;
    mem[11] = 0;

    mem[12] = 0;
    mem[13] = 0;
    mem[14] = 0;
    mem[15] = 0;
end

// Write operation
always @(posedge clk)
begin
    if(mem_write)
        mem[addr] <= data_in;
end

// Read operation
always @(*)
begin
    data_out = mem[addr];
end

endmodule