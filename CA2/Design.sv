module Maj(input A, B, C, output W);
  
    assign #34 W = (A&B)|(B&C)|(C&A);
          // W = At least 2 One in input;

endmodule
module Odd3(input A, B, C, output W);
  
    assign #37  W = A ^ B ^ C;
           //   W = A XOR B XOR C;
                
endmodule

module _1BitFullAdder(input A0, B0, Cin, output W0, Cout);
  
    Odd3 Bit_Zero(A0, B0, Cin, W0);
    Maj Bit_One(A0, B0, Cin, Cout);
  
endmodule

module _2BitFullAdder(
                      input [1:0] A, B,
                      input Cin,
                      output [1:0] C,
                      output Cout);
    
    wire cell1Cout_2;

    _1BitFullAdder cell1(A[0], B[0], Cin, C[0], cell1Cout_2);
    _1BitFullAdder cell2(A[1], B[1], cell1Cout_2, C[1], Cout);

endmodule

module _3BitFullAdder(
                      input [2:0] A, B,
                      input Cin,
                      output [2:0] C,
                      output Cout);
    
    wire cell1Cout_3;

    _2BitFullAdder cell1(A[1:0], B[1:0], Cin, C[1:0], cell1Cout_3);
    _1BitFullAdder cell2(A[2], B[2], cell1Cout_3, C[2], Cout);
    
endmodule

module _4BitFullAdder(
                      input [3:0] A, B,
                      input Cin,
                      output [3:0] C,
                      output Cout); 

    wire cell1Cout_4;
    _2BitFullAdder cell1(A[1:0], B[1:0], Cin, C[1:0], cell1Cout_4);
    _2BitFullAdder cell2(A[3:2], B[3:2], cell1Cout_4, C[3:2], Cout);

endmodule

module _5BitFullAdder(
                  input [4:0] A, B,
                  input Cin,
                  output [4:0] C,
                  output Cout);

    wire cell1Cout_5;

    _3BitFullAdder cell1(A[2:0], B[2:0], Cin, C[2:0], cell1Cout_5);
    _2BitFullAdder cell2(A[4:3], B[4:3], cell1Cout_5, C[4:3], Cout);

endmodule

