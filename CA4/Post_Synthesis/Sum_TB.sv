`timescale 1ns/1ns

module Sum_tb;
  
    logic [3:0] in; 
    logic clk;
    logic start;
    logic [15:0] final_sum;
    
    Sum DUT (in, clk, start, final_sum);

    initial begin
        clk = 0;
      #10;
      forever #2 clk = ~clk;
    end

    initial begin
      in = 4'd10;
      start = 0; #5; start = 1; #1; start =0;
      #100;
      in =4'd2;
      #5; start =1; #1; start = 0;
      #100;
      $finish;
    end
   
endmodule

