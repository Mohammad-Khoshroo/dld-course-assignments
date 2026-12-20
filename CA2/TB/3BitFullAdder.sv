module _3TB();
 
  logic [2:0] aa, bb;
  logic Cin;
  wire [2:0] cc;
  wire Cout;
  

  _3BitFullAdder C1(aa[2:0],bb[2:0],Cin,cc[2:0],Cout);
  
    initial begin
    #200 aa[2:0]=3'b001;
    	 bb[2:0]=3'b110;
         Cin = 1'b0;
    #200 aa[2:0]=3'b011;
    #200 bb[2:0]=3'b111;
    #200 aa[2:0]=3'b010;
    #200 aa[2:0]=3'b110;
         Cin = 1'b1;
    #200 aa[2:0]=3'b111;
    #200 bb[2:0]=3'b110;
    #200 aa[2:0]=3'b101;
    $stop;
    
  end

//  initial begin 
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end
  
endmodule


