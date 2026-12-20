module _4TB();
 
  logic [3:0] aa, bb;
  logic Cin;
  wire [3:0] cc;
  wire Cout;
  

  _4BitFullAdder C1(aa[3:0],bb[3:0],Cin,cc[3:0],Cout);
  
    initial begin
    #300 aa[3:0]=4'b0010;
    	 bb[3:0]=4'b1101;
         Cin = 1'b0;
    #300 aa[3:0]=4'b0011;
    #300 bb[3:0]=4'b1001;
    #300 aa[3:0]=4'b0001;
    #300 aa[3:0]=4'b0000;
         Cin = 1'b1;
    #300 aa[3:0]=4'b0101;
    #300 aa[3:0]=4'b1001;
    #300 bb[3:0]=4'b1000;
    $stop;
    
  end
  
//  initial begin 
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end

endmodule