module IFBarrier(
  input         clock,
  input         reset,
  input  [31:0] io_inInstr,
  input  [31:0] io_inPC,
  input         io_flush,
  output [31:0] io_outInstr,
  output [31:0] io_outPC
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] instrReg; // @[IFbarrier.scala 15:25]
  reg [31:0] pcReg; // @[IFbarrier.scala 16:25]
  assign io_outInstr = instrReg; // @[IFbarrier.scala 26:15]
  assign io_outPC = pcReg; // @[IFbarrier.scala 27:15]
  always @(posedge clock) begin
    if (reset) begin // @[IFbarrier.scala 15:25]
      instrReg <= 32'h0; // @[IFbarrier.scala 15:25]
    end else if (io_flush) begin // @[IFbarrier.scala 18:18]
      instrReg <= 32'h0; // @[IFbarrier.scala 19:14]
    end else begin
      instrReg <= io_inInstr; // @[IFbarrier.scala 22:14]
    end
    if (reset) begin // @[IFbarrier.scala 16:25]
      pcReg <= 32'h0; // @[IFbarrier.scala 16:25]
    end else if (io_flush) begin // @[IFbarrier.scala 18:18]
      pcReg <= 32'h0; // @[IFbarrier.scala 20:14]
    end else begin
      pcReg <= io_inPC; // @[IFbarrier.scala 23:14]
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
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
