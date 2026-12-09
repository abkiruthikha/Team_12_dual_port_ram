`timescale 1ns / 1ps

module tb_dual_port_ram;

    // Inputs
    reg clk;
    reg rst;

    reg [3:0] addr_a;
    reg [7:0] data_in_a;
    reg we_a;
    reg re_a;

    reg [3:0] addr_b;
    reg [7:0] data_in_b;
    reg we_b;
    reg re_b;

    // Outputs
    wire [7:0] data_out_a;
    wire [7:0] data_out_b;

    // DUT
    dual_port_ram DUT (
        .clk(clk),
        .rst(rst),

        .addr_a(addr_a),
        .data_in_a(data_in_a),
        .we_a(we_a),
        .re_a(re_a),

        .addr_b(addr_b),
        .data_in_b(data_in_b),
        .we_b(we_b),
        .re_b(re_b),

        .data_out_a(data_out_a),
        .data_out_b(data_out_b)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        // Initial values
        rst = 1;

        addr_a = 0;
        addr_b = 0;

        data_in_a = 0;
        data_in_b = 0;

        we_a = 0;
        we_b = 0;

        re_a = 0;
        re_b = 0;

        // Reset
        repeat(2) @(negedge clk);
        rst = 0;

        // =====================================
        // TEST 1: PORT A WRITE AND READ
        // =====================================

        @(negedge clk);
        addr_a = 4'd3;
        data_in_a = 8'hAA;
        we_a = 1;

        @(negedge clk);
        we_a = 0;
        re_a = 1;

        @(posedge clk);
        #1;

        if (data_out_a === 8'hAA)
            $display("TEST 1 PASSED: PORT A WRITE/READ");
        else
            $display("TEST 1 FAILED: Expected AA, Got %h",
                     data_out_a);

        @(negedge clk);
        re_a = 0;

        // =====================================
        // TEST 2: PORT B WRITE AND READ
        // =====================================

        @(negedge clk);
        addr_b = 4'd5;
        data_in_b = 8'h55;
        we_b = 1;

        @(negedge clk);
        we_b = 0;
        re_b = 1;

        @(posedge clk);
        #1;

        if (data_out_b === 8'h55)
            $display("TEST 2 PASSED: PORT B WRITE/READ");
        else
            $display("TEST 2 FAILED: Expected 55, Got %h",
                     data_out_b);

        @(negedge clk);
        re_b = 0;

        // =====================================
        // TEST 3: SIMULTANEOUS WRITE
        // DIFFERENT ADDRESSES
        // =====================================

        @(negedge clk);

        addr_a = 4'd7;
        data_in_a = 8'hF1;
        we_a = 1;

        addr_b = 4'd9;
        data_in_b = 8'hB2;
        we_b = 1;

        @(negedge clk);

        we_a = 0;
        we_b = 0;

        // Read both locations
        addr_a = 4'd7;
        addr_b = 4'd9;

        re_a = 1;
        re_b = 1;

        @(posedge clk);
        #1;

        if ((data_out_a === 8'hF1) &&
            (data_out_b === 8'hB2))
            $display("TEST 3 PASSED: SIMULTANEOUS WRITE");
        else
            $display("TEST 3 FAILED: A=%h B=%h",
                     data_out_a, data_out_b);

        @(negedge clk);
        re_a = 0;
        re_b = 0;

        // =====================================
        // TEST 4: SAME ADDRESS WRITE
        // PORT A PRIORITY
        // =====================================

        @(negedge clk);

        addr_a = 4'd10;
        addr_b = 4'd10;

        data_in_a = 8'hCC;
        data_in_b = 8'hDD;

        we_a = 1;
        we_b = 1;

        @(negedge clk);

        we_a = 0;
        we_b = 0;

        re_a = 1;
        re_b = 1;

        @(posedge clk);
        #1;

        if ((data_out_a === 8'hCC) &&
            (data_out_b === 8'hCC))
            $display("TEST 4 PASSED: PORT A PRIORITY");
        else
            $display("TEST 4 FAILED: A=%h B=%h",
                     data_out_a, data_out_b);

        @(negedge clk);
        re_a = 0;
        re_b = 0;

        // =====================================
        // TEST 5: BOTH PORTS READ SAME ADDRESS
        // =====================================

        @(negedge clk);

        addr_a = 4'd3;
        addr_b = 4'd3;

        re_a = 1;
        re_b = 1;

        @(posedge clk);
        #1;

        if ((data_out_a === 8'hAA) &&
            (data_out_b === 8'hAA))
            $display("TEST 5 PASSED: SIMULTANEOUS READ");
        else
            $display("TEST 5 FAILED: A=%h B=%h",
                     data_out_a, data_out_b);

        @(negedge clk);
        re_a = 0;
        re_b = 0;

        // =====================================
        // TEST 6: WRITE ALL 16 MEMORY LOCATIONS
        // USING PORT A
        // =====================================

        for (integer i = 0; i < 16; i = i + 1)
        begin
            @(negedge clk);

            addr_a = i;
            data_in_a = i + 8'h20;
            we_a = 1;

            @(negedge clk);
            we_a = 0;
        end

        // =====================================
        // TEST 7: READ AND VERIFY ALL LOCATIONS
        // =====================================

        for (integer i = 0; i < 16; i = i + 1)
        begin
            @(negedge clk);

            addr_a = i;
            re_a = 1;

            @(posedge clk);
            #1;

            if (data_out_a === (i + 8'h20))
                $display("ADDRESS %0d PASSED", i);
            else
                $display("ADDRESS %0d FAILED: Expected=%h Got=%h",
                         i, (i + 8'h20), data_out_a);
        end

        @(negedge clk);
        re_a = 0;

        // =====================================
        // END SIMULATION
        // =====================================

        $display("================================");
        $display("SIMULATION COMPLETED");
        $display("================================");

        #20;
        $finish;

    end

endmodule