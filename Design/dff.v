module dff (
    input clk,
    input rst,
    input en,
    input D,
    output reg Q
);

    always @(posedge clk)
    begin
        if (rst)
            Q <= 1'b0;

        else if (en)
            Q <= D;
    end

endmodule