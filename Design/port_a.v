module port_a (
    input clk,
    input rst,

    input [3:0] addr_in,
    input [7:0] data_in,

    input we_in,
    input re_in,

    input [7:0] mem_data,

    output [3:0] addr,
    output [7:0] data,

    output we,
    output re,

    output reg [7:0] data_out
);

    assign addr = addr_in;
    assign data = data_in;

    assign we = we_in;
    assign re = re_in;

    always @(posedge clk)
    begin
        if (rst)
            data_out <= 8'b0;

        else if (re_in)
            data_out <= mem_data;
    end

endmodule