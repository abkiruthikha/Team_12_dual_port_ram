module decoder (
    input [3:0] addr,
    input en,
    output [15:0] sel
);

    genvar i;

    generate
        for(i = 0; i < 16; i = i+1)
        begin: DEC

            assign sel[i] = en && (addr == i);

        end
    endgenerate

endmodule
