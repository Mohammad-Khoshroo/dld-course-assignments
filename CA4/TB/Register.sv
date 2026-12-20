`timescale 1ns/1ps

module register_tb();

    logic [15:0] a;
    logic clk;
    logic rst;
    logic en;
    logic [15:0] q;

    register uut (
        .a(a),
        .clk(clk),
        .rst(rst),
        .en(en),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        en = 0;
        a = 16'd0;

        rst = 1;
        #10;
        rst = 0;
        #10;
        en = 1;
        a = 16'd1234;
        #10;
        en = 0;
        a = 16'd5678;
        #10;
        en = 1;
        a = 16'd9101;
        #10;
        rst = 1;
        #10;
        rst = 0;
        #10;
        $finish;
    end

endmodule
