module CSR_Latch(input S_bar, R_bar, CLK, output Q, Q_bar);

  wire setw, resetw;
  nand #7 G2(Q, setw, Q_bar),   G3(Q_bar, resetw, Q);
  or   #7 G4(setw, CLK, S_bar), G5(resetw, CLK, R_bar);
endmodule

module HighCLK_DLatch(input D, CLK, output Q, Q_bar);

  wire set, reset, CLK_bar;
  wire D_bar;
  
  not  #7 G1(CLK_bar, CLK);
  not  #7 G2(D_bar, D);
  nand #7 G3(Q, set, Q_bar), G4(Q_bar, reset, Q);
  or   #7 G5(set, CLK_bar, D_bar), G6(reset, CLK_bar, D);
endmodule
    
module LowReset_HighCLK_DLatch(input D, CLK, R, output Q, Q_bar);
  
  wire D_in;  
  and #7 G7(D_in, D, R);
  HighCLK_DLatch latch1(D_in, CLK, Q, Q_bar);
endmodule
        
module DFF(input D, CLK, RST, output Q, Q_bar);
    
    wire CLK_bar;
    wire D_in;
    wire RST_bar;
    wire D1, D1_bar;

    not #7 G0(CLK_bar, CLK);
    not #7 G1(RST_bar, RST);
    and #7 G2(D_in, D, RST_bar);


    HighCLK_DLatch latch1(D_in, CLK, D1, D1_bar);
    HighCLK_DLatch latch2(D1, CLK_bar, Q, Q_bar);
endmodule

module Register8bit(input [7:0] I, input RST, CLK, output [7:0] Q);

    wire [7:0] Q_bar;

    LowReset_HighCLK_DLatch G1(I[0], CLK, RST, Q[0], Q_bar[0]);
    LowReset_HighCLK_DLatch G2(I[1], CLK, RST, Q[1], Q_bar[1]);
    LowReset_HighCLK_DLatch G3(I[2], CLK, RST, Q[2], Q_bar[2]);
    LowReset_HighCLK_DLatch G4(I[3], CLK, RST, Q[3], Q_bar[3]);
    LowReset_HighCLK_DLatch G5(I[4], CLK, RST, Q[4], Q_bar[4]);
    LowReset_HighCLK_DLatch G6(I[5], CLK, RST, Q[5], Q_bar[5]);
    LowReset_HighCLK_DLatch G7(I[6], CLK, RST, Q[6], Q_bar[6]);
    LowReset_HighCLK_DLatch G8(I[7], CLK, RST, Q[7], Q_bar[7]);
endmodule

module Register8bitDFF(input [7:0] I, input RST, CLK, output [7:0] Q);

  wire [7:0] Q_bar;
  
  DFF G1(I[0], CLK, RST, Q[0], Q_bar[0]);
  DFF G2(I[1], CLK, RST, Q[1], Q_bar[1]);
  DFF G3(I[2], CLK, RST, Q[2], Q_bar[2]);
  DFF G4(I[3], CLK, RST, Q[3], Q_bar[3]);
  DFF G5(I[4], CLK, RST, Q[4], Q_bar[4]);
  DFF G6(I[5], CLK, RST, Q[5], Q_bar[5]);
  DFF G7(I[6], CLK, RST, Q[6], Q_bar[6]);
  DFF G8(I[7], CLK, RST, Q[7], Q_bar[7]);
endmodule

module Sequence_Adder (input [7:0]A, input RST, CLK, output [7:0]Q);

  wire [7:0] S;
  wire [7:0] Q_Temp;
  
  assign #296 S = A + Q_Temp;
  assign Q = Q_Temp;

  Register8bit Reg1(S, RST, CLK, Q_Temp);
endmodule


module Sequence_Adder_DFF (input [7:0]A, input RST, CLK, output [7:0]Q);
  
  wire [7:0] S;
  wire [7:0] Q_Temp;
  
  assign #296 S = A + Q_Temp;
  assign Q = Q_Temp;
  
  Register8bitDFF Reg1(S, RST, CLK, Q_Temp);
endmodule