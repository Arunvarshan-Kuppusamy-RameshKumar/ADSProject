module IDBarrier(
  input         clock,
  input         reset,
  input         io_flush,
  input  [4:0]  io_inUOP,
  input  [4:0]  io_inRD,
  input  [4:0]  io_inRS1,
  input  [4:0]  io_inRS2,
  input  [31:0] io_inOperandA,
  input  [31:0] io_inOperandB,
  input         io_inXcptInvalid,
  input  [31:0] io_inPC,
  input  [31:0] io_inImmI,
  input  [31:0] io_inImmB,
  input  [31:0] io_inImmJ,
  input         io_inPredictTaken,
  input  [31:0] io_inPredictedTarget,
  output [4:0]  io_outUOP,
  output [4:0]  io_outRD,
  output [4:0]  io_outRS1,
  output [4:0]  io_outRS2,
  output [31:0] io_outOperandA,
  output [31:0] io_outOperandB,
  output        io_outXcptInvalid,
  output [31:0] io_outPC,
  output [31:0] io_outImmI,
  output [31:0] io_outImmB,
  output [31:0] io_outImmJ,
  output        io_outPredictTaken,
  output [31:0] io_outPredictedTarget
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_10;
  reg [31:0] _RAND_11;
  reg [31:0] _RAND_12;
`endif // RANDOMIZE_REG_INIT
  reg [4:0] uopReg; // @[IDbarrier.scala 75:31]
  reg [4:0] rdReg; // @[IDbarrier.scala 76:31]
  reg [4:0] rs1Reg; // @[IDbarrier.scala 77:31]
  reg [4:0] rs2Reg; // @[IDbarrier.scala 78:31]
  reg [31:0] operandAReg; // @[IDbarrier.scala 79:31]
  reg [31:0] operandBReg; // @[IDbarrier.scala 80:31]
  reg  xcptInvalidReg; // @[IDbarrier.scala 81:31]
  reg [31:0] pcReg; // @[IDbarrier.scala 82:31]
  reg [31:0] immIReg; // @[IDbarrier.scala 84:31]
  reg [31:0] immBReg; // @[IDbarrier.scala 85:31]
  reg [31:0] immJReg; // @[IDbarrier.scala 86:31]
  reg  predictTakenReg; // @[IDbarrier.scala 87:32]
  reg [31:0] predictedTargetReg; // @[IDbarrier.scala 88:35]
  assign io_outUOP = uopReg; // @[IDbarrier.scala 124:21]
  assign io_outRD = rdReg; // @[IDbarrier.scala 125:21]
  assign io_outRS1 = rs1Reg; // @[IDbarrier.scala 126:21]
  assign io_outRS2 = rs2Reg; // @[IDbarrier.scala 127:21]
  assign io_outOperandA = operandAReg; // @[IDbarrier.scala 129:21]
  assign io_outOperandB = operandBReg; // @[IDbarrier.scala 130:21]
  assign io_outXcptInvalid = xcptInvalidReg; // @[IDbarrier.scala 131:21]
  assign io_outPC = pcReg; // @[IDbarrier.scala 132:21]
  assign io_outImmI = immIReg; // @[IDbarrier.scala 135:21]
  assign io_outImmB = immBReg; // @[IDbarrier.scala 136:21]
  assign io_outImmJ = immJReg; // @[IDbarrier.scala 137:21]
  assign io_outPredictTaken = predictTakenReg; // @[IDbarrier.scala 138:22]
  assign io_outPredictedTarget = predictedTargetReg; // @[IDbarrier.scala 139:25]
  always @(posedge clock) begin
    if (reset) begin // @[IDbarrier.scala 75:31]
      uopReg <= 5'h0; // @[IDbarrier.scala 75:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      uopReg <= 5'h0; // @[IDbarrier.scala 92:20]
    end else begin
      uopReg <= io_inUOP; // @[IDbarrier.scala 107:20]
    end
    if (reset) begin // @[IDbarrier.scala 76:31]
      rdReg <= 5'h0; // @[IDbarrier.scala 76:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      rdReg <= 5'h0; // @[IDbarrier.scala 93:20]
    end else begin
      rdReg <= io_inRD; // @[IDbarrier.scala 108:20]
    end
    if (reset) begin // @[IDbarrier.scala 77:31]
      rs1Reg <= 5'h0; // @[IDbarrier.scala 77:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      rs1Reg <= 5'h0; // @[IDbarrier.scala 94:20]
    end else begin
      rs1Reg <= io_inRS1; // @[IDbarrier.scala 109:20]
    end
    if (reset) begin // @[IDbarrier.scala 78:31]
      rs2Reg <= 5'h0; // @[IDbarrier.scala 78:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      rs2Reg <= 5'h0; // @[IDbarrier.scala 95:20]
    end else begin
      rs2Reg <= io_inRS2; // @[IDbarrier.scala 110:20]
    end
    if (reset) begin // @[IDbarrier.scala 79:31]
      operandAReg <= 32'h0; // @[IDbarrier.scala 79:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      operandAReg <= 32'h0; // @[IDbarrier.scala 96:20]
    end else begin
      operandAReg <= io_inOperandA; // @[IDbarrier.scala 111:20]
    end
    if (reset) begin // @[IDbarrier.scala 80:31]
      operandBReg <= 32'h0; // @[IDbarrier.scala 80:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      operandBReg <= 32'h0; // @[IDbarrier.scala 97:20]
    end else begin
      operandBReg <= io_inOperandB; // @[IDbarrier.scala 112:20]
    end
    if (reset) begin // @[IDbarrier.scala 81:31]
      xcptInvalidReg <= 1'h0; // @[IDbarrier.scala 81:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      xcptInvalidReg <= 1'h0; // @[IDbarrier.scala 98:20]
    end else begin
      xcptInvalidReg <= io_inXcptInvalid; // @[IDbarrier.scala 113:20]
    end
    if (reset) begin // @[IDbarrier.scala 82:31]
      pcReg <= 32'h0; // @[IDbarrier.scala 82:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      pcReg <= 32'h0; // @[IDbarrier.scala 99:20]
    end else begin
      pcReg <= io_inPC; // @[IDbarrier.scala 114:20]
    end
    if (reset) begin // @[IDbarrier.scala 84:31]
      immIReg <= 32'h0; // @[IDbarrier.scala 84:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      immIReg <= 32'h0; // @[IDbarrier.scala 101:20]
    end else begin
      immIReg <= io_inImmI; // @[IDbarrier.scala 116:20]
    end
    if (reset) begin // @[IDbarrier.scala 85:31]
      immBReg <= 32'h0; // @[IDbarrier.scala 85:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      immBReg <= 32'h0; // @[IDbarrier.scala 102:20]
    end else begin
      immBReg <= io_inImmB; // @[IDbarrier.scala 117:20]
    end
    if (reset) begin // @[IDbarrier.scala 86:31]
      immJReg <= 32'h0; // @[IDbarrier.scala 86:31]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      immJReg <= 32'h0; // @[IDbarrier.scala 103:20]
    end else begin
      immJReg <= io_inImmJ; // @[IDbarrier.scala 118:20]
    end
    if (reset) begin // @[IDbarrier.scala 87:32]
      predictTakenReg <= 1'h0; // @[IDbarrier.scala 87:32]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      predictTakenReg <= 1'h0; // @[IDbarrier.scala 104:21]
    end else begin
      predictTakenReg <= io_inPredictTaken; // @[IDbarrier.scala 119:21]
    end
    if (reset) begin // @[IDbarrier.scala 88:35]
      predictedTargetReg <= 32'h0; // @[IDbarrier.scala 88:35]
    end else if (io_flush) begin // @[IDbarrier.scala 91:18]
      predictedTargetReg <= 32'h0; // @[IDbarrier.scala 105:24]
    end else begin
      predictedTargetReg <= io_inPredictedTarget; // @[IDbarrier.scala 120:24]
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
  rs1Reg = _RAND_2[4:0];
  _RAND_3 = {1{`RANDOM}};
  rs2Reg = _RAND_3[4:0];
  _RAND_4 = {1{`RANDOM}};
  operandAReg = _RAND_4[31:0];
  _RAND_5 = {1{`RANDOM}};
  operandBReg = _RAND_5[31:0];
  _RAND_6 = {1{`RANDOM}};
  xcptInvalidReg = _RAND_6[0:0];
  _RAND_7 = {1{`RANDOM}};
  pcReg = _RAND_7[31:0];
  _RAND_8 = {1{`RANDOM}};
  immIReg = _RAND_8[31:0];
  _RAND_9 = {1{`RANDOM}};
  immBReg = _RAND_9[31:0];
  _RAND_10 = {1{`RANDOM}};
  immJReg = _RAND_10[31:0];
  _RAND_11 = {1{`RANDOM}};
  predictTakenReg = _RAND_11[0:0];
  _RAND_12 = {1{`RANDOM}};
  predictedTargetReg = _RAND_12[31:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
