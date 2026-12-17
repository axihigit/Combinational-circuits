`timescale 1ns/1ps

module tb_mux2;
    // 8-bit signals (default WIDTH = 8)
    reg  [7:0] a;
    reg  [7:0] b;
    reg        sel;
    wire [7:0] y;

    // Extra 1-bit signals to verify parameterized width
    reg        a1, b1, sel1;
    wire       y1;

    integer errors = 0;

    // Instantiate your 8-bit mux2
    mux2 #(.WIDTH(8)) dut8 (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    // Instantiate a 1-bit mux2 from the same module
    mux2 #(.WIDTH(1)) dut1 (
        .a(a1),
        .b(b1),
        .sel(sel1),
        .y(y1)
    );

    initial begin
        $dumpfile("tb_mux2.vcd");
        $dumpvars(0, tb_mux2);

        // Test 1: 8-bit mux with sel = 0 -> should output 'a'
        a = 8'hA5;       //hA5 is 1010_0101 in hexdecimal
        b = 8'h3C;       //h3C is 0011_1100
        sel = 1'b0;      //binary 0
        #10;
        if (y !== 8'hA5) begin
            $display("ERROR at t=%0t: sel=0 expected 8'hA5, got %h", $time, y);
            errors = errors + 1;
        end

        // Test 2: 8-bit mux with sel = 1 -> should output 'b'
        sel = 1'b1;
        #10;
        if (y !== 8'h3C) begin
            $display("ERROR at t=%0t: sel=1 expected 8'h3C, got %h", $time, y);
            errors = errors + 1;
        end

        // Test 3: Change 'a' while sel = 1 -> 'y' should stay 'b' (8'h3C)
        a = 8'hFF;
        #10;
        if (y !== 8'h3C) begin
            $display("ERROR at t=%0t: changing 'a' when sel=1 affected y (%h)", $time, y);
            errors = errors + 1;
        end

        // Test 4: Change 'b' while sel = 0 -> 'y' should stay 'a' (8'hFF)
        sel = 1'b0;
        b = 8'h00;
        #10;
        if (y !== 8'hFF) begin
            $display("ERROR at t=%0t: changing 'b' when sel=0 affected y (%h)", $time, y);
            errors = errors + 1;
        end

        // Test 5: 1-bit mux check
        a1 = 1'b0; b1 = 1'b1; sel1 = 1'b0; #10;
        if (y1 !== 1'b0) errors = errors + 1;

        sel1 = 1'b1; #10;
        if (y1 !== 1'b1) errors = errors + 1;

        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TOTAL ERRORS: %0d", errors);

        $finish;
    end
endmodule
