module abs(input [15:0] I, output [15:0] J);

    assign J = I[15] ? (~I + 1) : I;

endmodule

module subtract( input [15:0] A, B, output [15:0] C);

    assign C = A - B;

endmodule

module shiftRegister(input clk, rst, iz0, ld, lshift, cin,
                     input [15:0] I,
                     output logic co,
                     output logic [15:0] Q);
           assign co = Q[15];  


 always @(posedge clk or posedge rst) begin
        if (rst|| iz0) begin
            Q <= 0;
        end

        else if (ld) begin
            Q <= I;
        end

        else if (lshift) begin
            Q <= {Q[14:0], cin};
        end
    end    

endmodule


module dataPath (input iz, ldR, ldB, ldA, lshiftQ,lshiftR, clk, rst,
                 input [15:0] Dividend, Divisor,
                 output [15:0] Remainder, Quotient,
                 output sb,err);

    wire [15:0] A, B;
    wire regQco, regRco, regBco, regQcin;

    logic [15:0] R, Q, subout;
    logic [15:0] Breg;

    abs abs1 (Dividend, A);
    abs abs2 (Divisor, B);

    assign sb = subout[15];

    assign regQcin = ldR;
    shiftRegister regB (clk, rst, iz, ldB, 1'b0, 1'b0, B, regBco, Breg);
    shiftRegister regQ (clk, rst, iz, ldA, lshiftQ, regQcin, A, regQco, Q);
    shiftRegister regR (clk, rst, iz, ldR, lshiftR, regQco, subout, regRco, R);


    wire [15:0] X;

    assign X = {R[14:0],Q[15]};
    subtract sub1 (X, Breg, subout);

    assign Remainder = R;
    assign Quotient = Q;
    
    assign err = ~|Divisor;

endmodule

module upcounter(input clk, rst, iz0, en, output logic [3:0]N, output co);
    always @(posedge clk or posedge rst) begin
        if (rst || iz0)
            N <= 0;
        else if(en)
            N <= N + 1;
            
    end

    assign co = &N;

endmodule

module FSM  (input sb, clk, start, rst, err,
             output logic izR, ldB, ldA, ldR, lshiftQ, lshiftR, ready);
    
    logic iz0;
    logic cnt_en;
    wire co;
    logic [3:0] count;

    upcounter cnt1(clk, rst, iz0, cnt_en, count, co);

    typedef enum logic [1:0] {IDLE, STARTING, LOADING, DIVIDING} state_t;

    state_t present_state, next_state;

    always @(posedge clk)begin
            present_state <= next_state;
    end

    always @(*) begin
        izR = 0;ldR = 0;ldB = 0;ldA = 0;lshiftQ = 0;lshiftR = 0;ready = 0;iz0 = 0;cnt_en = 0;ready = 0;
        next_state = IDLE;
        case(present_state)
            IDLE: begin
                ready = 1;
                if (start)
                    next_state = STARTING;
                else
                    next_state = IDLE; 
            end
            STARTING:begin 
                iz0 = 1;
                izR = 1;
                if (start)
                    next_state = STARTING;
                else
                    next_state = LOADING;
            end
            LOADING: begin
                ldB = 1;
                ldA = 1;
                if (~err)
                    next_state = DIVIDING;
                else 
                    next_state = IDLE;
            end
            DIVIDING:begin
                if (sb)
                    lshiftR = 1;
                else 
                    ldR = 1;
                lshiftQ = 1;
                cnt_en = 1;
                if (co)begin
                    next_state = IDLE;
                    iz0 = 1;
                end
                else
                    next_state = DIVIDING;
            end
            default: next_state = IDLE;
        endcase
    end

endmodule


module sequential_divider (
    input clk, start, rst,
    input [15:0] Dividend, Divisor,
    output [15:0] Quotient, Remainder,
    output ready
);

    logic sb, izR, ldB, ldA, ldR, lshiftR,lshiftQ, err;

    FSM controller (
        .sb(sb),
        .clk(clk),
        .start(start),
        .rst(rst),
        .izR(izR),
        .ldB(ldB),
        .ldA(ldA),
        .ldR(ldR),
        .lshiftQ(lshiftQ),
        .lshiftR(lshiftR),
        .ready(ready),
        .err(err)
    );

    dataPath datapath (
        .iz(izR),
        .ldR(ldR),
        .ldB(ldB),
        .ldA(ldA),
        .lshiftQ(lshiftQ),
        .lshiftR(lshiftR),
        .clk(clk),
        .rst(rst),
        .Dividend(Dividend),
        .Divisor(Divisor),
        .Remainder(Remainder),
        .Quotient(Quotient),
        .sb(sb),
        .err(err)
    );

endmodule

module counter(input clk, rst, iz0, en, output logic [1:0]N, output co);
    always @(posedge clk or posedge rst) begin
        if (rst || iz0)
            N <= 0;
        else if(en)
            N <= N + 1;
            
    end

    assign co = &N;

endmodule


//////////////////// Wrapper input

module decoder_2to4 (
    input en,
    input [1:0] I,
    output logic [3:0] W);

  always @ (*) begin
        if(en)
        case(I)
            2'b00: W = 4'b0001;
            2'b01: W = 4'b0010;
            2'b10: W = 4'b0100;
            2'b11: W = 4'b1000;
            default: W = 4'b0000;
        endcase
        else 
            W = 4'b0000;
    end

endmodule

