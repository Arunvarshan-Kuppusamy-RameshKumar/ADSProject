module ForwardingUnit(
  input  [4:0] io_rs1_EX,
  input  [4:0] io_rs2_EX,
  input  [4:0] io_rd_MEM,
  input  [4:0] io_rd_WB,
  input        io_wrEn_MEM,
  input        io_wrEn_WB,
  output [1:0] io_forwardA,
  output [1:0] io_forwardB
);
  wire  _T_1 = io_wrEn_MEM & io_rd_MEM != 5'h0; // @[ForwardingUnit.scala 61:20]
  wire  _T_5 = io_wrEn_WB & io_rd_WB != 5'h0; // @[ForwardingUnit.scala 63:26]
  wire  _T_7 = io_wrEn_WB & io_rd_WB != 5'h0 & io_rd_WB == io_rs1_EX; // @[ForwardingUnit.scala 63:48]
  wire  _T_15 = _T_5 & io_rd_WB == io_rs2_EX; // @[ForwardingUnit.scala 70:48]
  assign io_forwardA = io_wrEn_MEM & io_rd_MEM != 5'h0 & io_rd_MEM == io_rs1_EX ? 2'h2 : {{1'd0}, _T_7}; // @[ForwardingUnit.scala 61:73 62:17]
  assign io_forwardB = _T_1 & io_rd_MEM == io_rs2_EX ? 2'h2 : {{1'd0}, _T_15}; // @[ForwardingUnit.scala 68:73 69:17]
endmodule
