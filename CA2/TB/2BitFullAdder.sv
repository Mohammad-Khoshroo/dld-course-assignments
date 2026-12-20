module _2TB();
 
  logic [1:0] aa, bb;
  logic Cin;
  wire [1:0] cc;
  wire Cout;
  

  _2BitFullAdder C1(aa[1:0],bb[1:0],Cin,cc[1:0],Cout);
  
  initial begin
    #100 aa[1:0]=2'b00;
    	 bb[1:0]=2'b11;
         Cin = 1'b0;
    #100 aa[1:0]=2'b01;
    #100 bb[1:0]=2'b10;
    #100 aa[1:0]=2'b11;
    #100 aa[1:0]=2'b11;
         Cin = 1'b1;
    #100 aa[1:0]=2'b01;
    #100 bb[1:0]=2'b11;
    #100 aa[1:0]=2'b11;    
    $stop;
    
  end

//  initial begin 
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end

endmodule



