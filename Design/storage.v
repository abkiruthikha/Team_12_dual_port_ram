module storage (
    input clk,
    input rst,

    input [3:0] addr_a,
    input [3:0] addr_b,

    input [7:0] data_a,
    input [7:0] data_b,

    input we_a,
    input we_b,

    output [7:0] read_a,
    output [7:0] read_b
);

    wire [15:0] sel_a;
    wire [15:0] sel_b;

    // Q outputs of 128 individual flip-flops
    wire [7:0] q [0:15];

    // Port A decoder
    decoder DA(
        .addr(addr_a),
        .en(we_a),
        .sel(sel_a)
    );

    // Port B decoder
    // Reject B's write if both ports write to the same address
    decoder DB(
        .addr(addr_b),
        .en(we_b && !(we_a && (addr_a == addr_b))),
        .sel(sel_b)
    );

    genvar i, j;

    generate

        for(i = 0; i < 16; i = i+1)
        begin: WORD

            wire word_we;
            wire [7:0] word_data;

            // Select whether this word must be written
            assign word_we = sel_a[i] | sel_b[i];

            // Port A gets priority
            assign word_data =
                sel_a[i] ? data_a : data_b;

            for(j = 0; j < 8; j = j+1)
            begin: BIT

                dff FF(
                    .clk(clk),
                    .rst(rst),
                    .en(word_we),
                    .D(word_data[j]),
                    .Q(q[i][j])
                );

            end

        end

    endgenerate

    // Independent read multiplexers
    assign read_a = q[addr_a];
    assign read_b = q[addr_b];

endmodule
