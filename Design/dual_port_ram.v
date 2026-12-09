module dual_port_ram (

    input clk,
    input rst,

    // Port A external signals
    input [3:0] addr_a,
    input [7:0] data_in_a,
    input we_a,
    input re_a,

    // Port B external signals
    input [3:0] addr_b,
    input [7:0] data_in_b,
    input we_b,
    input re_b,

    // Outputs
    output [7:0] data_out_a,
    output [7:0] data_out_b

);

    // Internal connections

    wire [3:0] a_addr, b_addr;

    wire [7:0] a_data, b_data;

    wire a_we, b_we;
    wire a_re, b_re;

    wire [7:0] read_a, read_b;

    // PORT A INSTANCE

    port_a PA (
        .clk(clk),
        .rst(rst),

        .addr_in(addr_a),
        .data_in(data_in_a),

        .we_in(we_a),
        .re_in(re_a),

        .mem_data(read_a),

        .addr(a_addr),
        .data(a_data),

        .we(a_we),
        .re(a_re),

        .data_out(data_out_a)
    );

    // PORT B INSTANCE

    port_b PB (
        .clk(clk),
        .rst(rst),

        .addr_in(addr_b),
        .data_in(data_in_b),

        .we_in(we_b),
        .re_in(re_b),

        .mem_data(read_b),

        .addr(b_addr),
        .data(b_data),

        .we(b_we),
        .re(b_re),

        .data_out(data_out_b)
    );

    // STORAGE INSTANCE

    storage MEM (
        .clk(clk),
        .rst(rst),

        .addr_a(a_addr),
        .addr_b(b_addr),

        .data_a(a_data),
        .data_b(b_data),

        .we_a(a_we),
        .we_b(b_we),

        .read_a(read_a),
        .read_b(read_b)
    );

endmodule