module Controller(
  input   clock,
  input   reset,
  input   io_rxd,
  input   io_bitDone,
  output  io_shiftEn,
  output  io_countEn,
  output  io_countRst,
  output  io_valid
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_REG_INIT
  reg [1:0] state; // @[ReadSerial.scala 29:20]
  wire  _GEN_6 = 2'h1 == state ? 1'h0 : 2'h2 == state; // @[ReadSerial.scala 34:13 36:15]
  assign io_shiftEn = 2'h0 == state ? 1'h0 : 2'h1 == state; // @[ReadSerial.scala 31:13 36:15]
  assign io_countEn = 2'h0 == state ? 1'h0 : 2'h1 == state; // @[ReadSerial.scala 31:13 36:15]
  assign io_countRst = 2'h0 == state; // @[ReadSerial.scala 36:15]
  assign io_valid = 2'h0 == state ? 1'h0 : _GEN_6; // @[ReadSerial.scala 34:13 36:15]
  always @(posedge clock) begin
    if (reset) begin // @[ReadSerial.scala 29:20]
      state <= 2'h0; // @[ReadSerial.scala 29:20]
    end else if (2'h0 == state) begin // @[ReadSerial.scala 36:15]
      if (~io_rxd) begin // @[ReadSerial.scala 41:26]
        state <= 2'h1; // @[ReadSerial.scala 42:13]
      end
    end else if (2'h1 == state) begin // @[ReadSerial.scala 36:15]
      if (io_bitDone) begin // @[ReadSerial.scala 50:30]
        state <= 2'h2; // @[ReadSerial.scala 51:13]
      end
    end else if (2'h2 == state) begin // @[ReadSerial.scala 36:15]
      state <= 2'h0; // @[ReadSerial.scala 57:11]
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
  state = _RAND_0[1:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
