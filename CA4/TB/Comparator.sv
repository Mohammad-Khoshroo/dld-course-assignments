`timescale 1ns/1ps

module specialcomparator_tb();

    logic [3:0] a;
    logic [3:0] b;
    logic clk;
    logic EL;

    specialcomparator uut (
        .a(a),
        .b(b),
        .clk(clk),
        .EL(EL)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        a = 4'd0;
        b = 4'd0;

        #10;
        a = 4'd3;
        b = 4'd5;
        #10;
        #10;
        a = 4'd7;
        b = 4'd7;
        #10;
      
        #10;
        a = 4'd9;
        b = 4'd2;
        #10;
       
        #10;
        a = 4'd15;
        b = 4'd14;
        #10;
       
        #10;
        a = 4'd0;
        b = 4'd15;
        #10;

      	b= 4'd10;
        #10;

        repeat(20) #10 a = a + 1;  
    $finish;
    
    end
    
endmodule
