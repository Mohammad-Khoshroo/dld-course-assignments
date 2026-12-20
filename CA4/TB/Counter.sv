module counter_TB();

    logic clk;
    logic rst;
    logic en;
    logic [3:0] count;

    counter uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .count(count)
    );
    
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        en = 0;
        rst = 1;
        #10;
        rst = 0;
        #10;
        en = 1;
        #100;
        en = 0;
        #20;
        rst = 1;
        #10;
        rst = 0;
        #10;
        en = 1;
        #100;
        $finish;
    end

endmodule
