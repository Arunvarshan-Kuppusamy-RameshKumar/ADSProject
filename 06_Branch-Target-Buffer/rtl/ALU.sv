module ALU(
  input  [31:0] io_operandA,
  input  [31:0] io_operandB,
  input  [3:0]  io_operation,
  output [31:0] io_aluResult
);
  wire [31:0] _io_aluResult_T_1 = io_operandA + io_operandB; // @[ALU.scala 23:35]
  wire [31:0] _io_aluResult_T_3 = io_operandA - io_operandB; // @[ALU.scala 27:35]
  wire [31:0] _io_aluResult_T_4 = io_operandA & io_operandB; // @[ALU.scala 31:35]
  wire [31:0] _io_aluResult_T_5 = io_operandA | io_operandB; // @[ALU.scala 35:35]
  wire [31:0] _io_aluResult_T_6 = io_operandA ^ io_operandB; // @[ALU.scala 39:35]
  wire [62:0] _GEN_11 = {{31'd0}, io_operandA}; // @[ALU.scala 43:35]
  wire [62:0] _io_aluResult_T_8 = _GEN_11 << io_operandB[4:0]; // @[ALU.scala 43:35]
  wire [31:0] _io_aluResult_T_10 = io_operandA >> io_operandB[4:0]; // @[ALU.scala 47:35]
  wire [31:0] _io_aluResult_T_14 = $signed(io_operandA) >>> io_operandB[4:0]; // @[ALU.scala 51:65]
  wire [31:0] _io_aluResult_T_18 = $signed(io_operandA) < $signed(io_operandB) ? 32'h1 : 32'h0; // @[ALU.scala 55:26]
  wire [31:0] _io_aluResult_T_20 = io_operandA < io_operandB ? 32'h1 : 32'h0; // @[ALU.scala 59:26]
  wire [31:0] _GEN_0 = 4'ha == io_operation ? io_operandB : 32'h0; // @[ALU.scala 19:16 21:24 63:20]
  wire [31:0] _GEN_1 = 4'h9 == io_operation ? _io_aluResult_T_20 : _GEN_0; // @[ALU.scala 21:24 59:20]
  wire [31:0] _GEN_2 = 4'h8 == io_operation ? _io_aluResult_T_18 : _GEN_1; // @[ALU.scala 21:24 55:20]
  wire [31:0] _GEN_3 = 4'h7 == io_operation ? _io_aluResult_T_14 : _GEN_2; // @[ALU.scala 21:24 51:20]
  wire [31:0] _GEN_4 = 4'h6 == io_operation ? _io_aluResult_T_10 : _GEN_3; // @[ALU.scala 21:24 47:20]
  wire [62:0] _GEN_5 = 4'h5 == io_operation ? _io_aluResult_T_8 : {{31'd0}, _GEN_4}; // @[ALU.scala 21:24 43:20]
  wire [62:0] _GEN_6 = 4'h4 == io_operation ? {{31'd0}, _io_aluResult_T_6} : _GEN_5; // @[ALU.scala 21:24 39:20]
  wire [62:0] _GEN_7 = 4'h3 == io_operation ? {{31'd0}, _io_aluResult_T_5} : _GEN_6; // @[ALU.scala 21:24 35:20]
  wire [62:0] _GEN_8 = 4'h2 == io_operation ? {{31'd0}, _io_aluResult_T_4} : _GEN_7; // @[ALU.scala 21:24 31:20]
  wire [62:0] _GEN_9 = 4'h1 == io_operation ? {{31'd0}, _io_aluResult_T_3} : _GEN_8; // @[ALU.scala 21:24 27:20]
  wire [62:0] _GEN_10 = 4'h0 == io_operation ? {{31'd0}, _io_aluResult_T_1} : _GEN_9; // @[ALU.scala 21:24 23:20]
  assign io_aluResult = _GEN_10[31:0];
endmodule
