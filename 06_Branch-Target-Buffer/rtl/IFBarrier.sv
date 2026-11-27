module IFBarrier(
  input         clock,
  input         reset,
  input  [31:0] io_inInstr,
  input  [31:0] io_inPC,
  input         io_inPredictTaken,
  input  [31:0] io_inPredictedTarget,
  input         io_flush,
  output [31:0] io_outInstr,
  output [31:0] io_outPC,
  output        io_outPredictTaken,
  output [31:0] io_outPredictedTarget
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] instrReg; // @[IFbarrier.scala 19:25]
  reg [31:0] pcReg; // @[IFbarrier.scala 20:22]
  reg  predictTakenReg; // @[IFbarrier.scala 21:32]
  reg [31:0] predictedTargetReg; // @[IFbarrier.scala 22:35]
  assign io_outInstr = instrReg; // @[IFbarrier.scala 31:15]
  assign io_outPC = pcReg; // @[IFbarrier.scala 31:37]
  assign io_outPredictTaken = predictTakenReg; // @[IFbarrier.scala 32:22]
  assign io_outPredictedTarget = predictedTargetReg; // @[IFbarrier.scala 32:64]
  always @(posedge clock) begin
    if (reset) begin // @[IFbarrier.scala 19:25]
      instrReg <= 32'h0; // @[IFbarrier.scala 19:25]
    end else if (io_flush) begin // @[IFbarrier.scala 25:18]
      instrReg <= 32'h0; // @[IFbarrier.scala 26:14]
    end else begin
      instrReg <= io_inInstr; // @[IFbarrier.scala 28:14]
    end
    if (reset) begin // @[IFbarrier.scala 20:22]
      pcReg <= 32'h0; // @[IFbarrier.scala 20:22]
    end else if (io_flush) begin // @[IFbarrier.scala 25:18]
      pcReg <= 32'h0; // @[IFbarrier.scala 26:28]
    end else begin
      pcReg <= io_inPC; // @[IFbarrier.scala 28:35]
    end
    if (reset) begin // @[IFbarrier.scala 21:32]
      predictTakenReg <= 1'h0; // @[IFbarrier.scala 21:32]
    end else if (io_flush) begin // @[IFbarrier.scala 25:18]
      predictTakenReg <= 1'h0; // @[IFbarrier.scala 26:52]
    end else begin
      predictTakenReg <= io_inPredictTaken; // @[IFbarrier.scala 29:21]
    end
    if (reset) begin // @[IFbarrier.scala 22:35]
      predictedTargetReg <= 32'h0; // @[IFbarrier.scala 22:35]
    end else if (io_flush) begin // @[IFbarrier.scala 25:18]
      predictedTargetReg <= 32'h0; // @[IFbarrier.scala 26:83]
    end else begin
      predictedTargetReg <= io_inPredictedTarget; // @[IFbarrier.scala 29:62]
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
  instrReg = _RAND_0[31:0];
  _RAND_1 = {1{`RANDOM}};
  pcReg = _RAND_1[31:0];
  _RAND_2 = {1{`RANDOM}};
  predictTakenReg = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  predictedTargetReg = _RAND_3[31:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
