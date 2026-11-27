module WB(
  input  [31:0] io_aluResult,
  input  [4:0]  io_rd,
  input         io_inXcptInvalid,
  output [4:0]  io_regFileReq_addr,
  output [31:0] io_regFileReq_data,
  output        io_regFileReq_wr_en,
  output [31:0] io_check_res,
  output        io_exception
);
  assign io_regFileReq_addr = io_rd; // @[WBstage.scala 54:23]
  assign io_regFileReq_data = io_aluResult; // @[WBstage.scala 56:23]
  assign io_regFileReq_wr_en = ~io_inXcptInvalid; // @[WBstage.scala 58:26]
  assign io_check_res = io_aluResult; // @[WBstage.scala 60:16]
  assign io_exception = io_inXcptInvalid; // @[WBstage.scala 61:16]
endmodule
