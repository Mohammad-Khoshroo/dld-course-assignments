module tb_sequential_divider;

    reg clk;
    reg start;
    reg rst;
    reg [15:0] Dividend;
    reg [15:0] Divisor;

    wire [15:0] Quotient;
    wire [15:0] Remainder;
    wire ready;
  
    sequential_divider seqd1 (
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
      
        Dividend = 16'd200;
        Divisor = 16'd21;
        start = 1;
        #10;
        start = 0;
        wait (ready);
      	#10;
      
      	Dividend = 16'd50;
        Divisor = 16'd7;
        start = 1;
        #10;
        start = 0;
       	wait (ready);
        #10;
      
      	Dividend = 16'd123;
        Divisor = 16'd5;
      	start = 1;
        #10;
        start = 0;
       	wait (ready);
        #10;
      
        $finish;
    end
  
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
  
endmodule

