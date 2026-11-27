module IDBarrier(
  input         clock,
  input         reset,
  input  [4:0]  io_inUOP,
  input  [4:0]  io_inRD,
  input  [31:0] io_inOperandA,
  input  [31:0] io_inOperandB,
  input         io_inXcptInvalid,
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
`endif // RANDOMIZE_REG_INIT
  reg [4:0] uopReg; // @[IDbarrier.scala 56:31]
  reg [4:0] rdReg; // @[IDbarrier.scala 57:31]
  reg [31:0] operandAReg; // @[IDbarrier.scala 58:31]
  reg [31:0] operandBReg; // @[IDbarrier.scala 59:31]
  reg  xcptInvalidReg; // @[IDbarrier.scala 60:31]
  assign io_outUOP = uopReg; // @[IDbarrier.scala 68:21]
  assign io_outRD = rdReg; // @[IDbarrier.scala 69:21]
  assign io_outOperandA = operandAReg; // @[IDbarrier.scala 70:21]
  assign io_outOperandB = operandBReg; // @[IDbarrier.scala 71:21]
  assign io_outXcptInvalid = xcptInvalidReg; // @[IDbarrier.scala 72:21]
  always @(posedge clock) begin
    if (reset) begin // @[IDbarrier.scala 56:31]
      uopReg <= 5'h0; // @[IDbarrier.scala 56:31]
    end else begin
      uopReg <= io_inUOP; // @[IDbarrier.scala 62:18]
    end
    if (reset) begin // @[IDbarrier.scala 57:31]
      rdReg <= 5'h0; // @[IDbarrier.scala 57:31]
    end else begin
      rdReg <= io_inRD; // @[IDbarrier.scala 63:18]
    end
    if (reset) begin // @[IDbarrier.scala 58:31]
      operandAReg <= 32'h0; // @[IDbarrier.scala 58:31]
    end else begin
      operandAReg <= io_inOperandA; // @[IDbarrier.scala 64:18]
    end
    if (reset) begin // @[IDbarrier.scala 59:31]
      operandBReg <= 32'h0; // @[IDbarrier.scala 59:31]
    end else begin
      operandBReg <= io_inOperandB; // @[IDbarrier.scala 65:18]
    end
    if (reset) begin // @[IDbarrier.scala 60:31]
      xcptInvalidReg <= 1'h0; // @[IDbarrier.scala 60:31]
    end else begin
      xcptInvalidReg <= io_inXcptInvalid; // @[IDbarrier.scala 66:18]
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
  xcptInvalidReg = _RAND_4[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
