module abs #(parameter n = 16) (input [n-1:0]a , output[n-1:0]b);
    
    assign b = a[n-1] ? (~a+1) : a;

endmodule

module tb();
  
  logic [15:0] a;
  wire [15:0] b;
  
  abs a1(a,b);
  
  initial begin 
    a = 12;
    #1
    a = -32;
    #1
    a = 345;
    #1
    a = -2333;
    #1 ;
  end 
  
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
  
endmodule
