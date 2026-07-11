module instruction_memory(

    input [3:0] addr,
    output reg [15:0] instruction

);

reg [15:0] mem [0:15];

integer i;

initial
begin

    // Initialize all locations to 0
    for(i = 0; i < 16; i = i + 1)
        mem[i] = 16'b0000000000000000;

    // Program
    mem[0] = 16'b000_01_10_11_0000000;   // ADD
    mem[1] = 16'b001_11_10_00_0000000;   // SUB
    mem[2] = 16'b010_00_01_10_0000000;   // AND
    mem[3] = 16'b011_10_11_01_0000000;   // OR
    mem[4] = 16'b100_00_00_01_0000000;   // LOAD
    mem[5] = 16'b101_01_00_00_0000000;   // STORE

end

// Read instruction
always @(*)
begin
    instruction = mem[addr];
end

endmodule