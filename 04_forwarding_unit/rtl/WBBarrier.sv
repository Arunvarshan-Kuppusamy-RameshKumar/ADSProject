module WBBarrier(
  input         clock,
  input         reset,
  input  [31:0] io_inCheckRes,
  input         io_inXcptInvalid,
  output [31:0] io_outCheckRes,
  output        io_outXcptInvalid
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] checkResReg; // @[WBbarrier.scala 43:31]
  reg  xcptInvalidReg; // @[WBbarrier.scala 44:31]
  assign io_outCheckRes = checkResReg; // @[WBbarrier.scala 49:21]
  assign io_outXcptInvalid = xcptInvalidReg; // @[WBbarrier.scala 50:21]
  always @(posedge clock) begin
    if (reset) begin // @[WBbarrier.scala 43:31]
      checkResReg <= 32'h0; // @[WBbarrier.scala 43:31]
    end else begin
      checkResReg <= io_inCheckRes; // @[WBbarrier.scala 46:18]
    end
    if (reset) begin // @[WBbarrier.scala 44:31]
      xcptInvalidReg <= 1'h0; // @[WBbarrier.scala 44:31]
    end else begin
      xcptInvalidReg <= io_inXcptInvalid; // @[WBbarrier.scala 47:18]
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
  checkResReg = _RAND_0[31:0];
  _RAND_1 = {1{`RANDOM}};
  xcptInvalidReg = _RAND_1[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
