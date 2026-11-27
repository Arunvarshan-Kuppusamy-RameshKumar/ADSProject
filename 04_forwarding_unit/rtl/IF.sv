module IF(
  input         clock,
  input         reset,
  output [31:0] io_instr
);
`ifdef RANDOMIZE_MEM_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  reg [31:0] IMem [0:4095]; // @[IFstage.scala 53:17]
  wire  IMem_io_instr_MPORT_en; // @[IFstage.scala 53:17]
  wire [11:0] IMem_io_instr_MPORT_addr; // @[IFstage.scala 53:17]
  wire [31:0] IMem_io_instr_MPORT_data; // @[IFstage.scala 53:17]
  reg [31:0] PC; // @[IFstage.scala 50:19]
  wire [31:0] _PC_T_1 = PC + 32'h4; // @[IFstage.scala 65:12]
  assign IMem_io_instr_MPORT_en = 1'h1;
  assign IMem_io_instr_MPORT_addr = PC[13:2];
  assign IMem_io_instr_MPORT_data = IMem[IMem_io_instr_MPORT_addr]; // @[IFstage.scala 53:17]
  assign io_instr = IMem_io_instr_MPORT_data; // @[IFstage.scala 62:12]
  always @(posedge clock) begin
    if (reset) begin // @[IFstage.scala 50:19]
      PC <= 32'h0; // @[IFstage.scala 50:19]
    end else begin
      PC <= _PC_T_1; // @[IFstage.scala 65:6]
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
