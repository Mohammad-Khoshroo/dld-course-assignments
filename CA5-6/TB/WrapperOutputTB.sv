module tb_OutputWrapper;

    logic clk, rst;
    logic ready, receiveData;
    logic [15:0] R, Q;
    logic [7:0] data_out;
    logic ReadyForInput, outBuffFull;

    OutputWrapper dut (
        .clk(clk),
        .rst(rst),
        .ready(ready),
        .receiveData(receiveData),
        .R(R),
        .Q(Q),
        .data_out(data_out),
        .ReadyForInput(ReadyForInput),
        .outBuffFull(outBuffFull)
    );

    always #2 clk = ~clk;

    initial begin
        clk = 0; 
        rst = 1; 
        ready = 0; 
        receiveData = 0; 
        R = 16'hABCD; 
        Q = 16'h1234; 
        #10 rst = 0; 
        #2;
        ready = 1; #10;
        receiveData = 1; #10;

        repeat(4) begin
            #10;
            $display("MUX output: %h", data_out);
        end
        
        receiveData = 0; ready = 0;
        #10;
        #20;
        $finish;
    end
  
  
    initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end	
  
  
  
endmodule
