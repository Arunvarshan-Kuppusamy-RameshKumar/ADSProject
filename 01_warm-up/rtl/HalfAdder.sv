module HalfAdder(
  input   io_a,
  input   io_b,
  output  io_s,
  output  io_co
);
  assign io_s = io_a ^ io_b; // @[Adder.scala 30:16]
  assign io_co = io_a & io_b; // @[Adder.scala 31:17]
endmodule
