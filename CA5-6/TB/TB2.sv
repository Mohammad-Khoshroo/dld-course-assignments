// Code your testbench here
// or browse Examples
module tb_sequential_divider;

    reg clk;
    reg start;
    reg rst;
    reg [15:0] Dividend;
    reg [15:0] Divisor;

    wire [15:0] Quotient;
    wire [15:0] Remainder;
    wire ready;
  
    sequential_divider seqd2 (
        .clk(clk),
        .start(start),
        .rst(rst),
        .Dividend(Dividend),
        .Divisor(Divisor),
        .Quotient(Quotient),
        .Remainder(Remainder),
        .ready(ready)
    );

    always #1 clk = ~clk;

    initial begin
      	clk = 0;
        rst = 1;
        start = 0;
        Dividend = 0;
        Divisor = 0;
        #10;
        rst = 0;
      
        Dividend = 23;
        Divisor = 0;
        start = 1;
        #3;
        start = 0;
        wait (ready);
      	#3;
      
      	Dividend = -50;
        Divisor = -7;
        start = 1;
        #2;
        start = 0;
       	wait (ready);
        #2;
      
      	Dividend = -123;
        Divisor =  -5;
      	start = 1;
        #2;
        start = 0;
       	wait (ready);
        #20;
      
        $finish;
    end
  
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
  
endmodule