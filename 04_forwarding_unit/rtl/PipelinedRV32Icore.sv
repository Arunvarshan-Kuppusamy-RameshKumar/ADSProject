module PipelinedRV32Icore(
  input         clock,
  input         reset,
  output [31:0] io_check_res,
  output        io_exception
);
  wire  ifStage_clock; // @[core.scala 68:26]
  wire  ifStage_reset; // @[core.scala 68:26]
  wire [31:0] ifStage_io_instr; // @[core.scala 68:26]
  wire  ifBarrier_clock; // @[core.scala 69:26]
  wire  ifBarrier_reset; // @[core.scala 69:26]
  wire [31:0] ifBarrier_io_inInstr; // @[core.scala 69:26]
  wire [31:0] ifBarrier_io_outInstr; // @[core.scala 69:26]
  wire [31:0] idStage_io_instr; // @[core.scala 70:26]
  wire [4:0] idStage_io_regFileReq_A_addr; // @[core.scala 70:26]
  wire [31:0] idStage_io_regFileResp_A_data; // @[core.scala 70:26]
  wire [4:0] idStage_io_regFileReq_B_addr; // @[core.scala 70:26]
  wire [31:0] idStage_io_regFileResp_B_data; // @[core.scala 70:26]
  wire [4:0] idStage_io_uop; // @[core.scala 70:26]
  wire [4:0] idStage_io_rd; // @[core.scala 70:26]
  wire [4:0] idStage_io_rs1; // @[core.scala 70:26]
  wire [4:0] idStage_io_rs2; // @[core.scala 70:26]
  wire [31:0] idStage_io_operandA; // @[core.scala 70:26]
  wire [31:0] idStage_io_operandB; // @[core.scala 70:26]
  wire  idStage_io_XcptInvalid; // @[core.scala 70:26]
  wire  idBarrier_clock; // @[core.scala 71:26]
  wire  idBarrier_reset; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_inUOP; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_inRD; // @[core.scala 71:26]
  wire [31:0] idBarrier_io_inOperandA; // @[core.scala 71:26]
  wire [31:0] idBarrier_io_inOperandB; // @[core.scala 71:26]
  wire  idBarrier_io_inXcptInvalid; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_inRS1; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_inRS2; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_outRS1; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_outRS2; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_outUOP; // @[core.scala 71:26]
  wire [4:0] idBarrier_io_outRD; // @[core.scala 71:26]
  wire [31:0] idBarrier_io_outOperandA; // @[core.scala 71:26]
  wire [31:0] idBarrier_io_outOperandB; // @[core.scala 71:26]
  wire  idBarrier_io_outXcptInvalid; // @[core.scala 71:26]
  wire [4:0] exStage_io_inUOP; // @[core.scala 72:26]
  wire [4:0] exStage_io_inRD; // @[core.scala 72:26]
  wire [31:0] exStage_io_inOperandA; // @[core.scala 72:26]
  wire [31:0] exStage_io_inOperandB; // @[core.scala 72:26]
  wire  exStage_io_inXcptInvalid; // @[core.scala 72:26]
  wire [4:0] exStage_io_outRD; // @[core.scala 72:26]
  wire [31:0] exStage_io_aluResult; // @[core.scala 72:26]
  wire  exStage_io_outXcptInvalid; // @[core.scala 72:26]
  wire  exBarrier_clock; // @[core.scala 73:26]
  wire  exBarrier_reset; // @[core.scala 73:26]
  wire [31:0] exBarrier_io_inAluResult; // @[core.scala 73:26]
  wire [4:0] exBarrier_io_inRD; // @[core.scala 73:26]
  wire  exBarrier_io_inXcptInvalid; // @[core.scala 73:26]
  wire [31:0] exBarrier_io_outAluResult; // @[core.scala 73:26]
  wire [4:0] exBarrier_io_outRD; // @[core.scala 73:26]
  wire  exBarrier_io_outXcptInvalid; // @[core.scala 73:26]
  wire  memBarrier_clock; // @[core.scala 75:26]
  wire  memBarrier_reset; // @[core.scala 75:26]
  wire [31:0] memBarrier_io_inAluResult; // @[core.scala 75:26]
  wire [4:0] memBarrier_io_inRD; // @[core.scala 75:26]
  wire  memBarrier_io_inXcptInvalid; // @[core.scala 75:26]
  wire [31:0] memBarrier_io_outAluResult; // @[core.scala 75:26]
  wire [4:0] memBarrier_io_outRD; // @[core.scala 75:26]
  wire  memBarrier_io_outXcptInvalid; // @[core.scala 75:26]
  wire [31:0] wbStage_io_aluResult; // @[core.scala 76:26]
  wire [4:0] wbStage_io_rd; // @[core.scala 76:26]
  wire  wbStage_io_inXcptInvalid; // @[core.scala 76:26]
  wire [4:0] wbStage_io_regFileReq_addr; // @[core.scala 76:26]
  wire [31:0] wbStage_io_regFileReq_data; // @[core.scala 76:26]
  wire  wbStage_io_regFileReq_wr_en; // @[core.scala 76:26]
  wire [31:0] wbStage_io_check_res; // @[core.scala 76:26]
  wire  wbStage_io_exception; // @[core.scala 76:26]
  wire  wbBarrier_clock; // @[core.scala 77:26]
  wire  wbBarrier_reset; // @[core.scala 77:26]
  wire [31:0] wbBarrier_io_inCheckRes; // @[core.scala 77:26]
  wire  wbBarrier_io_inXcptInvalid; // @[core.scala 77:26]
  wire [31:0] wbBarrier_io_outCheckRes; // @[core.scala 77:26]
  wire  wbBarrier_io_outXcptInvalid; // @[core.scala 77:26]
  wire [4:0] forwardingUnit_io_rs1_EX; // @[core.scala 78:30]
  wire [4:0] forwardingUnit_io_rs2_EX; // @[core.scala 78:30]
  wire [4:0] forwardingUnit_io_rd_MEM; // @[core.scala 78:30]
  wire [4:0] forwardingUnit_io_rd_WB; // @[core.scala 78:30]
  wire  forwardingUnit_io_wrEn_MEM; // @[core.scala 78:30]
  wire  forwardingUnit_io_wrEn_WB; // @[core.scala 78:30]
  wire [1:0] forwardingUnit_io_forwardA; // @[core.scala 78:30]
  wire [1:0] forwardingUnit_io_forwardB; // @[core.scala 78:30]
  wire  registerFile_clock; // @[core.scala 79:28]
  wire  registerFile_reset; // @[core.scala 79:28]
  wire [4:0] registerFile_io_req_1_addr; // @[core.scala 79:28]
  wire [31:0] registerFile_io_resp_1_data; // @[core.scala 79:28]
  wire [4:0] registerFile_io_req_2_addr; // @[core.scala 79:28]
  wire [31:0] registerFile_io_resp_2_data; // @[core.scala 79:28]
  wire [4:0] registerFile_io_req_3_addr; // @[core.scala 79:28]
  wire [31:0] registerFile_io_req_3_data; // @[core.scala 79:28]
  wire  registerFile_io_req_3_wr_en; // @[core.scala 79:28]
  wire [31:0] _GEN_0 = forwardingUnit_io_forwardA == 2'h1 ? memBarrier_io_outAluResult : idBarrier_io_outOperandA; // @[core.scala 117:19 122:49 123:21]
  wire [31:0] _GEN_2 = forwardingUnit_io_forwardB == 2'h1 ? memBarrier_io_outAluResult : idBarrier_io_outOperandB; // @[core.scala 118:19 128:49 129:21]
  IF ifStage ( // @[core.scala 68:26]
    .clock(ifStage_clock),
    .reset(ifStage_reset),
    .io_instr(ifStage_io_instr)
  );
  IFBarrier ifBarrier ( // @[core.scala 69:26]
    .clock(ifBarrier_clock),
    .reset(ifBarrier_reset),
    .io_inInstr(ifBarrier_io_inInstr),
    .io_outInstr(ifBarrier_io_outInstr)
  );
  ID idStage ( // @[core.scala 70:26]
    .io_instr(idStage_io_instr),
    .io_regFileReq_A_addr(idStage_io_regFileReq_A_addr),
    .io_regFileResp_A_data(idStage_io_regFileResp_A_data),
    .io_regFileReq_B_addr(idStage_io_regFileReq_B_addr),
    .io_regFileResp_B_data(idStage_io_regFileResp_B_data),
    .io_uop(idStage_io_uop),
    .io_rd(idStage_io_rd),
    .io_rs1(idStage_io_rs1),
    .io_rs2(idStage_io_rs2),
    .io_operandA(idStage_io_operandA),
    .io_operandB(idStage_io_operandB),
    .io_XcptInvalid(idStage_io_XcptInvalid)
  );
  IDBarrier idBarrier ( // @[core.scala 71:26]
    .clock(idBarrier_clock),
    .reset(idBarrier_reset),
    .io_inUOP(idBarrier_io_inUOP),
    .io_inRD(idBarrier_io_inRD),
    .io_inOperandA(idBarrier_io_inOperandA),
    .io_inOperandB(idBarrier_io_inOperandB),
    .io_inXcptInvalid(idBarrier_io_inXcptInvalid),
    .io_inRS1(idBarrier_io_inRS1),
    .io_inRS2(idBarrier_io_inRS2),
    .io_outRS1(idBarrier_io_outRS1),
    .io_outRS2(idBarrier_io_outRS2),
    .io_outUOP(idBarrier_io_outUOP),
    .io_outRD(idBarrier_io_outRD),
    .io_outOperandA(idBarrier_io_outOperandA),
    .io_outOperandB(idBarrier_io_outOperandB),
    .io_outXcptInvalid(idBarrier_io_outXcptInvalid)
  );
  EX exStage ( // @[core.scala 72:26]
    .io_inUOP(exStage_io_inUOP),
    .io_inRD(exStage_io_inRD),
    .io_inOperandA(exStage_io_inOperandA),
    .io_inOperandB(exStage_io_inOperandB),
    .io_inXcptInvalid(exStage_io_inXcptInvalid),
    .io_outRD(exStage_io_outRD),
    .io_aluResult(exStage_io_aluResult),
    .io_outXcptInvalid(exStage_io_outXcptInvalid)
  );
  EXBarrier exBarrier ( // @[core.scala 73:26]
    .clock(exBarrier_clock),
    .reset(exBarrier_reset),
    .io_inAluResult(exBarrier_io_inAluResult),
    .io_inRD(exBarrier_io_inRD),
    .io_inXcptInvalid(exBarrier_io_inXcptInvalid),
    .io_outAluResult(exBarrier_io_outAluResult),
    .io_outRD(exBarrier_io_outRD),
    .io_outXcptInvalid(exBarrier_io_outXcptInvalid)
  );
  EXBarrier memBarrier ( // @[core.scala 75:26]
    .clock(memBarrier_clock),
    .reset(memBarrier_reset),
    .io_inAluResult(memBarrier_io_inAluResult),
    .io_inRD(memBarrier_io_inRD),
    .io_inXcptInvalid(memBarrier_io_inXcptInvalid),
    .io_outAluResult(memBarrier_io_outAluResult),
    .io_outRD(memBarrier_io_outRD),
    .io_outXcptInvalid(memBarrier_io_outXcptInvalid)
  );
  WB wbStage ( // @[core.scala 76:26]
    .io_aluResult(wbStage_io_aluResult),
    .io_rd(wbStage_io_rd),
    .io_inXcptInvalid(wbStage_io_inXcptInvalid),
    .io_regFileReq_addr(wbStage_io_regFileReq_addr),
    .io_regFileReq_data(wbStage_io_regFileReq_data),
    .io_regFileReq_wr_en(wbStage_io_regFileReq_wr_en),
    .io_check_res(wbStage_io_check_res),
    .io_exception(wbStage_io_exception)
  );
  WBBarrier wbBarrier ( // @[core.scala 77:26]
    .clock(wbBarrier_clock),
    .reset(wbBarrier_reset),
    .io_inCheckRes(wbBarrier_io_inCheckRes),
    .io_inXcptInvalid(wbBarrier_io_inXcptInvalid),
    .io_outCheckRes(wbBarrier_io_outCheckRes),
    .io_outXcptInvalid(wbBarrier_io_outXcptInvalid)
  );
  ForwardingUnit forwardingUnit ( // @[core.scala 78:30]
    .io_rs1_EX(forwardingUnit_io_rs1_EX),
    .io_rs2_EX(forwardingUnit_io_rs2_EX),
    .io_rd_MEM(forwardingUnit_io_rd_MEM),
    .io_rd_WB(forwardingUnit_io_rd_WB),
    .io_wrEn_MEM(forwardingUnit_io_wrEn_MEM),
    .io_wrEn_WB(forwardingUnit_io_wrEn_WB),
    .io_forwardA(forwardingUnit_io_forwardA),
    .io_forwardB(forwardingUnit_io_forwardB)
  );
  regFile registerFile ( // @[core.scala 79:28]
    .clock(registerFile_clock),
    .reset(registerFile_reset),
    .io_req_1_addr(registerFile_io_req_1_addr),
    .io_resp_1_data(registerFile_io_resp_1_data),
    .io_req_2_addr(registerFile_io_req_2_addr),
    .io_resp_2_data(registerFile_io_resp_2_data),
    .io_req_3_addr(registerFile_io_req_3_addr),
    .io_req_3_data(registerFile_io_req_3_data),
    .io_req_3_wr_en(registerFile_io_req_3_wr_en)
  );
  assign io_check_res = wbBarrier_io_outCheckRes; // @[core.scala 162:16]
  assign io_exception = wbBarrier_io_outXcptInvalid; // @[core.scala 163:16]
  assign ifStage_clock = clock;
  assign ifStage_reset = reset;
  assign ifBarrier_clock = clock;
  assign ifBarrier_reset = reset;
  assign ifBarrier_io_inInstr = ifStage_io_instr; // @[core.scala 82:24]
  assign idStage_io_instr = ifBarrier_io_outInstr; // @[core.scala 85:20]
  assign idStage_io_regFileResp_A_data = registerFile_io_resp_1_data; // @[core.scala 89:28]
  assign idStage_io_regFileResp_B_data = registerFile_io_resp_2_data; // @[core.scala 92:28]
  assign idBarrier_clock = clock;
  assign idBarrier_reset = reset;
  assign idBarrier_io_inUOP = idStage_io_uop; // @[core.scala 95:30]
  assign idBarrier_io_inRD = idStage_io_rd; // @[core.scala 96:30]
  assign idBarrier_io_inOperandA = idStage_io_operandA; // @[core.scala 99:30]
  assign idBarrier_io_inOperandB = idStage_io_operandB; // @[core.scala 100:30]
  assign idBarrier_io_inXcptInvalid = idStage_io_XcptInvalid; // @[core.scala 101:30]
  assign idBarrier_io_inRS1 = idStage_io_rs1; // @[core.scala 97:30]
  assign idBarrier_io_inRS2 = idStage_io_rs2; // @[core.scala 98:30]
  assign exStage_io_inUOP = idBarrier_io_outUOP; // @[core.scala 133:28]
  assign exStage_io_inRD = idBarrier_io_outRD; // @[core.scala 134:28]
  assign exStage_io_inOperandA = forwardingUnit_io_forwardA == 2'h2 ? exBarrier_io_outAluResult : _GEN_0; // @[core.scala 120:42 121:21]
  assign exStage_io_inOperandB = forwardingUnit_io_forwardB == 2'h2 ? exBarrier_io_outAluResult : _GEN_2; // @[core.scala 126:42 127:21]
  assign exStage_io_inXcptInvalid = idBarrier_io_outXcptInvalid; // @[core.scala 137:28]
  assign exBarrier_clock = clock;
  assign exBarrier_reset = reset;
  assign exBarrier_io_inAluResult = exStage_io_aluResult; // @[core.scala 141:30]
  assign exBarrier_io_inRD = exStage_io_outRD; // @[core.scala 142:30]
  assign exBarrier_io_inXcptInvalid = exStage_io_outXcptInvalid; // @[core.scala 143:30]
  assign memBarrier_clock = clock;
  assign memBarrier_reset = reset;
  assign memBarrier_io_inAluResult = exBarrier_io_outAluResult; // @[core.scala 146:31]
  assign memBarrier_io_inRD = exBarrier_io_outRD; // @[core.scala 147:31]
  assign memBarrier_io_inXcptInvalid = exBarrier_io_outXcptInvalid; // @[core.scala 148:31]
  assign wbStage_io_aluResult = memBarrier_io_outAluResult; // @[core.scala 151:28]
  assign wbStage_io_rd = memBarrier_io_outRD; // @[core.scala 152:28]
  assign wbStage_io_inXcptInvalid = memBarrier_io_outXcptInvalid; // @[core.scala 153:28]
  assign wbBarrier_clock = clock;
  assign wbBarrier_reset = reset;
  assign wbBarrier_io_inCheckRes = wbStage_io_check_res; // @[core.scala 159:30]
  assign wbBarrier_io_inXcptInvalid = wbStage_io_exception; // @[core.scala 160:30]
  assign forwardingUnit_io_rs1_EX = idBarrier_io_outRS1; // @[core.scala 104:26]
  assign forwardingUnit_io_rs2_EX = idBarrier_io_outRS2; // @[core.scala 105:26]
  assign forwardingUnit_io_rd_MEM = exBarrier_io_outRD; // @[core.scala 107:26]
  assign forwardingUnit_io_rd_WB = memBarrier_io_outRD; // @[core.scala 108:26]
  assign forwardingUnit_io_wrEn_MEM = exBarrier_io_outRD != 5'h0 & ~exBarrier_io_outXcptInvalid; // @[core.scala 110:60]
  assign forwardingUnit_io_wrEn_WB = memBarrier_io_outRD != 5'h0 & ~memBarrier_io_outXcptInvalid; // @[core.scala 111:61]
  assign registerFile_clock = clock;
  assign registerFile_reset = reset;
  assign registerFile_io_req_1_addr = idStage_io_regFileReq_A_addr; // @[core.scala 88:25]
  assign registerFile_io_req_2_addr = idStage_io_regFileReq_B_addr; // @[core.scala 91:25]
  assign registerFile_io_req_3_addr = wbStage_io_regFileReq_addr; // @[core.scala 156:25]
  assign registerFile_io_req_3_data = wbStage_io_regFileReq_data; // @[core.scala 156:25]
  assign registerFile_io_req_3_wr_en = wbStage_io_regFileReq_wr_en; // @[core.scala 156:25]
endmodule
