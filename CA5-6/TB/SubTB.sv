// Code your testbench here
// or browse Examples
module subtract ( input [15:0]A,B,output [15:0] C);
    assign C = A-B;
endmodule

module tb();
  
  logic [15:0] a,b;
  wire [15:0] c;
  
  subtract a1(a,b,c);
  
  initial begin 
    a=0;b=0;
    #1;
    a=30;b= 50;
    #1;
    a=21;b=20;
    #1;
  end
  
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
endmodule