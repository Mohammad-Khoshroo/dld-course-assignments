module System_tb;

    logic clk, rst, startData, receiveData;
    logic [7:0] Busin;
    logic [7:0] Busout;
    logic readyToAccept, outBuffFull;
    
    System uut (
        .clk(clk),
        .rst(rst),
        .startData(startData),
        .receiveData(receiveData),
        .Busin(Busin),
        .ReadyToAccept(readyToAccept),
        .outBuffFull(outBuffFull),
        .Busout(Busout)
    );
    
    always #2 clk = ~clk;
    
    initial begin
        clk = 0;
        rst = 1;
        startData = 0;
        receiveData = 0;
        Busin = 0;
        
        #10;
        rst = 0;
        
        Busin = 8'hCD;
        startData = 1;
        #10;
        startData = 0;
        #20;
      
      	
        Busin = 8'hAB;
        startData = 1;
        #10;
        startData = 0;
        #20;
        
        Busin = 8'h34;
        startData = 1;
        #10;
        startData = 0;
        #20;
      
		Busin = 8'h12;
        startData = 1;
        #10;
        startData = 0;
        #100;
        
        wait(outBuffFull);
        receiveData = 1;
        #20;
        receiveData = 0;
        #20;
        wait(outBuffFull);
        receiveData = 1;
        #20;
        receiveData = 0;
        #20;
        wait(outBuffFull);
        receiveData = 1;
        #20;
        receiveData = 0;
        #20;
        wait(outBuffFull);
        receiveData = 1;
        #20;
        receiveData = 0;
        #20;
      
        #50;
        $finish;
    end
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
    
endmodule
