module Counter(
  input   clock,
  input   reset,
  input   io_en,
  input   io_rstC,
  output  io_done
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_REG_INIT
  reg [3:0] cnt; // @[ReadSerial.scala 80:20]
  wire [3:0] _cnt_T_1 = cnt + 4'h1; // @[ReadSerial.scala 87:16]
  assign io_done = cnt == 4'h7; // @[ReadSerial.scala 90:18]
  always @(posedge clock) begin
    if (reset) begin // @[ReadSerial.scala 80:20]
      cnt <= 4'h0; // @[ReadSerial.scala 80:20]
    end else if (io_rstC) begin // @[ReadSerial.scala 84:25]
      cnt <= 4'h0; // @[ReadSerial.scala 85:9]
    end else if (io_en) begin // @[ReadSerial.scala 86:30]
      cnt <= _cnt_T_1; // @[ReadSerial.scala 87:9]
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
  cnt = _RAND_0[3:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