// Elements Design
module OnesCounter63_full(
                     input  [47:0] A,
                     input  [7:0]  B,
                     input  [3:0]  C,
                     input  [1:0]  D,
                     input  E,
  output [5:0]  S);

    wire [31:0] level1_output;
    _1BitFullAdder fa1_cell00 (A[00], A[01], A[02], level1_output[00], level1_output[01]);
    _1BitFullAdder fa1_cell01 (A[03], A[04], A[05], level1_output[02], level1_output[03]);
    _1BitFullAdder fa1_cell02 (A[06], A[07], A[08], level1_output[04], level1_output[05]);
    _1BitFullAdder fa1_cell03 (A[09], A[10], A[11], level1_output[06], level1_output[07]);
    _1BitFullAdder fa1_cell04 (A[12], A[13], A[14], level1_output[08], level1_output[09]);
    _1BitFullAdder fa1_cell05 (A[15], A[16], A[17], level1_output[10], level1_output[11]);
    _1BitFullAdder fa1_cell06 (A[18], A[19], A[20], level1_output[12], level1_output[13]);
    _1BitFullAdder fa1_cell07 (A[21], A[22], A[23], level1_output[14], level1_output[15]);
    _1BitFullAdder fa1_cell08 (A[24], A[25], A[26], level1_output[16], level1_output[17]);
    _1BitFullAdder fa1_cell09 (A[27], A[28], A[29], level1_output[18], level1_output[19]);
    _1BitFullAdder fa1_cell10 (A[30], A[31], A[32], level1_output[20], level1_output[21]);
    _1BitFullAdder fa1_cell11 (A[33], A[34], A[35], level1_output[22], level1_output[23]);
    _1BitFullAdder fa1_cell12 (A[36], A[37], A[38], level1_output[24], level1_output[25]);
    _1BitFullAdder fa1_cell13 (A[39], A[40], A[41], level1_output[26], level1_output[27]);
    _1BitFullAdder fa1_cell14 (A[42], A[43], A[44], level1_output[28], level1_output[29]);
    _1BitFullAdder fa1_cell15 (A[45], A[46], A[47], level1_output[30], level1_output[31]);

    wire [23:0] level2_output;
    _2BitFullAdder fa2_cell00 (level1_output[1:0],   level1_output[3:2],   B[0] , level2_output[1:0],   level2_output[2]);
    _2BitFullAdder fa2_cell01 (level1_output[5:4],   level1_output[7:6],   B[1] , level2_output[4:3],   level2_output[5]);
    _2BitFullAdder fa2_cell02 (level1_output[9:8],   level1_output[11:10], B[2] , level2_output[7:6],   level2_output[8]);
    _2BitFullAdder fa2_cell03 (level1_output[13:12], level1_output[15:14], B[3] , level2_output[10:9],  level2_output[11]);
    _2BitFullAdder fa2_cell04 (level1_output[17:16], level1_output[19:18], B[4] , level2_output[13:12], level2_output[14]);
    _2BitFullAdder fa2_cell05 (level1_output[21:20], level1_output[23:22], B[5] , level2_output[16:15], level2_output[17]);
    _2BitFullAdder fa2_cell06 (level1_output[25:24], level1_output[27:26], B[6] , level2_output[19:18], level2_output[20]);
    _2BitFullAdder fa2_cell07 (level1_output[29:28], level1_output[31:30], B[7] , level2_output[22:21], level2_output[23]);

    wire [15:0] level3_output;
    _3BitFullAdder fa3_cell00 (level2_output[2:0],   level2_output[5:3],   C[0], level3_output[2:0],   level3_output[3]);
    _3BitFullAdder fa3_cell01 (level2_output[8:6],   level2_output[11:9],  C[1], level3_output[6:4],   level3_output[7]);
    _3BitFullAdder fa3_cell02 (level2_output[14:12], level2_output[17:15], C[2], level3_output[10:8],  level3_output[11]);
    _3BitFullAdder fa3_cell03 (level2_output[20:18], level2_output[23:21], C[3], level3_output[14:12], level3_output[15]);

    wire [9:0] level4_output;
    _4BitFullAdder fa4_cell00 (level3_output[3:0],  level3_output[7:4],   D[0], level4_output[3:0], level4_output[4]);
    _4BitFullAdder fa4_cell01 (level3_output[11:8], level3_output[15:12], D[1], level4_output[8:5], level4_output[9]);

  _5BitFullAdder fa5_cell00 (level4_output[4:0], level4_output[9:5], E, S[4:0], S[5]);

endmodule

// Hierarchical Design 
module OnesCounter63(input [62:0] A, output [5:0] W);

    wire [9:0] level4_output;

    OnesCounter31 cell1(A[30:0],  level4_output[4:0]);
    OnesCounter31 cell2(A[61:31], level4_output[9:5]);
    _5BitFullAdder cell3(level4_output[4:0], level4_output[9:5], A[62], W[4:0], W[5]);

endmodule
module OnesCounter31(input [30:0] A, output [4:0] W);

    wire [7:0] level3_output;

    OnesCounter15 cell1(A[14:0],  level3_output[3:0]);
    OnesCounter15 cell2(A[29:15], level3_output[7:4]);
    _4BitFullAdder cell3(level3_output[3:0], level3_output[7:4], A[30], W[3:0], W[4]);

endmodule
module OnesCounter15(input [14:0] A, output [3:0] W);

    wire [5:0] level2_output;

    OnesCounter7 cell1(A[6:0], level2_output[2:0]);
    OnesCounter7 cell2(A[13:7], level2_output[5:3]);
    _3BitFullAdder cell3(level2_output[2:0], level2_output[5:3], A[14], W[2:0], W[3]);

endmodule
module OnesCounter7(input [6:0] A, output [2:0] W);

    wire [3:0] level1_output;

    _1BitFullAdder cell1(A[00], A[01], A[02], level1_output[00], level1_output[01]);
    _1BitFullAdder cell2(A[03], A[04], A[05], level1_output[02], level1_output[03]);
    _2BitFullAdder cell3(level1_output[1:0],  level1_output[3:2], A[6] , W[1:0], W[2]);

endmodule