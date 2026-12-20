module _5TB();

  logic [4:0] aa, bb;
  logic Cin;
  wire [4:0] cc;
  wire Cout;


  _5BitFullAdder C1 (aa[4:0], bb[4:0], Cin, cc[4:0], Cout);

  initial begin
    #300 aa[4:0] = 5'b11010;
         bb[4:0] = 5'b01001;
    Cin = 1'b0;
    #300 aa[4:0] = 5'b11001;
    #300 aa[4:0] = 5'b10001;
    #300 bb[4:0] = 5'b00001;
    #300 aa[4:0] = 5'b01001;
    Cin = 1'b1;
    #300 aa[4:0] = 5'b01101;
    #300 aa[4:0] = 5'b01001;
    #300 bb[4:0] = 5'b10000;
    $stop;

  end

//  initial begin 
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end

endmodule


