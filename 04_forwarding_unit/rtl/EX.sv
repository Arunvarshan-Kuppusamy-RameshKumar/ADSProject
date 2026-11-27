module EX(
  input  [4:0]  io_inUOP,
  input  [4:0]  io_inRD,
  input  [31:0] io_inOperandA,
  input  [31:0] io_inOperandB,
  input         io_inXcptInvalid,
  output [4:0]  io_outRD,
  output [31:0] io_aluResult,
  output        io_outXcptInvalid
);
  wire [31:0] alu_io_operandA; // @[EXstage.scala 24:19]
  wire [31:0] alu_io_operandB; // @[EXstage.scala 24:19]
  wire [3:0] alu_io_operation; // @[EXstage.scala 24:19]
  wire [31:0] alu_io_aluResult; // @[EXstage.scala 24:19]
  wire [3:0] _GEN_0 = 5'h0 == io_inUOP ? 4'ha : 4'h0; // @[EXstage.scala 30:20 32:20 62:37]
  wire [3:0] _GEN_1 = 5'hd == io_inUOP ? 4'h9 : _GEN_0; // @[EXstage.scala 32:20 60:39]
  wire [3:0] _GEN_2 = 5'h5 == io_inUOP ? 4'h9 : _GEN_1; // @[EXstage.scala 32:20 59:39]
  wire [3:0] _GEN_3 = 5'hc == io_inUOP ? 4'h8 : _GEN_2; // @[EXstage.scala 32:20 57:38]
  wire [3:0] _GEN_4 = 5'h4 == io_inUOP ? 4'h8 : _GEN_3; // @[EXstage.scala 32:20 56:38]
  wire [3:0] _GEN_5 = 5'h13 == io_inUOP ? 4'h7 : _GEN_4; // @[EXstage.scala 32:20 54:38]
  wire [3:0] _GEN_6 = 5'h8 == io_inUOP ? 4'h7 : _GEN_5; // @[EXstage.scala 32:20 53:38]
  wire [3:0] _GEN_7 = 5'h12 == io_inUOP ? 4'h6 : _GEN_6; // @[EXstage.scala 32:20 51:38]
  wire [3:0] _GEN_8 = 5'h7 == io_inUOP ? 4'h6 : _GEN_7; // @[EXstage.scala 32:20 50:38]
  wire [3:0] _GEN_9 = 5'h11 == io_inUOP ? 4'h5 : _GEN_8; // @[EXstage.scala 32:20 48:38]
  wire [3:0] _GEN_10 = 5'h3 == io_inUOP ? 4'h5 : _GEN_9; // @[EXstage.scala 32:20 47:38]
  wire [3:0] _GEN_11 = 5'he == io_inUOP ? 4'h4 : _GEN_10; // @[EXstage.scala 32:20 45:38]
  wire [3:0] _GEN_12 = 5'h6 == io_inUOP ? 4'h4 : _GEN_11; // @[EXstage.scala 32:20 44:38]
  wire [3:0] _GEN_13 = 5'hf == io_inUOP ? 4'h3 : _GEN_12; // @[EXstage.scala 32:20 42:38]
  wire [3:0] _GEN_14 = 5'h9 == io_inUOP ? 4'h3 : _GEN_13; // @[EXstage.scala 32:20 41:38]
  wire [3:0] _GEN_15 = 5'h10 == io_inUOP ? 4'h2 : _GEN_14; // @[EXstage.scala 32:20 39:38]
  wire [3:0] _GEN_16 = 5'ha == io_inUOP ? 4'h2 : _GEN_15; // @[EXstage.scala 32:20 38:38]
  wire [3:0] _GEN_17 = 5'h2 == io_inUOP ? 4'h1 : _GEN_16; // @[EXstage.scala 32:20 36:38]
  wire [3:0] _GEN_18 = 5'hb == io_inUOP ? 4'h0 : _GEN_17; // @[EXstage.scala 32:20 34:38]
  ALU alu ( // @[EXstage.scala 24:19]
    .io_operandA(alu_io_operandA),
    .io_operandB(alu_io_operandB),
    .io_operation(alu_io_operation),
    .io_aluResult(alu_io_aluResult)
  );
  assign io_outRD = io_inRD; // @[EXstage.scala 66:19]
  assign io_aluResult = alu_io_aluResult; // @[EXstage.scala 65:19]
  assign io_outXcptInvalid = io_inXcptInvalid; // @[EXstage.scala 67:19]
  assign alu_io_operandA = io_inOperandA; // @[EXstage.scala 26:19]
  assign alu_io_operandB = io_inOperandB; // @[EXstage.scala 27:19]
  assign alu_io_operation = 5'h1 == io_inUOP ? 4'h0 : _GEN_18; // @[EXstage.scala 32:20 33:38]
endmodule