module inWrapper_FSM (
    input clk,
    input rst,
    input startData,
    input ReadyForInput,
    input co,
    output logic dcden,
    output logic ReadyToAccept,
    output logic en,iz,
    output logic start
);
  typedef enum logic [2:0] {
        IDLE,
        WAITE_RECEIVE,
        RECEIVE,
    	CROSS,
        WAITE_SEND
    } state_t;

    state_t state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        ReadyToAccept = 0;
        en = 0; iz = 0;
        start = 0;
        dcden = 0;
        case (state)

            IDLE: begin
                ReadyToAccept = 1;
                iz = 1;
                next_state = WAITE_RECEIVE;
            end
            
            WAITE_RECEIVE: begin
                if (startData)
                    next_state = RECEIVE;
                else 
                    next_state = WAITE_RECEIVE;
            end

            RECEIVE: begin
                    next_state = CROSS;
					dcden = 1;
            end
          	
          	CROSS : begin
              en = 1;
              if (~co)
                	next_state = WAITE_RECEIVE;
              else 
                	next_state = WAITE_SEND;
            end
          
            WAITE_SEND: begin
              if(ReadyForInput)begin
                	start =1;
                    next_state = IDLE;
            end  
              else 
                    next_state = WAITE_SEND;
                
            end
            
        endcase
    end


endmodule

module Register (
    input clk, 
    input rst, 
    input en, 
    input [7:0] data_in, 
    output logic [7:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 8'b0;
        else if (en)
            data_out <= data_in;
    end
endmodule


module InputWrapper (
    input clk,
    input rst,
    input startData,
    input ReadyForInput,
    input [7:0] data_in,
    output logic ReadyToAccept,
    output logic start,
    output logic [15:0] A,B 
);
    
    inWrapper_FSM controller (
        .clk(clk),
        .rst(rst),
        .startData(startData),
        .ReadyForInput(ReadyForInput),
        .ReadyToAccept(ReadyToAccept),
        .co(co),
        .dcden(dcden),
        .iz(iz),
        .en(en),
        .start(start)
    );

    logic dcden;
    logic [1:0] N; 
    logic [3:0] W;
    logic co,iz,en;

    decoder_2to4 dcd1 (dcden,N,W);

    counter cnt1 (clk,rst,iz,en,N,co);
    Register reg1 (clk,rst,W[0],data_in,A[7:0]);
    Register reg2 (clk,rst,W[1],data_in,A[15:8]);
    Register reg3 (clk,rst,W[2],data_in,B[7:0]);
    Register reg4 (clk,rst,W[3],data_in,B[15:8]);



endmodule

//////////////////// Wrapper output

module MUX (
    input en,
    input [1:0] S,
    input [7:0] A1,A2,B1,B2,
    output logic [7:0] W);

  always @ (*) begin
        if(en)
        case(S)
            2'b00: W = A1;
            2'b01: W = A2;
            2'b10: W = B1;
            2'b11: W = B2;
            default: W = 4'bz;
        endcase
        else 
            W = 4'bz;
    end

endmodule

module Register16 (
    input clk, 
    input rst, 
    input en, 
    input [15:0] data_in, 
    output logic [15:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 15'b0;
        else if (en)
            data_out <= data_in;
    end
endmodule


module outWrapper_FSM (
    input clk,
    input rst,
    input receiveData,
    input ready,
    input co,
    output logic muxen,
    output logic ReadyForInput,
    output logic en,iz,regen,
    output logic outBuffFull
);
  typedef enum logic [1:0] {
        IDLE,
        SEND_SIGNAL,
        SEND_RESULT,
    	CROSS
    } state_t;

    state_t state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        outBuffFull = 0;
        en = 0; iz = 0;
        muxen = 0;
      
        case (state)

            IDLE: begin
                iz = 1;
              if (ready)
                next_state = SEND_SIGNAL;
                else
                next_state = IDLE;

            end
            
            SEND_SIGNAL: begin
                outBuffFull = 1;
              if (receiveData)
                next_state = SEND_RESULT;
                else 
                next_state = SEND_SIGNAL;

            end

            SEND_RESULT: begin
                next_state = CROSS;
                muxen = 1;
            end
          	
          	CROSS : begin
              en = 1;
              if (~co)
                	next_state = SEND_SIGNAL;
              else 
                begin
              		ReadyForInput = 1;
                  next_state = IDLE;
                end
              
                end

        endcase
    
    end

  always @(posedge rst or posedge ready) begin
    if (rst)begin
      	ReadyForInput <= 1;
        regen <= 0;
    end
    else if (ready)
        regen <= 1;
    end

endmodule


module OutputWrapper (
    input clk,
    input rst,
    input ready,
    input receiveData,
    input [15:0] R,Q,
    output [7:0] data_out,
    output logic ReadyForInput,
    output logic outBuffFull
);
    
  outWrapper_FSM controller (clk,rst,receiveData,ready,co,muxen,ReadyForInput,en,iz,regen,outBuffFull);

    logic dcden;
    logic [1:0] N;
    logic co,iz,en,muxen;
    logic regen;
    logic [15:0] A,B;
    
    MUX mux1 (muxen,N,A[7:0],A[15:8],B[7:0],B[15:8],data_out);
    counter cnt1 (clk,rst,iz,en,N,co);

    Register16 reg1 (clk,rst,regen,Q,A);
    Register16 reg2 (clk,rst,regen,R,B);



endmodule



module System (input clk,rst,startData,receiveData, input [7:0]Busin,output logic ReadyToAccept,outBuffFull,output logic [7:0]Busout);

    logic ready,start,ReadyForInput;
    logic [15:0] A,B,R,Q;

    OutputWrapper outrap1 (clk,rst,ready,receiveData,R,Q,Busout,ReadyForInput,outBuffFull);
    InputWrapper inrap1 (clk,rst,startData,ReadyForInput,Busin,ReadyToAccept,start,A,B);
    sequential_divider div1(clk,start,rst,A,B,Q,R,ready);

endmodule