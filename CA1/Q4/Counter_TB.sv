module Counter_TB();
  
  logic a,b,c;
  
  wire w1,w0;
  
  Three_Bit_Counter counter1(a,b,c,w1,w0);
  
  initial begin 
   $dumpfile("dump.vcd");
   $dumpvars;
 end
  
  initial begin
    #300;
    a=0;b=0;c=0; #1000;
    a=0;b=0;c=1; #1000;
    a=0;b=1;c=0; #1000;
    a=1;b=0;c=0; #1000;
    a=0;b=1;c=1; #1000;
    a=1;b=0;c=1; #1000;
    a=1;b=1;c=0; #1000;
    a=1;b=1;c=1; #1000;
    $stop;
  end
  
endmodule