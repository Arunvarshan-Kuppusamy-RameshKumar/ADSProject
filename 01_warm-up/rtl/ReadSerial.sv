module ReadSerial(
  input        clock,
  input        reset,
  input        io_rxd,
  output [7:0] io_data,
  output       io_valid
);
  wire  ctrl_clock; // @[ReadSerial.scala 146:20]
  wire  ctrl_reset; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_rxd; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_bitDone; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_shiftEn; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_countEn; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_countRst; // @[ReadSerial.scala 146:20]
  wire  ctrl_io_valid; // @[ReadSerial.scala 146:20]
  wire  cnt_clock; // @[ReadSerial.scala 147:20]
  wire  cnt_reset; // @[ReadSerial.scala 147:20]
  wire  cnt_io_en; // @[ReadSerial.scala 147:20]
  wire  cnt_io_rstC; // @[ReadSerial.scala 147:20]
  wire  cnt_io_done; // @[ReadSerial.scala 147:20]
  wire  sr_clock; // @[ReadSerial.scala 148:20]
  wire  sr_reset; // @[ReadSerial.scala 148:20]
  wire  sr_io_en; // @[ReadSerial.scala 148:20]
  wire  sr_io_in; // @[ReadSerial.scala 148:20]
  wire [7:0] sr_io_data; // @[ReadSerial.scala 148:20]
  Controller ctrl ( // @[ReadSerial.scala 146:20]
    .clock(ctrl_clock),
    .reset(ctrl_reset),
    .io_rxd(ctrl_io_rxd),
    .io_bitDone(ctrl_io_bitDone),
    .io_shiftEn(ctrl_io_shiftEn),
    .io_countEn(ctrl_io_countEn),
    .io_countRst(ctrl_io_countRst),
    .io_valid(ctrl_io_valid)
  );
  Counter cnt ( // @[ReadSerial.scala 147:20]
    .clock(cnt_clock),
    .reset(cnt_reset),
    .io_en(cnt_io_en),
    .io_rstC(cnt_io_rstC),
    .io_done(cnt_io_done)
  );
  ShiftRegister sr ( // @[ReadSerial.scala 148:20]
    .clock(sr_clock),
    .reset(sr_reset),
    .io_en(sr_io_en),
    .io_in(sr_io_in),
    .io_data(sr_io_data)
  );
  assign io_data = sr_io_data; // @[ReadSerial.scala 159:12]
  assign io_valid = ctrl_io_valid; // @[ReadSerial.scala 160:12]
  assign ctrl_clock = clock;
  assign ctrl_reset = reset;
  assign ctrl_io_rxd = io_rxd; // @[ReadSerial.scala 150:19]
  assign ctrl_io_bitDone = cnt_io_done; // @[ReadSerial.scala 151:19]
  assign cnt_clock = clock;
  assign cnt_reset = reset;
  assign cnt_io_en = ctrl_io_countEn; // @[ReadSerial.scala 153:15]
  assign cnt_io_rstC = ctrl_io_countRst; // @[ReadSerial.scala 154:15]
  assign sr_clock = clock;
  assign sr_reset = reset;
  assign sr_io_en = ctrl_io_shiftEn; // @[ReadSerial.scala 156:12]
  assign sr_io_in = io_rxd; // @[ReadSerial.scala 157:12]
endmodule
