module PipelinedRV32Icore(
  input         clock,
  input         reset,
  output [31:0] io_check_res,
  output        io_exception,
  output [31:0] io_cycles,
  output [31:0] io_branches,
  output [31:0] io_correctPredictions,
  output [31:0] io_incorrectPredictions
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
`endif // RANDOMIZE_REG_INIT
  wire  ifStage_clock; // @[core.scala 16:23]
  wire  ifStage_reset; // @[core.scala 16:23]
  wire  ifStage_io_redirect; // @[core.scala 16:23]
  wire [31:0] ifStage_io_redirectPC; // @[core.scala 16:23]
  wire  ifStage_io_predictTaken; // @[core.scala 16:23]
  wire [31:0] ifStage_io_predictedTarget; // @[core.scala 16:23]
  wire [31:0] ifStage_io_instr; // @[core.scala 16:23]
  wire [31:0] ifStage_io_pc; // @[core.scala 16:23]
  wire  ifStage_io_outPredictTaken; // @[core.scala 16:23]
  wire [31:0] ifStage_io_outPredictedTarget; // @[core.scala 16:23]
  wire  ifBarrier_clock; // @[core.scala 16:67]
  wire  ifBarrier_reset; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_inInstr; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_inPC; // @[core.scala 16:67]
  wire  ifBarrier_io_inPredictTaken; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_inPredictedTarget; // @[core.scala 16:67]
  wire  ifBarrier_io_flush; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_outInstr; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_outPC; // @[core.scala 16:67]
  wire  ifBarrier_io_outPredictTaken; // @[core.scala 16:67]
  wire [31:0] ifBarrier_io_outPredictedTarget; // @[core.scala 16:67]
  wire [31:0] idStage_io_instr; // @[core.scala 17:23]
  wire [31:0] idStage_io_pc; // @[core.scala 17:23]
  wire [4:0] idStage_io_regFileReq_A_addr; // @[core.scala 17:23]
  wire [31:0] idStage_io_regFileResp_A_data; // @[core.scala 17:23]
  wire [4:0] idStage_io_regFileReq_B_addr; // @[core.scala 17:23]
  wire [31:0] idStage_io_regFileResp_B_data; // @[core.scala 17:23]
  wire [4:0] idStage_io_uop; // @[core.scala 17:23]
  wire [4:0] idStage_io_rd; // @[core.scala 17:23]
  wire [4:0] idStage_io_rs1; // @[core.scala 17:23]
  wire [4:0] idStage_io_rs2; // @[core.scala 17:23]
  wire [31:0] idStage_io_operandA; // @[core.scala 17:23]
  wire [31:0] idStage_io_operandB; // @[core.scala 17:23]
  wire [31:0] idStage_io_outPC; // @[core.scala 17:23]
  wire [31:0] idStage_io_immI; // @[core.scala 17:23]
  wire [31:0] idStage_io_immB; // @[core.scala 17:23]
  wire [31:0] idStage_io_immJ; // @[core.scala 17:23]
  wire  idStage_io_XcptInvalid; // @[core.scala 17:23]
  wire  idBarrier_clock; // @[core.scala 17:55]
  wire  idBarrier_reset; // @[core.scala 17:55]
  wire  idBarrier_io_flush; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_inUOP; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_inRD; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_inRS1; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_inRS2; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inOperandA; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inOperandB; // @[core.scala 17:55]
  wire  idBarrier_io_inXcptInvalid; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inPC; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inImmI; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inImmB; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inImmJ; // @[core.scala 17:55]
  wire  idBarrier_io_inPredictTaken; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_inPredictedTarget; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_outUOP; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_outRD; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_outRS1; // @[core.scala 17:55]
  wire [4:0] idBarrier_io_outRS2; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outOperandA; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outOperandB; // @[core.scala 17:55]
  wire  idBarrier_io_outXcptInvalid; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outPC; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outImmI; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outImmB; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outImmJ; // @[core.scala 17:55]
  wire  idBarrier_io_outPredictTaken; // @[core.scala 17:55]
  wire [31:0] idBarrier_io_outPredictedTarget; // @[core.scala 17:55]
  wire [4:0] exStage_io_inUOP; // @[core.scala 18:23]
  wire [4:0] exStage_io_inRD; // @[core.scala 18:23]
  wire [31:0] exStage_io_inOperandA; // @[core.scala 18:23]
  wire [31:0] exStage_io_inOperandB; // @[core.scala 18:23]
  wire  exStage_io_inXcptInvalid; // @[core.scala 18:23]
  wire [31:0] exStage_io_inPC; // @[core.scala 18:23]
  wire [31:0] exStage_io_inImmB; // @[core.scala 18:23]
  wire [31:0] exStage_io_inImmJ; // @[core.scala 18:23]
  wire [31:0] exStage_io_inImmI; // @[core.scala 18:23]
  wire  exStage_io_inPredictTaken; // @[core.scala 18:23]
  wire [31:0] exStage_io_inPredictedTarget; // @[core.scala 18:23]
  wire [4:0] exStage_io_outRD; // @[core.scala 18:23]
  wire [31:0] exStage_io_aluResult; // @[core.scala 18:23]
  wire  exStage_io_outXcptInvalid; // @[core.scala 18:23]
  wire  exStage_io_redirect; // @[core.scala 18:23]
  wire [31:0] exStage_io_redirectPC; // @[core.scala 18:23]
  wire  exStage_io_btbUpdate; // @[core.scala 18:23]
  wire [31:0] exStage_io_btbPC; // @[core.scala 18:23]
  wire [31:0] exStage_io_btbTarget; // @[core.scala 18:23]
  wire  exStage_io_btbMispredicted; // @[core.scala 18:23]
  wire  exBarrier_clock; // @[core.scala 18:55]
  wire  exBarrier_reset; // @[core.scala 18:55]
  wire [31:0] exBarrier_io_inAluResult; // @[core.scala 18:55]
  wire [4:0] exBarrier_io_inRD; // @[core.scala 18:55]
  wire  exBarrier_io_inXcptInvalid; // @[core.scala 18:55]
  wire [31:0] exBarrier_io_outAluResult; // @[core.scala 18:55]
  wire [4:0] exBarrier_io_outRD; // @[core.scala 18:55]
  wire  exBarrier_io_outXcptInvalid; // @[core.scala 18:55]
  wire  memBarrier_clock; // @[core.scala 19:26]
  wire  memBarrier_reset; // @[core.scala 19:26]
  wire [31:0] memBarrier_io_inAluResult; // @[core.scala 19:26]
  wire [4:0] memBarrier_io_inRD; // @[core.scala 19:26]
  wire  memBarrier_io_inXcptInvalid; // @[core.scala 19:26]
  wire [31:0] memBarrier_io_outAluResult; // @[core.scala 19:26]
  wire [4:0] memBarrier_io_outRD; // @[core.scala 19:26]
  wire  memBarrier_io_outXcptInvalid; // @[core.scala 19:26]
  wire [31:0] wbStage_io_aluResult; // @[core.scala 19:64]
  wire [4:0] wbStage_io_rd; // @[core.scala 19:64]
  wire  wbStage_io_inXcptInvalid; // @[core.scala 19:64]
  wire [4:0] wbStage_io_regFileReq_addr; // @[core.scala 19:64]
  wire [31:0] wbStage_io_regFileReq_data; // @[core.scala 19:64]
  wire  wbStage_io_regFileReq_wr_en; // @[core.scala 19:64]
  wire [31:0] wbStage_io_check_res; // @[core.scala 19:64]
  wire  wbStage_io_exception; // @[core.scala 19:64]
  wire  wbBarrier_clock; // @[core.scala 20:25]
  wire  wbBarrier_reset; // @[core.scala 20:25]
  wire [31:0] wbBarrier_io_inCheckRes; // @[core.scala 20:25]
  wire  wbBarrier_io_inXcptInvalid; // @[core.scala 20:25]
  wire [31:0] wbBarrier_io_outCheckRes; // @[core.scala 20:25]
  wire  wbBarrier_io_outXcptInvalid; // @[core.scala 20:25]
  wire [4:0] forwardingUnit_io_rs1_EX; // @[core.scala 20:69]
  wire [4:0] forwardingUnit_io_rs2_EX; // @[core.scala 20:69]
  wire [4:0] forwardingUnit_io_rd_MEM; // @[core.scala 20:69]
  wire [4:0] forwardingUnit_io_rd_WB; // @[core.scala 20:69]
  wire  forwardingUnit_io_wrEn_MEM; // @[core.scala 20:69]
  wire  forwardingUnit_io_wrEn_WB; // @[core.scala 20:69]
  wire [1:0] forwardingUnit_io_forwardA; // @[core.scala 20:69]
  wire [1:0] forwardingUnit_io_forwardB; // @[core.scala 20:69]
  wire  registerFile_clock; // @[core.scala 21:28]
  wire  registerFile_reset; // @[core.scala 21:28]
  wire [4:0] registerFile_io_req_1_addr; // @[core.scala 21:28]
  wire [31:0] registerFile_io_resp_1_data; // @[core.scala 21:28]
  wire [4:0] registerFile_io_req_2_addr; // @[core.scala 21:28]
  wire [31:0] registerFile_io_resp_2_data; // @[core.scala 21:28]
  wire [4:0] registerFile_io_req_3_addr; // @[core.scala 21:28]
  wire [31:0] registerFile_io_req_3_data; // @[core.scala 21:28]
  wire  registerFile_io_req_3_wr_en; // @[core.scala 21:28]
  wire  btb_clock; // @[core.scala 21:59]
  wire  btb_reset; // @[core.scala 21:59]
  wire [31:0] btb_io_PC; // @[core.scala 21:59]
  wire  btb_io_update; // @[core.scala 21:59]
  wire [31:0] btb_io_updatePC; // @[core.scala 21:59]
  wire [31:0] btb_io_updateTarget; // @[core.scala 21:59]
  wire  btb_io_mispredicted; // @[core.scala 21:59]
  wire  btb_io_valid; // @[core.scala 21:59]
  wire [31:0] btb_io_target; // @[core.scala 21:59]
  wire  btb_io_predictTaken; // @[core.scala 21:59]
  wire [31:0] _GEN_0 = forwardingUnit_io_forwardA == 2'h1 ? memBarrier_io_outAluResult : idBarrier_io_outOperandA; // @[core.scala 57:{51,62}]
  wire [31:0] _GEN_2 = forwardingUnit_io_forwardB == 2'h1 ? memBarrier_io_outAluResult : idBarrier_io_outOperandB; // @[core.scala 59:{51,62}]
  reg [31:0] cycleCount; // @[core.scala 79:27]
  reg [31:0] branchCount; // @[core.scala 80:28]
  reg [31:0] correctCount; // @[core.scala 81:29]
  reg [31:0] incorrectCount; // @[core.scala 82:31]
  wire [31:0] _cycleCount_T_1 = cycleCount + 32'h1; // @[core.scala 83:28]
  wire [31:0] _branchCount_T_1 = branchCount + 32'h1; // @[core.scala 85:32]
  wire [31:0] _incorrectCount_T_1 = incorrectCount + 32'h1; // @[core.scala 87:40]
  wire [31:0] _correctCount_T_1 = correctCount + 32'h1; // @[core.scala 89:36]
  IF ifStage ( // @[core.scala 16:23]
    .clock(ifStage_clock),
    .reset(ifStage_reset),
    .io_redirect(ifStage_io_redirect),
    .io_redirectPC(ifStage_io_redirectPC),
    .io_predictTaken(ifStage_io_predictTaken),
    .io_predictedTarget(ifStage_io_predictedTarget),
    .io_instr(ifStage_io_instr),
    .io_pc(ifStage_io_pc),
    .io_outPredictTaken(ifStage_io_outPredictTaken),
    .io_outPredictedTarget(ifStage_io_outPredictedTarget)
  );
  IFBarrier ifBarrier ( // @[core.scala 16:67]
    .clock(ifBarrier_clock),
    .reset(ifBarrier_reset),
    .io_inInstr(ifBarrier_io_inInstr),
    .io_inPC(ifBarrier_io_inPC),
    .io_inPredictTaken(ifBarrier_io_inPredictTaken),
    .io_inPredictedTarget(ifBarrier_io_inPredictedTarget),
    .io_flush(ifBarrier_io_flush),
    .io_outInstr(ifBarrier_io_outInstr),
    .io_outPC(ifBarrier_io_outPC),
    .io_outPredictTaken(ifBarrier_io_outPredictTaken),
    .io_outPredictedTarget(ifBarrier_io_outPredictedTarget)
  );
  ID idStage ( // @[core.scala 17:23]
    .io_instr(idStage_io_instr),
    .io_pc(idStage_io_pc),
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
    .io_outPC(idStage_io_outPC),
    .io_immI(idStage_io_immI),
    .io_immB(idStage_io_immB),
    .io_immJ(idStage_io_immJ),
    .io_XcptInvalid(idStage_io_XcptInvalid)
  );
  IDBarrier idBarrier ( // @[core.scala 17:55]
    .clock(idBarrier_clock),
    .reset(idBarrier_reset),
    .io_flush(idBarrier_io_flush),
    .io_inUOP(idBarrier_io_inUOP),
    .io_inRD(idBarrier_io_inRD),
    .io_inRS1(idBarrier_io_inRS1),
    .io_inRS2(idBarrier_io_inRS2),
    .io_inOperandA(idBarrier_io_inOperandA),
    .io_inOperandB(idBarrier_io_inOperandB),
    .io_inXcptInvalid(idBarrier_io_inXcptInvalid),
    .io_inPC(idBarrier_io_inPC),
    .io_inImmI(idBarrier_io_inImmI),
    .io_inImmB(idBarrier_io_inImmB),
    .io_inImmJ(idBarrier_io_inImmJ),
    .io_inPredictTaken(idBarrier_io_inPredictTaken),
    .io_inPredictedTarget(idBarrier_io_inPredictedTarget),
    .io_outUOP(idBarrier_io_outUOP),
    .io_outRD(idBarrier_io_outRD),
    .io_outRS1(idBarrier_io_outRS1),
    .io_outRS2(idBarrier_io_outRS2),
    .io_outOperandA(idBarrier_io_outOperandA),
    .io_outOperandB(idBarrier_io_outOperandB),
    .io_outXcptInvalid(idBarrier_io_outXcptInvalid),
    .io_outPC(idBarrier_io_outPC),
    .io_outImmI(idBarrier_io_outImmI),
    .io_outImmB(idBarrier_io_outImmB),
    .io_outImmJ(idBarrier_io_outImmJ),
    .io_outPredictTaken(idBarrier_io_outPredictTaken),
    .io_outPredictedTarget(idBarrier_io_outPredictedTarget)
  );
  EX exStage ( // @[core.scala 18:23]
    .io_inUOP(exStage_io_inUOP),
    .io_inRD(exStage_io_inRD),
    .io_inOperandA(exStage_io_inOperandA),
    .io_inOperandB(exStage_io_inOperandB),
    .io_inXcptInvalid(exStage_io_inXcptInvalid),
    .io_inPC(exStage_io_inPC),
    .io_inImmB(exStage_io_inImmB),
    .io_inImmJ(exStage_io_inImmJ),
    .io_inImmI(exStage_io_inImmI),
    .io_inPredictTaken(exStage_io_inPredictTaken),
    .io_inPredictedTarget(exStage_io_inPredictedTarget),
    .io_outRD(exStage_io_outRD),
    .io_aluResult(exStage_io_aluResult),
    .io_outXcptInvalid(exStage_io_outXcptInvalid),
    .io_redirect(exStage_io_redirect),
    .io_redirectPC(exStage_io_redirectPC),
    .io_btbUpdate(exStage_io_btbUpdate),
    .io_btbPC(exStage_io_btbPC),
    .io_btbTarget(exStage_io_btbTarget),
    .io_btbMispredicted(exStage_io_btbMispredicted)
  );
  EXBarrier exBarrier ( // @[core.scala 18:55]
    .clock(exBarrier_clock),
    .reset(exBarrier_reset),
    .io_inAluResult(exBarrier_io_inAluResult),
    .io_inRD(exBarrier_io_inRD),
    .io_inXcptInvalid(exBarrier_io_inXcptInvalid),
    .io_outAluResult(exBarrier_io_outAluResult),
    .io_outRD(exBarrier_io_outRD),
    .io_outXcptInvalid(exBarrier_io_outXcptInvalid)
  );
  EXBarrier memBarrier ( // @[core.scala 19:26]
    .clock(memBarrier_clock),
    .reset(memBarrier_reset),
    .io_inAluResult(memBarrier_io_inAluResult),
    .io_inRD(memBarrier_io_inRD),
    .io_inXcptInvalid(memBarrier_io_inXcptInvalid),
    .io_outAluResult(memBarrier_io_outAluResult),
    .io_outRD(memBarrier_io_outRD),
    .io_outXcptInvalid(memBarrier_io_outXcptInvalid)
  );
  WB wbStage ( // @[core.scala 19:64]
    .io_aluResult(wbStage_io_aluResult),
    .io_rd(wbStage_io_rd),
    .io_inXcptInvalid(wbStage_io_inXcptInvalid),
    .io_regFileReq_addr(wbStage_io_regFileReq_addr),
    .io_regFileReq_data(wbStage_io_regFileReq_data),
    .io_regFileReq_wr_en(wbStage_io_regFileReq_wr_en),
    .io_check_res(wbStage_io_check_res),
    .io_exception(wbStage_io_exception)
  );
  WBBarrier wbBarrier ( // @[core.scala 20:25]
    .clock(wbBarrier_clock),
    .reset(wbBarrier_reset),
    .io_inCheckRes(wbBarrier_io_inCheckRes),
    .io_inXcptInvalid(wbBarrier_io_inXcptInvalid),
    .io_outCheckRes(wbBarrier_io_outCheckRes),
    .io_outXcptInvalid(wbBarrier_io_outXcptInvalid)
  );
  ForwardingUnit forwardingUnit ( // @[core.scala 20:69]
    .io_rs1_EX(forwardingUnit_io_rs1_EX),
    .io_rs2_EX(forwardingUnit_io_rs2_EX),
    .io_rd_MEM(forwardingUnit_io_rd_MEM),
    .io_rd_WB(forwardingUnit_io_rd_WB),
    .io_wrEn_MEM(forwardingUnit_io_wrEn_MEM),
    .io_wrEn_WB(forwardingUnit_io_wrEn_WB),
    .io_forwardA(forwardingUnit_io_forwardA),
    .io_forwardB(forwardingUnit_io_forwardB)
  );
  regFile registerFile ( // @[core.scala 21:28]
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
  BTB btb ( // @[core.scala 21:59]
    .clock(btb_clock),
    .reset(btb_reset),
    .io_PC(btb_io_PC),
    .io_update(btb_io_update),
    .io_updatePC(btb_io_updatePC),
    .io_updateTarget(btb_io_updateTarget),
    .io_mispredicted(btb_io_mispredicted),
    .io_valid(btb_io_valid),
    .io_target(btb_io_target),
    .io_predictTaken(btb_io_predictTaken)
  );
  assign io_check_res = wbBarrier_io_outCheckRes; // @[core.scala 75:16]
  assign io_exception = wbBarrier_io_outXcptInvalid; // @[core.scala 75:58]
  assign io_cycles = cycleCount; // @[core.scala 92:13]
  assign io_branches = branchCount; // @[core.scala 93:15]
  assign io_correctPredictions = correctCount; // @[core.scala 94:25]
  assign io_incorrectPredictions = incorrectCount; // @[core.scala 95:27]
  assign ifStage_clock = clock;
  assign ifStage_reset = reset;
  assign ifStage_io_redirect = exStage_io_redirect; // @[core.scala 29:23]
  assign ifStage_io_redirectPC = exStage_io_redirectPC; // @[core.scala 30:25]
  assign ifStage_io_predictTaken = btb_io_valid & btb_io_predictTaken; // @[core.scala 32:59]
  assign ifStage_io_predictedTarget = btb_io_target; // @[core.scala 33:30]
  assign ifBarrier_clock = clock;
  assign ifBarrier_reset = reset;
  assign ifBarrier_io_inInstr = ifStage_io_instr; // @[core.scala 34:24]
  assign ifBarrier_io_inPC = ifStage_io_pc; // @[core.scala 34:63]
  assign ifBarrier_io_inPredictTaken = ifStage_io_outPredictTaken; // @[core.scala 35:31]
  assign ifBarrier_io_inPredictedTarget = ifStage_io_outPredictedTarget; // @[core.scala 36:34]
  assign ifBarrier_io_flush = exStage_io_redirect; // @[core.scala 37:22]
  assign idStage_io_instr = ifBarrier_io_outInstr; // @[core.scala 39:20]
  assign idStage_io_pc = ifBarrier_io_outPC; // @[core.scala 39:60]
  assign idStage_io_regFileResp_A_data = registerFile_io_resp_1_data; // @[core.scala 40:78]
  assign idStage_io_regFileResp_B_data = registerFile_io_resp_2_data; // @[core.scala 41:78]
  assign idBarrier_clock = clock;
  assign idBarrier_reset = reset;
  assign idBarrier_io_flush = exStage_io_redirect; // @[core.scala 42:22]
  assign idBarrier_io_inUOP = idStage_io_uop; // @[core.scala 43:22]
  assign idBarrier_io_inRD = idStage_io_rd; // @[core.scala 43:59]
  assign idBarrier_io_inRS1 = idStage_io_rs1; // @[core.scala 44:22]
  assign idBarrier_io_inRS2 = idStage_io_rs2; // @[core.scala 44:60]
  assign idBarrier_io_inOperandA = idStage_io_operandA; // @[core.scala 45:27]
  assign idBarrier_io_inOperandB = idStage_io_operandB; // @[core.scala 45:75]
  assign idBarrier_io_inXcptInvalid = idStage_io_XcptInvalid; // @[core.scala 46:69]
  assign idBarrier_io_inPC = idStage_io_outPC; // @[core.scala 46:21]
  assign idBarrier_io_inImmI = idStage_io_immI; // @[core.scala 47:23]
  assign idBarrier_io_inImmB = idStage_io_immB; // @[core.scala 47:63]
  assign idBarrier_io_inImmJ = idStage_io_immJ; // @[core.scala 47:103]
  assign idBarrier_io_inPredictTaken = ifBarrier_io_outPredictTaken; // @[core.scala 48:31]
  assign idBarrier_io_inPredictedTarget = ifBarrier_io_outPredictedTarget; // @[core.scala 49:34]
  assign exStage_io_inUOP = idBarrier_io_outUOP; // @[core.scala 61:20]
  assign exStage_io_inRD = idBarrier_io_outRD; // @[core.scala 61:60]
  assign exStage_io_inOperandA = forwardingUnit_io_forwardA == 2'h2 ? exBarrier_io_outAluResult : _GEN_0; // @[core.scala 56:{44,55}]
  assign exStage_io_inOperandB = forwardingUnit_io_forwardB == 2'h2 ? exBarrier_io_outAluResult : _GEN_2; // @[core.scala 58:{44,55}]
  assign exStage_io_inXcptInvalid = idBarrier_io_outXcptInvalid; // @[core.scala 63:28]
  assign exStage_io_inPC = idBarrier_io_outPC; // @[core.scala 63:76]
  assign exStage_io_inImmB = idBarrier_io_outImmB; // @[core.scala 64:64]
  assign exStage_io_inImmJ = idBarrier_io_outImmJ; // @[core.scala 64:107]
  assign exStage_io_inImmI = idBarrier_io_outImmI; // @[core.scala 64:21]
  assign exStage_io_inPredictTaken = idBarrier_io_outPredictTaken; // @[core.scala 65:29]
  assign exStage_io_inPredictedTarget = idBarrier_io_outPredictedTarget; // @[core.scala 66:32]
  assign exBarrier_clock = clock;
  assign exBarrier_reset = reset;
  assign exBarrier_io_inAluResult = exStage_io_aluResult; // @[core.scala 67:28]
  assign exBarrier_io_inRD = exStage_io_outRD; // @[core.scala 67:71]
  assign exBarrier_io_inXcptInvalid = exStage_io_outXcptInvalid; // @[core.scala 68:30]
  assign memBarrier_clock = clock;
  assign memBarrier_reset = reset;
  assign memBarrier_io_inAluResult = exBarrier_io_outAluResult; // @[core.scala 69:29]
  assign memBarrier_io_inRD = exBarrier_io_outRD; // @[core.scala 69:78]
  assign memBarrier_io_inXcptInvalid = exBarrier_io_outXcptInvalid; // @[core.scala 70:31]
  assign wbStage_io_aluResult = memBarrier_io_outAluResult; // @[core.scala 71:24]
  assign wbStage_io_rd = memBarrier_io_outRD; // @[core.scala 71:69]
  assign wbStage_io_inXcptInvalid = memBarrier_io_outXcptInvalid; // @[core.scala 72:28]
  assign wbBarrier_clock = clock;
  assign wbBarrier_reset = reset;
  assign wbBarrier_io_inCheckRes = wbStage_io_check_res; // @[core.scala 74:27]
  assign wbBarrier_io_inXcptInvalid = wbStage_io_exception; // @[core.scala 74:79]
  assign forwardingUnit_io_rs1_EX = idBarrier_io_outRS1; // @[core.scala 51:28]
  assign forwardingUnit_io_rs2_EX = idBarrier_io_outRS2; // @[core.scala 51:77]
  assign forwardingUnit_io_rd_MEM = exBarrier_io_outRD; // @[core.scala 52:28]
  assign forwardingUnit_io_rd_WB = memBarrier_io_outRD; // @[core.scala 52:75]
  assign forwardingUnit_io_wrEn_MEM = exBarrier_io_outRD != 5'h0 & ~exBarrier_io_outXcptInvalid; // @[core.scala 53:60]
  assign forwardingUnit_io_wrEn_WB = memBarrier_io_outRD != 5'h0 & ~memBarrier_io_outXcptInvalid; // @[core.scala 54:60]
  assign registerFile_clock = clock;
  assign registerFile_reset = reset;
  assign registerFile_io_req_1_addr = idStage_io_regFileReq_A_addr; // @[core.scala 40:25]
  assign registerFile_io_req_2_addr = idStage_io_regFileReq_B_addr; // @[core.scala 41:25]
  assign registerFile_io_req_3_addr = wbStage_io_regFileReq_addr; // @[core.scala 73:25]
  assign registerFile_io_req_3_data = wbStage_io_regFileReq_data; // @[core.scala 73:25]
  assign registerFile_io_req_3_wr_en = wbStage_io_regFileReq_wr_en; // @[core.scala 73:25]
  assign btb_clock = clock;
  assign btb_reset = reset;
  assign btb_io_PC = ifStage_io_pc; // @[core.scala 23:13]
  assign btb_io_update = exStage_io_btbUpdate; // @[core.scala 24:17]
  assign btb_io_updatePC = exStage_io_btbPC; // @[core.scala 25:19]
  assign btb_io_updateTarget = exStage_io_btbTarget; // @[core.scala 26:23]
  assign btb_io_mispredicted = exStage_io_btbMispredicted; // @[core.scala 27:23]
  always @(posedge clock) begin
    if (reset) begin // @[core.scala 79:27]
      cycleCount <= 32'h0; // @[core.scala 79:27]
    end else begin
      cycleCount <= _cycleCount_T_1; // @[core.scala 83:14]
    end
    if (reset) begin // @[core.scala 80:28]
      branchCount <= 32'h0; // @[core.scala 80:28]
    end else if (exStage_io_btbUpdate) begin // @[core.scala 84:30]
      branchCount <= _branchCount_T_1; // @[core.scala 85:17]
    end
    if (reset) begin // @[core.scala 81:29]
      correctCount <= 32'h0; // @[core.scala 81:29]
    end else if (exStage_io_btbUpdate) begin // @[core.scala 84:30]
      if (!(exStage_io_redirect)) begin // @[core.scala 86:31]
        correctCount <= _correctCount_T_1; // @[core.scala 89:20]
      end
    end
    if (reset) begin // @[core.scala 82:31]
      incorrectCount <= 32'h0; // @[core.scala 82:31]
    end else if (exStage_io_btbUpdate) begin // @[core.scala 84:30]
      if (exStage_io_redirect) begin // @[core.scala 86:31]
        incorrectCount <= _incorrectCount_T_1; // @[core.scala 87:22]
      end
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  cycleCount = _RAND_0[31:0];
  _RAND_1 = {1{`RANDOM}};
  branchCount = _RAND_1[31:0];
  _RAND_2 = {1{`RANDOM}};
  correctCount = _RAND_2[31:0];
  _RAND_3 = {1{`RANDOM}};
  incorrectCount = _RAND_3[31:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
