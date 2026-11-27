module EX(
  input  [4:0]  io_inUOP,
  input  [4:0]  io_inRD,
  input  [31:0] io_inOperandA,
  input  [31:0] io_inOperandB,
  input         io_inXcptInvalid,
  input  [31:0] io_inPC,
  input  [31:0] io_inImmB,
  input  [31:0] io_inImmJ,
  input  [31:0] io_inImmI,
  input         io_inPredictTaken,
  input  [31:0] io_inPredictedTarget,
  output [4:0]  io_outRD,
  output [31:0] io_aluResult,
  output        io_outXcptInvalid,
  output        io_redirect,
  output [31:0] io_redirectPC,
  output        io_btbUpdate,
  output [31:0] io_btbPC,
  output [31:0] io_btbTarget,
  output        io_btbMispredicted
);
  wire [31:0] alu_io_operandA; // @[EXstage.scala 32:19]
  wire [31:0] alu_io_operandB; // @[EXstage.scala 32:19]
  wire [3:0] alu_io_operation; // @[EXstage.scala 32:19]
  wire [31:0] alu_io_aluResult; // @[EXstage.scala 32:19]
  wire [3:0] _GEN_0 = 5'h0 == io_inUOP ? 4'ha : 4'h0; // @[EXstage.scala 35:20 37:20 48:32]
  wire [3:0] _GEN_1 = 5'h13 == io_inUOP ? 4'h9 : _GEN_0; // @[EXstage.scala 37:20 47:79]
  wire [3:0] _GEN_2 = 5'ha == io_inUOP ? 4'h9 : _GEN_1; // @[EXstage.scala 37:20 47:33]
  wire [3:0] _GEN_3 = 5'h12 == io_inUOP ? 4'h8 : _GEN_2; // @[EXstage.scala 37:20 46:76]
  wire [3:0] _GEN_4 = 5'h9 == io_inUOP ? 4'h8 : _GEN_3; // @[EXstage.scala 37:20 46:32]
  wire [3:0] _GEN_5 = 5'h11 == io_inUOP ? 4'h7 : _GEN_4; // @[EXstage.scala 37:20 45:76]
  wire [3:0] _GEN_6 = 5'h8 == io_inUOP ? 4'h7 : _GEN_5; // @[EXstage.scala 37:20 45:32]
  wire [3:0] _GEN_7 = 5'h10 == io_inUOP ? 4'h6 : _GEN_6; // @[EXstage.scala 37:20 44:76]
  wire [3:0] _GEN_8 = 5'h7 == io_inUOP ? 4'h6 : _GEN_7; // @[EXstage.scala 37:20 44:32]
  wire [3:0] _GEN_9 = 5'hf == io_inUOP ? 4'h5 : _GEN_8; // @[EXstage.scala 37:20 43:76]
  wire [3:0] _GEN_10 = 5'h6 == io_inUOP ? 4'h5 : _GEN_9; // @[EXstage.scala 37:20 43:32]
  wire [3:0] _GEN_11 = 5'he == io_inUOP ? 4'h4 : _GEN_10; // @[EXstage.scala 37:20 42:76]
  wire [3:0] _GEN_12 = 5'h5 == io_inUOP ? 4'h4 : _GEN_11; // @[EXstage.scala 37:20 42:32]
  wire [3:0] _GEN_13 = 5'hd == io_inUOP ? 4'h3 : _GEN_12; // @[EXstage.scala 37:20 41:73]
  wire [3:0] _GEN_14 = 5'h4 == io_inUOP ? 4'h3 : _GEN_13; // @[EXstage.scala 37:20 41:31]
  wire [3:0] _GEN_15 = 5'hc == io_inUOP ? 4'h2 : _GEN_14; // @[EXstage.scala 37:20 40:76]
  wire [3:0] _GEN_16 = 5'h3 == io_inUOP ? 4'h2 : _GEN_15; // @[EXstage.scala 37:20 40:32]
  wire [3:0] _GEN_17 = 5'h2 == io_inUOP ? 4'h1 : _GEN_16; // @[EXstage.scala 37:20 39:32]
  wire [3:0] _GEN_18 = 5'hb == io_inUOP ? 4'h0 : _GEN_17; // @[EXstage.scala 37:20 38:76]
  wire  _isBranch_T_5 = io_inUOP == 5'h17; // @[EXstage.scala 53:14]
  wire  _isBranch_T_6 = io_inUOP == 5'h14 | io_inUOP == 5'h15 | io_inUOP == 5'h16 | _isBranch_T_5; // @[EXstage.scala 52:75]
  wire  isBranch = _isBranch_T_6 | io_inUOP == 5'h18 | io_inUOP == 5'h19; // @[EXstage.scala 53:43]
  wire  _GEN_20 = 5'h19 == io_inUOP & io_inOperandA >= io_inOperandB; // @[EXstage.scala 59:20 65:28]
  wire  _GEN_21 = 5'h18 == io_inUOP ? io_inOperandA < io_inOperandB : _GEN_20; // @[EXstage.scala 59:20 64:28]
  wire  _GEN_22 = 5'h17 == io_inUOP ? $signed(io_inOperandA) >= $signed(io_inOperandB) : _GEN_21; // @[EXstage.scala 59:20 63:27]
  wire  _GEN_23 = 5'h16 == io_inUOP ? $signed(io_inOperandA) < $signed(io_inOperandB) : _GEN_22; // @[EXstage.scala 59:20 62:27]
  wire  _GEN_24 = 5'h15 == io_inUOP ? io_inOperandA != io_inOperandB : _GEN_23; // @[EXstage.scala 59:20 61:27]
  wire  actualTaken = 5'h14 == io_inUOP ? io_inOperandA == io_inOperandB : _GEN_24; // @[EXstage.scala 59:20 60:27]
  wire [31:0] branchTarget = io_inPC + io_inImmB; // @[EXstage.scala 69:30]
  wire  directionWrong = io_inPredictTaken != actualTaken; // @[EXstage.scala 72:42]
  wire  targetWrong = actualTaken & io_inPredictTaken & io_inPredictedTarget != branchTarget; // @[EXstage.scala 75:54]
  wire  branchMispredicted = isBranch & (directionWrong | targetWrong); // @[EXstage.scala 78:37]
  wire  _io_redirect_T = io_inUOP == 5'h1a; // @[EXstage.scala 81:49]
  wire  _io_redirect_T_2 = io_inUOP == 5'h1b; // @[EXstage.scala 81:69]
  wire [31:0] _io_redirectPC_T_1 = io_inPC + 32'h4; // @[EXstage.scala 83:59]
  wire [31:0] _io_redirectPC_T_2 = actualTaken ? branchTarget : _io_redirectPC_T_1; // @[EXstage.scala 83:23]
  wire [31:0] _io_redirectPC_T_4 = io_inPC + io_inImmJ; // @[EXstage.scala 87:30]
  wire [31:0] _io_redirectPC_T_6 = io_inOperandA + io_inImmI; // @[EXstage.scala 89:37]
  wire [31:0] _io_redirectPC_T_7 = _io_redirectPC_T_6 & 32'hfffffffe; // @[EXstage.scala 89:50]
  wire [31:0] _GEN_26 = _io_redirect_T_2 ? _io_redirectPC_T_7 : _io_redirectPC_T_2; // @[EXstage.scala 83:17 88:33 89:19]
  ALU alu ( // @[EXstage.scala 32:19]
    .io_operandA(alu_io_operandA),
    .io_operandB(alu_io_operandB),
    .io_operation(alu_io_operation),
    .io_aluResult(alu_io_aluResult)
  );
  assign io_outRD = io_inRD; // @[EXstage.scala 104:12]
  assign io_aluResult = _io_redirect_T | _io_redirect_T_2 ? _io_redirectPC_T_1 : alu_io_aluResult; // @[EXstage.scala 102:22]
  assign io_outXcptInvalid = io_inXcptInvalid; // @[EXstage.scala 106:21]
  assign io_redirect = branchMispredicted | io_inUOP == 5'h1a | io_inUOP == 5'h1b; // @[EXstage.scala 81:57]
  assign io_redirectPC = _io_redirect_T ? _io_redirectPC_T_4 : _GEN_26; // @[EXstage.scala 86:26 87:19]
  assign io_btbUpdate = _isBranch_T_6 | io_inUOP == 5'h18 | io_inUOP == 5'h19; // @[EXstage.scala 53:43]
  assign io_btbPC = io_inPC; // @[EXstage.scala 93:12]
  assign io_btbTarget = io_inPC + io_inImmB; // @[EXstage.scala 69:30]
  assign io_btbMispredicted = isBranch & directionWrong; // @[EXstage.scala 99:34]
  assign alu_io_operandA = io_inOperandA; // @[EXstage.scala 33:19]
  assign alu_io_operandB = io_inOperandB; // @[EXstage.scala 34:19]
  assign alu_io_operation = 5'h1 == io_inUOP ? 4'h0 : _GEN_18; // @[EXstage.scala 37:20 38:32]
endmodule
