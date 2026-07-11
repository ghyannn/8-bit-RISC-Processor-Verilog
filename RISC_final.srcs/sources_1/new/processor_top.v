module processor_top(

    input clk,
    input rst

);

// Program Counter
wire [3:0] pc;

// Instruction
wire [15:0] instruction;

// Decoded instruction fields
wire [2:0] opcode;
wire [1:0] rs;
wire [1:0] rt;
wire [1:0] rd;

// Register File
wire [7:0] read_data1;
wire [7:0] read_data2;

// ALU
wire [7:0] alu_result;

// Data Memory
wire [7:0] mem_data;

// Control Signals
wire reg_write;
wire mem_read;
wire mem_write;
wire [2:0] alu_sel;

// Write Back
wire [7:0] write_data;

assign opcode = instruction[15:13];
assign rs     = instruction[12:11];
assign rt     = instruction[10:9];
assign rd     = instruction[8:7];

// Write Back MUX
assign write_data = (mem_read) ? mem_data : alu_result;

/////////////////////////////////////////////////
// Program Counter
/////////////////////////////////////////////////

program_counter pc1(

    .clk(clk),
    .rst(rst),
    .pc(pc)

);

/////////////////////////////////////////////////
// Instruction Memory
/////////////////////////////////////////////////

instruction_memory im1(

    .addr(pc),
    .instruction(instruction)

);

/////////////////////////////////////////////////
// Control Unit
/////////////////////////////////////////////////

control_unit cu1(

    .opcode(opcode),
    .reg_write(reg_write),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .alu_sel(alu_sel)

);

/////////////////////////////////////////////////
// Register File
/////////////////////////////////////////////////

register_file rf1(

    .clk(clk),
    .reg_write(reg_write),

    .read_addr1(rs),
    .read_addr2(rt),

    .write_addr(rd),
    .write_data(write_data),

    .read_data1(read_data1),
    .read_data2(read_data2)

);

/////////////////////////////////////////////////
// ALU
/////////////////////////////////////////////////

alu alu1(

    .A(read_data1),
    .B(read_data2),

    .alu_sel(alu_sel),

    .result(alu_result)

);

/////////////////////////////////////////////////
// Data Memory
/////////////////////////////////////////////////

data_memory dm1(

    .clk(clk),

    .mem_write(mem_write),

    .addr(4'b0000),

    .data_in(read_data2),

    .data_out(mem_data)

);

endmodule