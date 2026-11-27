module EXBarrier(
  input         clock,
  input         reset,
  input  [31:0] io_inAluResult,
  input  [4:0]  io_inRD,
  input         io_inXcptInvalid,
  output [31:0] io_outAluResult,
  output [4:0]  io_outRD,
  output        io_outXcptInvalid
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] aluResultReg; // @[EXbarrier.scala 47:31]
  reg [4:0] rdReg; // @[EXbarrier.scala 48:31]
  reg  xcptInvalidReg; // @[EXbarrier.scala 49:31]
  assign io_outAluResult = aluResultReg; // @[EXbarrier.scala 55:21]
  assign io_outRD = rdReg; // @[EXbarrier.scala 56:21]
  assign io_outXcptInvalid = xcptInvalidReg; // @[EXbarrier.scala 57:21]
  always @(posedge clock) begin
    if (reset) begin // @[EXbarrier.scala 47:31]
      aluResultReg <= 32'h0; // @[EXbarrier.scala 47:31]
    end else begin
      aluResultReg <= io_inAluResult; // @[EXbarrier.scala 51:18]
    end
    if (reset) begin // @[EXbarrier.scala 48:31]
      rdReg <= 5'h0; // @[EXbarrier.scala 48:31]
    end else begin
      rdReg <= io_inRD; // @[EXbarrier.scala 52:18]
    end
    if (reset) begin // @[EXbarrier.scala 49:31]
      xcptInvalidReg <= 1'h0; // @[EXbarrier.scala 49:31]
    end else begin
      xcptInvalidReg <= io_inXcptInvalid; // @[EXbarrier.scala 53:18]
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
  aluResultReg = _RAND_0[31:0];
  _RAND_1 = {1{`RANDOM}};
  rdReg = _RAND_1[4:0];
  _RAND_2 = {1{`RANDOM}};
  xcptInvalidReg = _RAND_2[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
