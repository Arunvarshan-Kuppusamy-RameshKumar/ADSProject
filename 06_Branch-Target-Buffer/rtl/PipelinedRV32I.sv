module PipelinedRV32I(
  input         clock,
  input         reset,
  output [31:0] io_result,
  output        io_exception,
  output [31:0] io_cycles,
  output [31:0] io_branches,
  output [31:0] io_correctPredictions,
  output [31:0] io_incorrectPredictions
);
  wire  core_clock; // @[PipelinedRISCV32I.scala 30:20]
  wire  core_reset; // @[PipelinedRISCV32I.scala 30:20]
  wire [31:0] core_io_check_res; // @[PipelinedRISCV32I.scala 30:20]
  wire  core_io_exception; // @[PipelinedRISCV32I.scala 30:20]
  wire [31:0] core_io_cycles; // @[PipelinedRISCV32I.scala 30:20]
  wire [31:0] core_io_branches; // @[PipelinedRISCV32I.scala 30:20]
  wire [31:0] core_io_correctPredictions; // @[PipelinedRISCV32I.scala 30:20]
  wire [31:0] core_io_incorrectPredictions; // @[PipelinedRISCV32I.scala 30:20]
  PipelinedRV32Icore core ( // @[PipelinedRISCV32I.scala 30:20]
    .clock(core_clock),
    .reset(core_reset),
    .io_check_res(core_io_check_res),
    .io_exception(core_io_exception),
    .io_cycles(core_io_cycles),
    .io_branches(core_io_branches),
    .io_correctPredictions(core_io_correctPredictions),
    .io_incorrectPredictions(core_io_incorrectPredictions)
  );
  assign io_result = core_io_check_res; // @[PipelinedRISCV32I.scala 32:16]
  assign io_exception = core_io_exception; // @[PipelinedRISCV32I.scala 33:16]
  assign io_cycles = core_io_cycles; // @[PipelinedRISCV32I.scala 34:13]
  assign io_branches = core_io_branches; // @[PipelinedRISCV32I.scala 35:15]
  assign io_correctPredictions = core_io_correctPredictions; // @[PipelinedRISCV32I.scala 36:25]
  assign io_incorrectPredictions = core_io_incorrectPredictions; // @[PipelinedRISCV32I.scala 37:27]
  assign core_clock = clock;
  assign core_reset = reset;
endmodule
