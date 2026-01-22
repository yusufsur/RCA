//////////////////////////////////////////////////////////////////////////////////
// Engineer: Yusuf SUR
// Engineer: yusuf.sur@sabanciuniv.edu
//////////////////////////////////////////////////////////////////////////////////
module rca_pipe
import rca_pkg:
       :
         *;
  (
    input                  clk_i,
    input                  rst_ni,
    input       [XLen-1:0] src1_i, // source - 1
    input       [XLen-1:0] src2_i, // source - 2
    input                  sel_i, // when sel_i == 0, operation is addition, otherwise subtraction (it equals carry_i)
    output      [XLen-1:0] result_o,
    output                 carry_o, // carry output
    output                 overflow_o
  );

  logic [XLen/8-1:0]        a             [0:PipeNum-1];
  logic [XLen/8-1:0]        b             [0:PipeNum-1];
  logic [XLen/8-1:0]        sum_wire      [0:PipeNum-1];
  logic                     carry_wire    [0:PipeNum];
  logic                     overflow_wire [0:PipeNum-1];


  logic [XLen/8-1:0]        a_reg         [1:PipeNum-1];
  logic [XLen/8-1:0]        b_reg         [1:PipeNum-1];

  logic [  (XLen/8)-1:0]    result_pipe_0;
  logic [2*(XLen/8)-1:0]    result_pipe_1;
  logic [3*(XLen/8)-1:0]    result_pipe_2;
  logic [4*(XLen/8)-1:0]    result_pipe_3;
  logic [5*(XLen/8)-1:0]    result_pipe_4;
  logic [6*(XLen/8)-1:0]    result_pipe_5;
  logic [7*(XLen/8)-1:0]    result_pipe_6;
  logic [8*(XLen/8)-1:0]    result_pipe_7;

  logic                     carry_pipe    [0:PipeNum-2];


  assign carry_wire[0] = sel_i;

  assign a[0] = src1_i[XLen/8-1:0];
  assign b[0] = src2_i[XLen/8-1:0]; //^ {(XLen/8){sel_i}};

  genvar i;
  generate
    for(i = 0; i < PipeNum; i++)
    begin : rca_connect
      rca_16bit inst_rca_16bit (
                  .src1_i(a[i]),
                  .src2_i(b[i]),
                  .carry_i((i == 0) ? carry_wire[0] : carry_pipe[i-1]),
                  .result_o(sum_wire[i]),
                  .carry_o(carry_wire[i+1])
                  //.overflow_o(overflow_wire[i])
                );
    end
  endgenerate


  always_ff @(posedge clk_i)
  begin
    if(!rst_ni)
    begin
      for(int t = 1; t < PipeNum; t++)
      begin : reset_abreg
        a_reg[t] <= 0;
        b_reg[t] <= 0;
      end
    end
    else
    begin
      for(int t = 1; t < PipeNum; t++)
      begin : assign_abreg
        a_reg[t] <= src1_i[16*t +: 16];
        b_reg[t] <= src2_i[16*t +: 16] ^ {16{sel_i}};
      end
    end
  end

  genvar j;
  generate
    for(j = 1; j < PipeNum; j++)
    begin : stage_inputs
      assign a[j] = a_reg[j];
      assign b[j] = b_reg[j];
    end
  endgenerate


  always_ff @(posedge clk_i)
  begin
    if(!rst_ni)
    begin
      result_pipe_0 <= 0;
      result_pipe_1 <= 0;
      result_pipe_2 <= 0;
      result_pipe_3 <= 0;
      result_pipe_4 <= 0;
      result_pipe_5 <= 0;
      result_pipe_6 <= 0;
      for (int i = 0; i < PipeNum-1; i++)
      begin
        carry_pipe[i] <= 0;
      end
    end
    else
    begin
      result_pipe_0 <= sum_wire[0];
      result_pipe_1 <= {sum_wire[1], result_pipe_0};
      result_pipe_2 <= {sum_wire[2], result_pipe_1};
      result_pipe_3 <= {sum_wire[3], result_pipe_2};
      result_pipe_4 <= {sum_wire[4], result_pipe_3};
      result_pipe_5 <= {sum_wire[5], result_pipe_4};
      result_pipe_6 <= {sum_wire[6], result_pipe_5};
      result_pipe_7 <= {sum_wire[7], result_pipe_6};
      for (int i = 0; i < PipeNum-1; i++)
      begin
        carry_pipe[i] <= carry_wire[i+1];
      end
    end
  end

  assign result_o   = result_pipe_7;
  assign carry_o    = carry_pipe[PipeNum-2];

  assign overflow_o = carry_wire[8] ^ carry_wire[7];

endmodule


/* verilator lint_on UNOPTFLAT */
