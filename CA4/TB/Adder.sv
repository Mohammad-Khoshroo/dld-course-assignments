module sequential_adder_tb;

    logic [15:0] a;
    logic clk, rst, en;
    logic [15:0] sum;

    sequential_adder dut (
        .a(a),
        .clk(clk),
        .rst(rst),
        .en(en),
        .sum(sum)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        en = 0;
        a = 16'd0;
        rst = 1;
        #10 rst = 0;
        #10 en = 1; a = 16'd5;
        #10 en = 1; a = 16'd10;
        #10 en = 1; a = 16'd15;
        #10 en = 0;
        #10 rst = 1;
        #10 rst = 0;
        #10 en = 1; a = 16'd20;
        #10 en = 1; a = 16'd25;

        $finish;
    end
    
endmodule