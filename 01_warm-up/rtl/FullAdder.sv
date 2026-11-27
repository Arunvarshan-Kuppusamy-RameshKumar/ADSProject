module FullAdder(
  input   io_a,
  input   io_b,
  input   io_ci,
  output  io_s,
  output  io_co
);
  wire  ha1_io_a; // @[Adder.scala 57:19]
  wire  ha1_io_b; // @[Adder.scala 57:19]
  wire  ha1_io_s; // @[Adder.scala 57:19]
  wire  ha1_io_co; // @[Adder.scala 57:19]
  wire  ha2_io_a; // @[Adder.scala 58:19]
  wire  ha2_io_b; // @[Adder.scala 58:19]
  wire  ha2_io_s; // @[Adder.scala 58:19]
  wire  ha2_io_co; // @[Adder.scala 58:19]
  HalfAdder ha1 ( // @[Adder.scala 57:19]
    .io_a(ha1_io_a),
    .io_b(ha1_io_b),
    .io_s(ha1_io_s),
    .io_co(ha1_io_co)
  );
  HalfAdder ha2 ( // @[Adder.scala 58:19]
    .io_a(ha2_io_a),
    .io_b(ha2_io_b),
    .io_s(ha2_io_s),
    .io_co(ha2_io_co)
  );
  assign io_s = ha2_io_s; // @[Adder.scala 66:9]
  assign io_co = ha1_io_co | ha2_io_co; // @[Adder.scala 67:22]
  assign ha1_io_a = io_a; // @[Adder.scala 60:12]
  assign ha1_io_b = io_b; // @[Adder.scala 61:12]
  assign ha2_io_a = ha1_io_s; // @[Adder.scala 63:12]
  assign ha2_io_b = io_ci; // @[Adder.scala 64:12]
endmodule
