


module specialcomparator (input [3:0] in, input [3:0] count, input clk, rst, output logic EL);
    always @(posedge clk or posedge rst) begin
        if(rst)
            EL <= 1'bX;
        else
          EL <= (count < in) ? 1'b1 : 1'b0;
      
    end
endmodule

module counter (input clk, input rst, input counter_en, output logic [3:0] count);
    always @(posedge clk or posedge rst) begin
        if (rst)
            count <= 4'd0;
        else if (counter_en)
            count <= count + 1;
    end
endmodule

module sequential_adder (input [15:0] a, input clk, rst, en, output logic [15:0] sum);
    always @(posedge clk or posedge rst) begin
        if (rst)
            sum <= 16'd0;
        else if (en)
            sum <= sum + a;
    end
endmodule

module register (input [15:0] a, input clk, rst, en, output logic [15:0] q);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 16'd0;
        else if (en)
            q <= a;
    end
endmodule

module ROM (
    input logic rst,
    input logic clk,
    input logic en,
    input logic [3:0] address,
    output logic [15:0] rom_out
);
    (*rom_style = "block"*) logic [15:0] rom [15:0];

    initial begin
        rom[0]  = 16'd0;
        rom[1]  = 16'd1;   
        rom[2]  = 16'd2;   
        rom[3]  = 16'd3;   
        rom[4]  = 16'd4;    
        rom[5]  = 16'd5;     
        rom[6]  = 16'd6;    
        rom[7]  = 16'd7;     
        rom[8]  = 16'd8;     
        rom[9]  = 16'd9;     
        rom[10] = 16'd10;     
        rom[11] = 16'd11;     
        rom[12] = 16'd12;     
        rom[13] = 16'd13;     
        rom[14] = 16'd14;     
        rom[15] = 16'd15;     
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            rom_out <= 16'd0;
        else if (en)
            rom_out <= rom[address];
    end
endmodule

module FSM (
    input clk, start, EL,
    output logic rst, counter_en, reg_en, adder_en, rom_en
);
    typedef enum logic [2:0] {
        IDLE,
        INIT, 
        COUNTING,
        CROSSROAD,
        LOADING,  
        ADDING, 
        DONE    
    } state_t;

    state_t state = IDLE, next_state;

    always @(posedge clk or posedge start) begin
        rst = 0;
        counter_en = 0;
        reg_en = 0;
        adder_en = 0;
        rom_en = 0;

        next_state = state;

        case (state)
            IDLE: begin
                if (start)
                    next_state = INIT;
            end

            INIT: begin
                rst = 1;
                next_state = COUNTING;
            end

            COUNTING: begin
                counter_en = 1;
                next_state = CROSSROAD;
            end

            CROSSROAD: begin
                if (EL)
                    next_state = LOADING;
                else if (~EL)
                    next_state = DONE;
            end

            LOADING: begin
                rom_en = 1;
                next_state = ADDING;
            end

            ADDING: begin
                adder_en = 1;
                next_state = COUNTING;
            end

            DONE: begin
                reg_en = 1;
                next_state = IDLE;
            end
        endcase

        state <= next_state;
    end
endmodule

module Sum (
    input [3:0] in,
    input clk, start,
    output logic [15:0] final_sum
);
    wire [3:0] count;
    wire EL;
    wire [15:0] rom_out;
    wire [15:0] sum;
    logic rst, counter_en, reg_en, adder_en, rom_en;

    specialcomparator P1(in, count, clk, rst, EL);
    counter P2(clk, rst, counter_en, count);
    ROM P3(rst, clk, rom_en, count, rom_out);
    sequential_adder P4(rom_out, clk, rst, adder_en, sum);
    register P5(sum, clk, rst, reg_en, final_sum);
    FSM P6(clk, start, EL, rst, counter_en, reg_en, adder_en, rom_en);

endmodule

