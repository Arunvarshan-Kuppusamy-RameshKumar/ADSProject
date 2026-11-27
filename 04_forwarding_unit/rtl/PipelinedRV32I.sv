module PipelinedRV32I(
  input         clock,
  input         reset,
  output [31:0] io_result,
  output        io_exception
);
  wire  core_clock; // @[PipelinedRISCV32I.scala 25:20]
  wire  core_reset; // @[PipelinedRISCV32I.scala 25:20]
  wire [31:0] core_io_check_res; // @[PipelinedRISCV32I.scala 25:20]
  wire  core_io_exception; // @[PipelinedRISCV32I.scala 25:20]
  PipelinedRV32Icore core ( // @[PipelinedRISCV32I.scala 25:20]
    .clock(core_clock),
    .reset(core_reset),
    .io_check_res(core_io_check_res),
    .io_exception(core_io_exception)
  );
  assign io_result = core_io_check_res; // @[PipelinedRISCV32I.scala 27:16]
  assign io_exception = core_io_exception; // @[PipelinedRISCV32I.scala 28:16]
  assign core_clock = clock;
  assign core_reset = reset;
endmodule
