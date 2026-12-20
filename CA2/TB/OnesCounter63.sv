module OnesCounter63_full(
                     input  [47:0] A,
                     input  [7:0]  B,
                     input  [3:0]  C,
                     input  [1:0]  D,
                     input  E,
  output [5:0]  S);

endmodule

// Hierarchical Design 
module OnesCounter63(input [62:0] A, output [5:0] W);

endmodule

module _63TB();
 
  logic [62:0] aa;
  wire [5:0] ww1,ww2;
  
  OnesCounter63 cell1(aa,ww1);
  OnesCounter63_full cell2(
                           aa[47:0], 
                           aa[55:48], 
                           aa[59:56], 
                           aa[61:60], 
                           aa[62], 
                           ww2[5:0]);
  
     initial begin
        aa = 63'b0;      #500;
        aa = 63'b1;      #500;
        aa = 63'b11;     #500;
        aa = 63'h111;    #500;
        aa = 63'h11111;  #500;
        aa = 63'h111111; #500;
        //  34bit 1
        aa = 63'b1111111111111111111111111111111111; 
        //  35bit 1
        #500;
        aa = 63'b11111111111111111111111111111111111;
        #500;
       	aa = 0;
    end
  
//  initial begin 
//    $dumpfile("dump.vcd");
//    $dumpvars;
//  end
  
endmodule

