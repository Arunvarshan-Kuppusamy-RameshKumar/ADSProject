module IF(
  input         clock,
  input         reset,
  input         io_redirect,
  input  [31:0] io_redirectPC,
  input         io_predictTaken,
  input  [31:0] io_predictedTarget,
  output [31:0] io_instr,
  output [31:0] io_pc,
  output        io_outPredictTaken,
  output [31:0] io_outPredictedTarget
);
`ifdef RANDOMIZE_MEM_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] IMem [0:4095]; // @[IFstage.scala 24:17]
  wire  IMem_io_instr_MPORT_en; // @[IFstage.scala 24:17]
  wire [11:0] IMem_io_instr_MPORT_addr; // @[IFstage.scala 24:17]
  wire [31:0] IMem_io_instr_MPORT_data; // @[IFstage.scala 24:17]
  reg [31:0] PC; // @[IFstage.scala 23:19]
  wire [31:0] _PC_T_1 = PC + 32'h4; // @[IFstage.scala 38:14]
  assign IMem_io_instr_MPORT_en = 1'h1;
  assign IMem_io_instr_MPORT_addr = PC[13:2];
  assign IMem_io_instr_MPORT_data = IMem[IMem_io_instr_MPORT_addr]; // @[IFstage.scala 24:17]
  assign io_instr = IMem_io_instr_MPORT_data; // @[IFstage.scala 27:12]
  assign io_pc = PC; // @[IFstage.scala 28:9]
  assign io_outPredictTaken = io_predictTaken; // @[IFstage.scala 29:22]
  assign io_outPredictedTarget = io_predictedTarget; // @[IFstage.scala 30:25]
  always @(posedge clock) begin
    if (reset) begin // @[IFstage.scala 23:19]
      PC <= 32'h0; // @[IFstage.scala 23:19]
    end else if (io_redirect) begin // @[IFstage.scala 33:21]
      PC <= io_redirectPC; // @[IFstage.scala 34:8]
    end else if (io_predictTaken) begin // @[IFstage.scala 35:31]
      PC <= io_predictedTarget; // @[IFstage.scala 36:8]
    end else begin
      PC <= _PC_T_1; // @[IFstage.scala 38:8]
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
`ifdef RANDOMIZE_MEM_INIT
  _RAND_0 = {1{`RANDOM}};
  for (initvar = 0; initvar < 4096; initvar = initvar+1)
    IMem[initvar] = _RAND_0[31:0];
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  PC = _RAND_1[31:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
