module IDBarrier(
  input         clock,
  input         reset,
  input  [4:0]  io_inUOP,
  input  [4:0]  io_inRD,
  input  [31:0] io_inOperandA,
  input  [31:0] io_inOperandB,
  input         io_inXcptInvalid,
  input  [4:0]  io_inRS1,
  input  [4:0]  io_inRS2,
  output [4:0]  io_outRS1,
  output [4:0]  io_outRS2,
  output [4:0]  io_outUOP,
  output [4:0]  io_outRD,
  output [31:0] io_outOperandA,
  output [31:0] io_outOperandB,
  output        io_outXcptInvalid
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
`endif // RANDOMIZE_REG_INIT
  reg [4:0] uopReg; // @[IDbarrier.scala 61:31]
  reg [4:0] rdReg; // @[IDbarrier.scala 62:31]
  reg [31:0] operandAReg; // @[IDbarrier.scala 63:31]
  reg [31:0] operandBReg; // @[IDbarrier.scala 64:31]
  reg [4:0] rs1Reg; // @[IDbarrier.scala 65:23]
  reg [4:0] rs2Reg; // @[IDbarrier.scala 66:23]
  reg  xcptInvalidReg; // @[IDbarrier.scala 67:31]
  assign io_outRS1 = rs1Reg; // @[IDbarrier.scala 81:13]
  assign io_outRS2 = rs2Reg; // @[IDbarrier.scala 82:13]
  assign io_outUOP = uopReg; // @[IDbarrier.scala 77:21]
  assign io_outRD = rdReg; // @[IDbarrier.scala 78:21]
  assign io_outOperandA = operandAReg; // @[IDbarrier.scala 79:21]
  assign io_outOperandB = operandBReg; // @[IDbarrier.scala 80:21]
  assign io_outXcptInvalid = xcptInvalidReg; // @[IDbarrier.scala 83:21]
  always @(posedge clock) begin
    if (reset) begin // @[IDbarrier.scala 61:31]
      uopReg <= 5'h0; // @[IDbarrier.scala 61:31]
    end else begin
      uopReg <= io_inUOP; // @[IDbarrier.scala 69:18]
    end
    if (reset) begin // @[IDbarrier.scala 62:31]
      rdReg <= 5'h0; // @[IDbarrier.scala 62:31]
    end else begin
      rdReg <= io_inRD; // @[IDbarrier.scala 70:18]
    end
    if (reset) begin // @[IDbarrier.scala 63:31]
      operandAReg <= 32'h0; // @[IDbarrier.scala 63:31]
    end else begin
      operandAReg <= io_inOperandA; // @[IDbarrier.scala 71:18]
    end
    if (reset) begin // @[IDbarrier.scala 64:31]
      operandBReg <= 32'h0; // @[IDbarrier.scala 64:31]
    end else begin
      operandBReg <= io_inOperandB; // @[IDbarrier.scala 72:18]
    end
    if (reset) begin // @[IDbarrier.scala 65:23]
      rs1Reg <= 5'h0; // @[IDbarrier.scala 65:23]
    end else begin
      rs1Reg <= io_inRS1; // @[IDbarrier.scala 73:10]
    end
    if (reset) begin // @[IDbarrier.scala 66:23]
      rs2Reg <= 5'h0; // @[IDbarrier.scala 66:23]
    end else begin
      rs2Reg <= io_inRS2; // @[IDbarrier.scala 74:10]
    end
    if (reset) begin // @[IDbarrier.scala 67:31]
      xcptInvalidReg <= 1'h0; // @[IDbarrier.scala 67:31]
    end else begin
      xcptInvalidReg <= io_inXcptInvalid; // @[IDbarrier.scala 75:18]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  uopReg = _RAND_0[4:0];
  _RAND_1 = {1{`RANDOM}};
  rdReg = _RAND_1[4:0];
  _RAND_2 = {1{`RANDOM}};
  operandAReg = _RAND_2[31:0];
  _RAND_3 = {1{`RANDOM}};
  operandBReg = _RAND_3[31:0];
  _RAND_4 = {1{`RANDOM}};
  rs1Reg = _RAND_4[4:0];
  _RAND_5 = {1{`RANDOM}};
  rs2Reg = _RAND_5[4:0];
  _RAND_6 = {1{`RANDOM}};
  xcptInvalidReg = _RAND_6[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
