module program_counter(

    input clk,
    input rst,

    output reg [3:0] pc

);

always @(posedge clk)
begin
    if (rst)
    begin
        pc <= 4'd0;
    end
    else
    begin
        if (pc == 4'd5)
            pc <= 4'd0;
        else
            pc <= pc + 1;
    end
end

endmodule