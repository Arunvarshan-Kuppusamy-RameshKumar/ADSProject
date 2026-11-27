module FourBitAdder(
  input        clock,
  input        reset,
  input  [3:0] io_a,
  input  [3:0] io_b,
  output [3:0] io_s,
  output       io_co
);
  wire  ha_io_a; // @[Adder.scala 90:21]
  wire  ha_io_b; // @[Adder.scala 90:21]
  wire  ha_io_s; // @[Adder.scala 90:21]
  wire  ha_io_co; // @[Adder.scala 90:21]
  wire  fa1_io_a; // @[Adder.scala 91:21]
  wire  fa1_io_b; // @[Adder.scala 91:21]
  wire  fa1_io_ci; // @[Adder.scala 91:21]
  wire  fa1_io_s; // @[Adder.scala 91:21]
  wire  fa1_io_co; // @[Adder.scala 91:21]
  wire  fa2_io_a; // @[Adder.scala 92:21]
  wire  fa2_io_b; // @[Adder.scala 92:21]
  wire  fa2_io_ci; // @[Adder.scala 92:21]
  wire  fa2_io_s; // @[Adder.scala 92:21]
  wire  fa2_io_co; // @[Adder.scala 92:21]
  wire  fa3_io_a; // @[Adder.scala 93:21]
  wire  fa3_io_b; // @[Adder.scala 93:21]
  wire  fa3_io_ci; // @[Adder.scala 93:21]
  wire  fa3_io_s; // @[Adder.scala 93:21]
  wire  fa3_io_co; // @[Adder.scala 93:21]
  wire [1:0] io_s_lo = {fa1_io_s,ha_io_s}; // @[Cat.scala 31:58]
  wire [1:0] io_s_hi = {fa3_io_s,fa2_io_s}; // @[Cat.scala 31:58]
  HalfAdder ha ( // @[Adder.scala 90:21]
    .io_a(ha_io_a),
    .io_b(ha_io_b),
    .io_s(ha_io_s),
    .io_co(ha_io_co)
  );
  FullAdder fa1 ( // @[Adder.scala 91:21]
    .io_a(fa1_io_a),
    .io_b(fa1_io_b),
    .io_ci(fa1_io_ci),
    .io_s(fa1_io_s),
    .io_co(fa1_io_co)
  );
  FullAdder fa2 ( // @[Adder.scala 92:21]
    .io_a(fa2_io_a),
    .io_b(fa2_io_b),
    .io_ci(fa2_io_ci),
    .io_s(fa2_io_s),
    .io_co(fa2_io_co)
  );
  FullAdder fa3 ( // @[Adder.scala 93:21]
    .io_a(fa3_io_a),
    .io_b(fa3_io_b),
    .io_ci(fa3_io_ci),
    .io_s(fa3_io_s),
    .io_co(fa3_io_co)
  );
  assign io_s = {io_s_hi,io_s_lo}; // @[Cat.scala 31:58]
  assign io_co = fa3_io_co; // @[Adder.scala 111:11]
  assign ha_io_a = io_a[0]; // @[Adder.scala 95:20]
  assign ha_io_b = io_b[0]; // @[Adder.scala 96:20]
  assign fa1_io_a = io_a[1]; // @[Adder.scala 98:22]
  assign fa1_io_b = io_b[1]; // @[Adder.scala 99:22]
  assign fa1_io_ci = ha_io_co; // @[Adder.scala 100:15]
  assign fa2_io_a = io_a[2]; // @[Adder.scala 102:22]
  assign fa2_io_b = io_b[2]; // @[Adder.scala 103:22]
  assign fa2_io_ci = fa1_io_co; // @[Adder.scala 104:15]
  assign fa3_io_a = io_a[3]; // @[Adder.scala 106:22]
  assign fa3_io_b = io_b[3]; // @[Adder.scala 107:22]
  assign fa3_io_ci = fa2_io_co; // @[Adder.scala 108:15]
endmodule
