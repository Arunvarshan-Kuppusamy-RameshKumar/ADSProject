module BTB(
  input         clock,
  input         reset,
  input  [31:0] io_PC,
  input         io_update,
  input  [31:0] io_updatePC,
  input  [31:0] io_updateTarget,
  input         io_mispredicted,
  output        io_valid,
  output [31:0] io_target,
  output        io_predictTaken
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_10;
  reg [31:0] _RAND_11;
  reg [31:0] _RAND_12;
  reg [31:0] _RAND_13;
  reg [31:0] _RAND_14;
  reg [31:0] _RAND_15;
  reg [31:0] _RAND_16;
  reg [31:0] _RAND_17;
  reg [31:0] _RAND_18;
  reg [31:0] _RAND_19;
  reg [31:0] _RAND_20;
  reg [31:0] _RAND_21;
  reg [31:0] _RAND_22;
  reg [31:0] _RAND_23;
  reg [31:0] _RAND_24;
  reg [31:0] _RAND_25;
  reg [31:0] _RAND_26;
  reg [31:0] _RAND_27;
  reg [31:0] _RAND_28;
  reg [31:0] _RAND_29;
  reg [31:0] _RAND_30;
  reg [31:0] _RAND_31;
  reg [31:0] _RAND_32;
  reg [31:0] _RAND_33;
  reg [31:0] _RAND_34;
  reg [31:0] _RAND_35;
  reg [31:0] _RAND_36;
  reg [31:0] _RAND_37;
  reg [31:0] _RAND_38;
  reg [31:0] _RAND_39;
  reg [31:0] _RAND_40;
  reg [31:0] _RAND_41;
  reg [31:0] _RAND_42;
  reg [31:0] _RAND_43;
  reg [31:0] _RAND_44;
  reg [31:0] _RAND_45;
  reg [31:0] _RAND_46;
  reg [31:0] _RAND_47;
  reg [31:0] _RAND_48;
  reg [31:0] _RAND_49;
  reg [31:0] _RAND_50;
  reg [31:0] _RAND_51;
  reg [31:0] _RAND_52;
  reg [31:0] _RAND_53;
  reg [31:0] _RAND_54;
  reg [31:0] _RAND_55;
  reg [31:0] _RAND_56;
  reg [31:0] _RAND_57;
  reg [31:0] _RAND_58;
  reg [31:0] _RAND_59;
  reg [31:0] _RAND_60;
  reg [31:0] _RAND_61;
  reg [31:0] _RAND_62;
  reg [31:0] _RAND_63;
  reg [31:0] _RAND_64;
  reg [31:0] _RAND_65;
  reg [31:0] _RAND_66;
  reg [31:0] _RAND_67;
  reg [31:0] _RAND_68;
  reg [31:0] _RAND_69;
  reg [31:0] _RAND_70;
  reg [31:0] _RAND_71;
`endif // RANDOMIZE_REG_INIT
  reg  validBits_0_0; // @[BTB.scala 26:26]
  reg  validBits_0_1; // @[BTB.scala 26:26]
  reg  validBits_1_0; // @[BTB.scala 26:26]
  reg  validBits_1_1; // @[BTB.scala 26:26]
  reg  validBits_2_0; // @[BTB.scala 26:26]
  reg  validBits_2_1; // @[BTB.scala 26:26]
  reg  validBits_3_0; // @[BTB.scala 26:26]
  reg  validBits_3_1; // @[BTB.scala 26:26]
  reg  validBits_4_0; // @[BTB.scala 26:26]
  reg  validBits_4_1; // @[BTB.scala 26:26]
  reg  validBits_5_0; // @[BTB.scala 26:26]
  reg  validBits_5_1; // @[BTB.scala 26:26]
  reg  validBits_6_0; // @[BTB.scala 26:26]
  reg  validBits_6_1; // @[BTB.scala 26:26]
  reg  validBits_7_0; // @[BTB.scala 26:26]
  reg  validBits_7_1; // @[BTB.scala 26:26]
  reg [26:0] tags_0_0; // @[BTB.scala 27:26]
  reg [26:0] tags_0_1; // @[BTB.scala 27:26]
  reg [26:0] tags_1_0; // @[BTB.scala 27:26]
  reg [26:0] tags_1_1; // @[BTB.scala 27:26]
  reg [26:0] tags_2_0; // @[BTB.scala 27:26]
  reg [26:0] tags_2_1; // @[BTB.scala 27:26]
  reg [26:0] tags_3_0; // @[BTB.scala 27:26]
  reg [26:0] tags_3_1; // @[BTB.scala 27:26]
  reg [26:0] tags_4_0; // @[BTB.scala 27:26]
  reg [26:0] tags_4_1; // @[BTB.scala 27:26]
  reg [26:0] tags_5_0; // @[BTB.scala 27:26]
  reg [26:0] tags_5_1; // @[BTB.scala 27:26]
  reg [26:0] tags_6_0; // @[BTB.scala 27:26]
  reg [26:0] tags_6_1; // @[BTB.scala 27:26]
  reg [26:0] tags_7_0; // @[BTB.scala 27:26]
  reg [26:0] tags_7_1; // @[BTB.scala 27:26]
  reg [31:0] targets_0_0; // @[BTB.scala 28:26]
  reg [31:0] targets_0_1; // @[BTB.scala 28:26]
  reg [31:0] targets_1_0; // @[BTB.scala 28:26]
  reg [31:0] targets_1_1; // @[BTB.scala 28:26]
  reg [31:0] targets_2_0; // @[BTB.scala 28:26]
  reg [31:0] targets_2_1; // @[BTB.scala 28:26]
  reg [31:0] targets_3_0; // @[BTB.scala 28:26]
  reg [31:0] targets_3_1; // @[BTB.scala 28:26]
  reg [31:0] targets_4_0; // @[BTB.scala 28:26]
  reg [31:0] targets_4_1; // @[BTB.scala 28:26]
  reg [31:0] targets_5_0; // @[BTB.scala 28:26]
  reg [31:0] targets_5_1; // @[BTB.scala 28:26]
  reg [31:0] targets_6_0; // @[BTB.scala 28:26]
  reg [31:0] targets_6_1; // @[BTB.scala 28:26]
  reg [31:0] targets_7_0; // @[BTB.scala 28:26]
  reg [31:0] targets_7_1; // @[BTB.scala 28:26]
  reg [1:0] counters_0_0; // @[BTB.scala 29:26]
  reg [1:0] counters_0_1; // @[BTB.scala 29:26]
  reg [1:0] counters_1_0; // @[BTB.scala 29:26]
  reg [1:0] counters_1_1; // @[BTB.scala 29:26]
  reg [1:0] counters_2_0; // @[BTB.scala 29:26]
  reg [1:0] counters_2_1; // @[BTB.scala 29:26]
  reg [1:0] counters_3_0; // @[BTB.scala 29:26]
  reg [1:0] counters_3_1; // @[BTB.scala 29:26]
  reg [1:0] counters_4_0; // @[BTB.scala 29:26]
  reg [1:0] counters_4_1; // @[BTB.scala 29:26]
  reg [1:0] counters_5_0; // @[BTB.scala 29:26]
  reg [1:0] counters_5_1; // @[BTB.scala 29:26]
  reg [1:0] counters_6_0; // @[BTB.scala 29:26]
  reg [1:0] counters_6_1; // @[BTB.scala 29:26]
  reg [1:0] counters_7_0; // @[BTB.scala 29:26]
  reg [1:0] counters_7_1; // @[BTB.scala 29:26]
  reg  lru_0; // @[BTB.scala 31:26]
  reg  lru_1; // @[BTB.scala 31:26]
  reg  lru_2; // @[BTB.scala 31:26]
  reg  lru_3; // @[BTB.scala 31:26]
  reg  lru_4; // @[BTB.scala 31:26]
  reg  lru_5; // @[BTB.scala 31:26]
  reg  lru_6; // @[BTB.scala 31:26]
  reg  lru_7; // @[BTB.scala 31:26]
  wire [2:0] lookupSet = io_PC[4:2]; // @[BTB.scala 33:24]
  wire [26:0] lookupTag = io_PC[31:5]; // @[BTB.scala 34:24]
  wire [26:0] _GEN_1 = 3'h1 == lookupSet ? tags_1_0 : tags_0_0; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_2 = 3'h2 == lookupSet ? tags_2_0 : _GEN_1; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_3 = 3'h3 == lookupSet ? tags_3_0 : _GEN_2; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_4 = 3'h4 == lookupSet ? tags_4_0 : _GEN_3; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_5 = 3'h5 == lookupSet ? tags_5_0 : _GEN_4; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_6 = 3'h6 == lookupSet ? tags_6_0 : _GEN_5; // @[BTB.scala 35:{60,60}]
  wire [26:0] _GEN_7 = 3'h7 == lookupSet ? tags_7_0 : _GEN_6; // @[BTB.scala 35:{60,60}]
  wire  _GEN_9 = 3'h1 == lookupSet ? validBits_1_0 : validBits_0_0; // @[BTB.scala 35:{38,38}]
  wire  _GEN_10 = 3'h2 == lookupSet ? validBits_2_0 : _GEN_9; // @[BTB.scala 35:{38,38}]
  wire  _GEN_11 = 3'h3 == lookupSet ? validBits_3_0 : _GEN_10; // @[BTB.scala 35:{38,38}]
  wire  _GEN_12 = 3'h4 == lookupSet ? validBits_4_0 : _GEN_11; // @[BTB.scala 35:{38,38}]
  wire  _GEN_13 = 3'h5 == lookupSet ? validBits_5_0 : _GEN_12; // @[BTB.scala 35:{38,38}]
  wire  _GEN_14 = 3'h6 == lookupSet ? validBits_6_0 : _GEN_13; // @[BTB.scala 35:{38,38}]
  wire  _GEN_15 = 3'h7 == lookupSet ? validBits_7_0 : _GEN_14; // @[BTB.scala 35:{38,38}]
  wire  hit0 = _GEN_15 & _GEN_7 == lookupTag; // @[BTB.scala 35:38]
  wire [26:0] _GEN_17 = 3'h1 == lookupSet ? tags_1_1 : tags_0_1; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_18 = 3'h2 == lookupSet ? tags_2_1 : _GEN_17; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_19 = 3'h3 == lookupSet ? tags_3_1 : _GEN_18; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_20 = 3'h4 == lookupSet ? tags_4_1 : _GEN_19; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_21 = 3'h5 == lookupSet ? tags_5_1 : _GEN_20; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_22 = 3'h6 == lookupSet ? tags_6_1 : _GEN_21; // @[BTB.scala 36:{60,60}]
  wire [26:0] _GEN_23 = 3'h7 == lookupSet ? tags_7_1 : _GEN_22; // @[BTB.scala 36:{60,60}]
  wire  _GEN_25 = 3'h1 == lookupSet ? validBits_1_1 : validBits_0_1; // @[BTB.scala 36:{38,38}]
  wire  _GEN_26 = 3'h2 == lookupSet ? validBits_2_1 : _GEN_25; // @[BTB.scala 36:{38,38}]
  wire  _GEN_27 = 3'h3 == lookupSet ? validBits_3_1 : _GEN_26; // @[BTB.scala 36:{38,38}]
  wire  _GEN_28 = 3'h4 == lookupSet ? validBits_4_1 : _GEN_27; // @[BTB.scala 36:{38,38}]
  wire  _GEN_29 = 3'h5 == lookupSet ? validBits_5_1 : _GEN_28; // @[BTB.scala 36:{38,38}]
  wire  _GEN_30 = 3'h6 == lookupSet ? validBits_6_1 : _GEN_29; // @[BTB.scala 36:{38,38}]
  wire  _GEN_31 = 3'h7 == lookupSet ? validBits_7_1 : _GEN_30; // @[BTB.scala 36:{38,38}]
  wire  hit1 = _GEN_31 & _GEN_23 == lookupTag; // @[BTB.scala 36:38]
  wire [31:0] _GEN_33 = 3'h1 == lookupSet ? targets_1_0 : targets_0_0; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_34 = 3'h2 == lookupSet ? targets_2_0 : _GEN_33; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_35 = 3'h3 == lookupSet ? targets_3_0 : _GEN_34; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_36 = 3'h4 == lookupSet ? targets_4_0 : _GEN_35; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_37 = 3'h5 == lookupSet ? targets_5_0 : _GEN_36; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_38 = 3'h6 == lookupSet ? targets_6_0 : _GEN_37; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_39 = 3'h7 == lookupSet ? targets_7_0 : _GEN_38; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_41 = 3'h1 == lookupSet ? targets_1_1 : targets_0_1; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_42 = 3'h2 == lookupSet ? targets_2_1 : _GEN_41; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_43 = 3'h3 == lookupSet ? targets_3_1 : _GEN_42; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_44 = 3'h4 == lookupSet ? targets_4_1 : _GEN_43; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_45 = 3'h5 == lookupSet ? targets_5_1 : _GEN_44; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_46 = 3'h6 == lookupSet ? targets_6_1 : _GEN_45; // @[BTB.scala 39:{19,19}]
  wire [31:0] _GEN_47 = 3'h7 == lookupSet ? targets_7_1 : _GEN_46; // @[BTB.scala 39:{19,19}]
  wire [1:0] _GEN_49 = 3'h1 == lookupSet ? counters_1_0 : counters_0_0; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_50 = 3'h2 == lookupSet ? counters_2_0 : _GEN_49; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_51 = 3'h3 == lookupSet ? counters_3_0 : _GEN_50; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_52 = 3'h4 == lookupSet ? counters_4_0 : _GEN_51; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_53 = 3'h5 == lookupSet ? counters_5_0 : _GEN_52; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_54 = 3'h6 == lookupSet ? counters_6_0 : _GEN_53; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_55 = 3'h7 == lookupSet ? counters_7_0 : _GEN_54; // @[BTB.scala 40:{54,54}]
  wire [1:0] _GEN_57 = 3'h1 == lookupSet ? counters_1_1 : counters_0_1; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_58 = 3'h2 == lookupSet ? counters_2_1 : _GEN_57; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_59 = 3'h3 == lookupSet ? counters_3_1 : _GEN_58; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_60 = 3'h4 == lookupSet ? counters_4_1 : _GEN_59; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_61 = 3'h5 == lookupSet ? counters_5_1 : _GEN_60; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_62 = 3'h6 == lookupSet ? counters_6_1 : _GEN_61; // @[BTB.scala 40:{81,81}]
  wire [1:0] _GEN_63 = 3'h7 == lookupSet ? counters_7_1 : _GEN_62; // @[BTB.scala 40:{81,81}]
  wire  _GEN_64 = 3'h0 == lookupSet | lru_0; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_65 = 3'h1 == lookupSet | lru_1; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_66 = 3'h2 == lookupSet | lru_2; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_67 = 3'h3 == lookupSet | lru_3; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_68 = 3'h4 == lookupSet | lru_4; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_69 = 3'h5 == lookupSet | lru_5; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_70 = 3'h6 == lookupSet | lru_6; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_71 = 3'h7 == lookupSet | lru_7; // @[BTB.scala 44:{20,20} 31:26]
  wire  _GEN_72 = 3'h0 == lookupSet ? 1'h0 : lru_0; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_73 = 3'h1 == lookupSet ? 1'h0 : lru_1; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_74 = 3'h2 == lookupSet ? 1'h0 : lru_2; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_75 = 3'h3 == lookupSet ? 1'h0 : lru_3; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_76 = 3'h4 == lookupSet ? 1'h0 : lru_4; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_77 = 3'h5 == lookupSet ? 1'h0 : lru_5; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_78 = 3'h6 == lookupSet ? 1'h0 : lru_6; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_79 = 3'h7 == lookupSet ? 1'h0 : lru_7; // @[BTB.scala 46:{20,20} 31:26]
  wire  _GEN_80 = hit1 ? _GEN_72 : lru_0; // @[BTB.scala 45:20 31:26]
  wire  _GEN_81 = hit1 ? _GEN_73 : lru_1; // @[BTB.scala 45:20 31:26]
  wire  _GEN_82 = hit1 ? _GEN_74 : lru_2; // @[BTB.scala 45:20 31:26]
  wire  _GEN_83 = hit1 ? _GEN_75 : lru_3; // @[BTB.scala 45:20 31:26]
  wire  _GEN_84 = hit1 ? _GEN_76 : lru_4; // @[BTB.scala 45:20 31:26]
  wire  _GEN_85 = hit1 ? _GEN_77 : lru_5; // @[BTB.scala 45:20 31:26]
  wire  _GEN_86 = hit1 ? _GEN_78 : lru_6; // @[BTB.scala 45:20 31:26]
  wire  _GEN_87 = hit1 ? _GEN_79 : lru_7; // @[BTB.scala 45:20 31:26]
  wire  _GEN_88 = hit0 ? _GEN_64 : _GEN_80; // @[BTB.scala 43:14]
  wire  _GEN_89 = hit0 ? _GEN_65 : _GEN_81; // @[BTB.scala 43:14]
  wire  _GEN_90 = hit0 ? _GEN_66 : _GEN_82; // @[BTB.scala 43:14]
  wire  _GEN_91 = hit0 ? _GEN_67 : _GEN_83; // @[BTB.scala 43:14]
  wire  _GEN_92 = hit0 ? _GEN_68 : _GEN_84; // @[BTB.scala 43:14]
  wire  _GEN_93 = hit0 ? _GEN_69 : _GEN_85; // @[BTB.scala 43:14]
  wire  _GEN_94 = hit0 ? _GEN_70 : _GEN_86; // @[BTB.scala 43:14]
  wire  _GEN_95 = hit0 ? _GEN_71 : _GEN_87; // @[BTB.scala 43:14]
  wire [2:0] updateSet = io_updatePC[4:2]; // @[BTB.scala 49:30]
  wire [26:0] updateTag = io_updatePC[31:5]; // @[BTB.scala 50:30]
  wire [26:0] _GEN_97 = 3'h1 == updateSet ? tags_1_0 : tags_0_0; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_98 = 3'h2 == updateSet ? tags_2_0 : _GEN_97; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_99 = 3'h3 == updateSet ? tags_3_0 : _GEN_98; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_100 = 3'h4 == updateSet ? tags_4_0 : _GEN_99; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_101 = 3'h5 == updateSet ? tags_5_0 : _GEN_100; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_102 = 3'h6 == updateSet ? tags_6_0 : _GEN_101; // @[BTB.scala 51:{66,66}]
  wire [26:0] _GEN_103 = 3'h7 == updateSet ? tags_7_0 : _GEN_102; // @[BTB.scala 51:{66,66}]
  wire  _GEN_105 = 3'h1 == updateSet ? validBits_1_0 : validBits_0_0; // @[BTB.scala 51:{44,44}]
  wire  _GEN_106 = 3'h2 == updateSet ? validBits_2_0 : _GEN_105; // @[BTB.scala 51:{44,44}]
  wire  _GEN_107 = 3'h3 == updateSet ? validBits_3_0 : _GEN_106; // @[BTB.scala 51:{44,44}]
  wire  _GEN_108 = 3'h4 == updateSet ? validBits_4_0 : _GEN_107; // @[BTB.scala 51:{44,44}]
  wire  _GEN_109 = 3'h5 == updateSet ? validBits_5_0 : _GEN_108; // @[BTB.scala 51:{44,44}]
  wire  _GEN_110 = 3'h6 == updateSet ? validBits_6_0 : _GEN_109; // @[BTB.scala 51:{44,44}]
  wire  _GEN_111 = 3'h7 == updateSet ? validBits_7_0 : _GEN_110; // @[BTB.scala 51:{44,44}]
  wire  updateHit0 = _GEN_111 & _GEN_103 == updateTag; // @[BTB.scala 51:44]
  wire [26:0] _GEN_113 = 3'h1 == updateSet ? tags_1_1 : tags_0_1; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_114 = 3'h2 == updateSet ? tags_2_1 : _GEN_113; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_115 = 3'h3 == updateSet ? tags_3_1 : _GEN_114; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_116 = 3'h4 == updateSet ? tags_4_1 : _GEN_115; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_117 = 3'h5 == updateSet ? tags_5_1 : _GEN_116; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_118 = 3'h6 == updateSet ? tags_6_1 : _GEN_117; // @[BTB.scala 52:{66,66}]
  wire [26:0] _GEN_119 = 3'h7 == updateSet ? tags_7_1 : _GEN_118; // @[BTB.scala 52:{66,66}]
  wire  _GEN_121 = 3'h1 == updateSet ? validBits_1_1 : validBits_0_1; // @[BTB.scala 52:{44,44}]
  wire  _GEN_122 = 3'h2 == updateSet ? validBits_2_1 : _GEN_121; // @[BTB.scala 52:{44,44}]
  wire  _GEN_123 = 3'h3 == updateSet ? validBits_3_1 : _GEN_122; // @[BTB.scala 52:{44,44}]
  wire  _GEN_124 = 3'h4 == updateSet ? validBits_4_1 : _GEN_123; // @[BTB.scala 52:{44,44}]
  wire  _GEN_125 = 3'h5 == updateSet ? validBits_5_1 : _GEN_124; // @[BTB.scala 52:{44,44}]
  wire  _GEN_126 = 3'h6 == updateSet ? validBits_6_1 : _GEN_125; // @[BTB.scala 52:{44,44}]
  wire  _GEN_127 = 3'h7 == updateSet ? validBits_7_1 : _GEN_126; // @[BTB.scala 52:{44,44}]
  wire  updateHit1 = _GEN_127 & _GEN_119 == updateTag; // @[BTB.scala 52:44]
  wire  _GEN_129 = 3'h1 == updateSet ? lru_1 : lru_0; // @[BTB.scala 61:{17,17}]
  wire  _GEN_130 = 3'h2 == updateSet ? lru_2 : _GEN_129; // @[BTB.scala 61:{17,17}]
  wire  _GEN_131 = 3'h3 == updateSet ? lru_3 : _GEN_130; // @[BTB.scala 61:{17,17}]
  wire  _GEN_132 = 3'h4 == updateSet ? lru_4 : _GEN_131; // @[BTB.scala 61:{17,17}]
  wire  _GEN_133 = 3'h5 == updateSet ? lru_5 : _GEN_132; // @[BTB.scala 61:{17,17}]
  wire  _GEN_134 = 3'h6 == updateSet ? lru_6 : _GEN_133; // @[BTB.scala 61:{17,17}]
  wire  _GEN_135 = 3'h7 == updateSet ? lru_7 : _GEN_134; // @[BTB.scala 61:{17,17}]
  wire  _GEN_136 = ~_GEN_127 | _GEN_135; // @[BTB.scala 58:36 59:17 61:17]
  wire  _GEN_137 = ~updateHit0 & _GEN_111 & _GEN_136; // @[BTB.scala 54:13 57:54]
  wire  updateWay = updateHit1 | _GEN_137; // @[BTB.scala 55:20 56:15]
  wire [1:0] _GEN_140 = 3'h1 == updateSet ? counters_1_0 : counters_0_0; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_141 = 3'h2 == updateSet ? counters_2_0 : _GEN_140; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_142 = 3'h3 == updateSet ? counters_3_0 : _GEN_141; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_143 = 3'h4 == updateSet ? counters_4_0 : _GEN_142; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_144 = 3'h5 == updateSet ? counters_5_0 : _GEN_143; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_145 = 3'h6 == updateSet ? counters_6_0 : _GEN_144; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_146 = 3'h7 == updateSet ? counters_7_0 : _GEN_145; // @[BTB.scala 69:{16,16}]
  wire [1:0] _GEN_148 = 3'h1 == updateSet ? counters_1_1 : counters_0_1; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_149 = 3'h2 == updateSet ? counters_2_1 : _GEN_148; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_150 = 3'h3 == updateSet ? counters_3_1 : _GEN_149; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_151 = 3'h4 == updateSet ? counters_4_1 : _GEN_150; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_152 = 3'h5 == updateSet ? counters_5_1 : _GEN_151; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_153 = 3'h6 == updateSet ? counters_6_1 : _GEN_152; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_154 = 3'h7 == updateSet ? counters_7_1 : _GEN_153; // @[BTB.scala 71:{16,16}]
  wire [1:0] _GEN_155 = updateHit1 ? _GEN_154 : 2'h1; // @[BTB.scala 67:14 70:26 71:16]
  wire [1:0] oldCounter = updateHit0 ? _GEN_146 : _GEN_155; // @[BTB.scala 68:20 69:16]
  wire  actualTaken = oldCounter[1] ^ io_mispredicted; // @[BTB.scala 73:35]
  wire [1:0] _nextCounter_T_1 = oldCounter + 2'h1; // @[BTB.scala 77:31]
  wire [1:0] _nextCounter_T_3 = oldCounter - 2'h1; // @[BTB.scala 79:31]
  wire [1:0] _GEN_157 = ~actualTaken & oldCounter != 2'h0 ? _nextCounter_T_3 : oldCounter; // @[BTB.scala 75:15 78:50 79:17]
  wire  _GEN_311 = 3'h0 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_312 = ~updateWay; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_159 = 3'h0 == updateSet & ~updateWay | validBits_0_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_160 = 3'h0 == updateSet & updateWay | validBits_0_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_316 = 3'h1 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_161 = 3'h1 == updateSet & ~updateWay | validBits_1_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_162 = 3'h1 == updateSet & updateWay | validBits_1_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_321 = 3'h2 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_163 = 3'h2 == updateSet & ~updateWay | validBits_2_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_164 = 3'h2 == updateSet & updateWay | validBits_2_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_326 = 3'h3 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_165 = 3'h3 == updateSet & ~updateWay | validBits_3_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_166 = 3'h3 == updateSet & updateWay | validBits_3_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_331 = 3'h4 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_167 = 3'h4 == updateSet & ~updateWay | validBits_4_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_168 = 3'h4 == updateSet & updateWay | validBits_4_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_336 = 3'h5 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_169 = 3'h5 == updateSet & ~updateWay | validBits_5_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_170 = 3'h5 == updateSet & updateWay | validBits_5_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_341 = 3'h6 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_171 = 3'h6 == updateSet & ~updateWay | validBits_6_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_172 = 3'h6 == updateSet & updateWay | validBits_6_1; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_346 = 3'h7 == updateSet; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_173 = 3'h7 == updateSet & ~updateWay | validBits_7_0; // @[BTB.scala 26:26 83:{37,37}]
  wire  _GEN_174 = 3'h7 == updateSet & updateWay | validBits_7_1; // @[BTB.scala 26:26 83:{37,37}]
  assign io_valid = hit0 | hit1; // @[BTB.scala 38:20]
  assign io_target = hit0 ? _GEN_39 : _GEN_47; // @[BTB.scala 39:19]
  assign io_predictTaken = hit0 ? _GEN_55[1] : _GEN_63[1]; // @[BTB.scala 40:25]
  always @(posedge clock) begin
    if (reset) begin // @[BTB.scala 26:26]
      validBits_0_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_0_0 <= _GEN_159;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_0_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_0_1 <= _GEN_160;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_1_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_1_0 <= _GEN_161;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_1_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_1_1 <= _GEN_162;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_2_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_2_0 <= _GEN_163;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_2_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_2_1 <= _GEN_164;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_3_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_3_0 <= _GEN_165;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_3_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_3_1 <= _GEN_166;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_4_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_4_0 <= _GEN_167;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_4_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_4_1 <= _GEN_168;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_5_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_5_0 <= _GEN_169;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_5_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_5_1 <= _GEN_170;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_6_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_6_0 <= _GEN_171;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_6_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_6_1 <= _GEN_172;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_7_0 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_7_0 <= _GEN_173;
    end
    if (reset) begin // @[BTB.scala 26:26]
      validBits_7_1 <= 1'h0; // @[BTB.scala 26:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      validBits_7_1 <= _GEN_174;
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_0_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_0_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_0_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & updateWay) begin // @[BTB.scala 84:32]
        tags_0_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_1_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_1_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_1_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & updateWay) begin // @[BTB.scala 84:32]
        tags_1_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_2_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_2_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_2_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & updateWay) begin // @[BTB.scala 84:32]
        tags_2_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_3_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_3_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_3_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & updateWay) begin // @[BTB.scala 84:32]
        tags_3_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_4_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_4_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_4_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & updateWay) begin // @[BTB.scala 84:32]
        tags_4_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_5_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_5_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_5_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & updateWay) begin // @[BTB.scala 84:32]
        tags_5_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_6_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_6_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_6_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & updateWay) begin // @[BTB.scala 84:32]
        tags_6_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_7_0 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & _GEN_312) begin // @[BTB.scala 84:32]
        tags_7_0 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 27:26]
      tags_7_1 <= 27'h0; // @[BTB.scala 27:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & updateWay) begin // @[BTB.scala 84:32]
        tags_7_1 <= updateTag; // @[BTB.scala 84:32]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_0_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_0_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_0_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & updateWay) begin // @[BTB.scala 85:35]
        targets_0_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_1_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_1_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_1_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & updateWay) begin // @[BTB.scala 85:35]
        targets_1_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_2_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_2_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_2_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & updateWay) begin // @[BTB.scala 85:35]
        targets_2_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_3_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_3_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_3_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & updateWay) begin // @[BTB.scala 85:35]
        targets_3_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_4_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_4_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_4_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & updateWay) begin // @[BTB.scala 85:35]
        targets_4_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_5_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_5_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_5_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & updateWay) begin // @[BTB.scala 85:35]
        targets_5_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_6_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_6_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_6_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & updateWay) begin // @[BTB.scala 85:35]
        targets_6_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_7_0 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & _GEN_312) begin // @[BTB.scala 85:35]
        targets_7_0 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 28:26]
      targets_7_1 <= 32'h0; // @[BTB.scala 28:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & updateWay) begin // @[BTB.scala 85:35]
        targets_7_1 <= io_updateTarget; // @[BTB.scala 85:35]
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_0_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_0_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_0_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_0_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_311 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_0_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_0_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_1_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_1_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_1_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_1_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_316 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_1_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_1_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_2_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_2_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_2_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_2_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_321 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_2_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_2_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_3_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_3_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_3_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_3_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_326 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_3_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_3_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_4_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_4_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_4_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_4_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_331 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_4_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_4_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_5_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_5_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_5_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_5_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_336 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_5_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_5_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_6_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_6_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_6_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_6_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_341 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_6_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_6_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_7_0 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & _GEN_312) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_7_0 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_7_0 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 29:26]
      counters_7_1 <= 2'h1; // @[BTB.scala 29:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (_GEN_346 & updateWay) begin // @[BTB.scala 86:36]
        if (actualTaken & oldCounter != 2'h3) begin // @[BTB.scala 76:43]
          counters_7_1 <= _nextCounter_T_1; // @[BTB.scala 77:17]
        end else begin
          counters_7_1 <= _GEN_157;
        end
      end
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_0 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h0 == updateSet) begin // @[BTB.scala 87:20]
        lru_0 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_0 <= _GEN_88;
      end
    end else begin
      lru_0 <= _GEN_88;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_1 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h1 == updateSet) begin // @[BTB.scala 87:20]
        lru_1 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_1 <= _GEN_89;
      end
    end else begin
      lru_1 <= _GEN_89;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_2 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h2 == updateSet) begin // @[BTB.scala 87:20]
        lru_2 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_2 <= _GEN_90;
      end
    end else begin
      lru_2 <= _GEN_90;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_3 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h3 == updateSet) begin // @[BTB.scala 87:20]
        lru_3 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_3 <= _GEN_91;
      end
    end else begin
      lru_3 <= _GEN_91;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_4 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h4 == updateSet) begin // @[BTB.scala 87:20]
        lru_4 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_4 <= _GEN_92;
      end
    end else begin
      lru_4 <= _GEN_92;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_5 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h5 == updateSet) begin // @[BTB.scala 87:20]
        lru_5 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_5 <= _GEN_93;
      end
    end else begin
      lru_5 <= _GEN_93;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_6 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h6 == updateSet) begin // @[BTB.scala 87:20]
        lru_6 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_6 <= _GEN_94;
      end
    end else begin
      lru_6 <= _GEN_94;
    end
    if (reset) begin // @[BTB.scala 31:26]
      lru_7 <= 1'h0; // @[BTB.scala 31:26]
    end else if (io_update) begin // @[BTB.scala 82:19]
      if (3'h7 == updateSet) begin // @[BTB.scala 87:20]
        lru_7 <= _GEN_312; // @[BTB.scala 87:20]
      end else begin
        lru_7 <= _GEN_95;
      end
    end else begin
      lru_7 <= _GEN_95;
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
  validBits_0_0 = _RAND_0[0:0];
  _RAND_1 = {1{`RANDOM}};
  validBits_0_1 = _RAND_1[0:0];
  _RAND_2 = {1{`RANDOM}};
  validBits_1_0 = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  validBits_1_1 = _RAND_3[0:0];
  _RAND_4 = {1{`RANDOM}};
  validBits_2_0 = _RAND_4[0:0];
  _RAND_5 = {1{`RANDOM}};
  validBits_2_1 = _RAND_5[0:0];
  _RAND_6 = {1{`RANDOM}};
  validBits_3_0 = _RAND_6[0:0];
  _RAND_7 = {1{`RANDOM}};
  validBits_3_1 = _RAND_7[0:0];
  _RAND_8 = {1{`RANDOM}};
  validBits_4_0 = _RAND_8[0:0];
  _RAND_9 = {1{`RANDOM}};
  validBits_4_1 = _RAND_9[0:0];
  _RAND_10 = {1{`RANDOM}};
  validBits_5_0 = _RAND_10[0:0];
  _RAND_11 = {1{`RANDOM}};
  validBits_5_1 = _RAND_11[0:0];
  _RAND_12 = {1{`RANDOM}};
  validBits_6_0 = _RAND_12[0:0];
  _RAND_13 = {1{`RANDOM}};
  validBits_6_1 = _RAND_13[0:0];
  _RAND_14 = {1{`RANDOM}};
  validBits_7_0 = _RAND_14[0:0];
  _RAND_15 = {1{`RANDOM}};
  validBits_7_1 = _RAND_15[0:0];
  _RAND_16 = {1{`RANDOM}};
  tags_0_0 = _RAND_16[26:0];
  _RAND_17 = {1{`RANDOM}};
  tags_0_1 = _RAND_17[26:0];
  _RAND_18 = {1{`RANDOM}};
  tags_1_0 = _RAND_18[26:0];
  _RAND_19 = {1{`RANDOM}};
  tags_1_1 = _RAND_19[26:0];
  _RAND_20 = {1{`RANDOM}};
  tags_2_0 = _RAND_20[26:0];
  _RAND_21 = {1{`RANDOM}};
  tags_2_1 = _RAND_21[26:0];
  _RAND_22 = {1{`RANDOM}};
  tags_3_0 = _RAND_22[26:0];
  _RAND_23 = {1{`RANDOM}};
  tags_3_1 = _RAND_23[26:0];
  _RAND_24 = {1{`RANDOM}};
  tags_4_0 = _RAND_24[26:0];
  _RAND_25 = {1{`RANDOM}};
  tags_4_1 = _RAND_25[26:0];
  _RAND_26 = {1{`RANDOM}};
  tags_5_0 = _RAND_26[26:0];
  _RAND_27 = {1{`RANDOM}};
  tags_5_1 = _RAND_27[26:0];
  _RAND_28 = {1{`RANDOM}};
  tags_6_0 = _RAND_28[26:0];
  _RAND_29 = {1{`RANDOM}};
  tags_6_1 = _RAND_29[26:0];
  _RAND_30 = {1{`RANDOM}};
  tags_7_0 = _RAND_30[26:0];
  _RAND_31 = {1{`RANDOM}};
  tags_7_1 = _RAND_31[26:0];
  _RAND_32 = {1{`RANDOM}};
  targets_0_0 = _RAND_32[31:0];
  _RAND_33 = {1{`RANDOM}};
  targets_0_1 = _RAND_33[31:0];
  _RAND_34 = {1{`RANDOM}};
  targets_1_0 = _RAND_34[31:0];
  _RAND_35 = {1{`RANDOM}};
  targets_1_1 = _RAND_35[31:0];
  _RAND_36 = {1{`RANDOM}};
  targets_2_0 = _RAND_36[31:0];
  _RAND_37 = {1{`RANDOM}};
  targets_2_1 = _RAND_37[31:0];
  _RAND_38 = {1{`RANDOM}};
  targets_3_0 = _RAND_38[31:0];
  _RAND_39 = {1{`RANDOM}};
  targets_3_1 = _RAND_39[31:0];
  _RAND_40 = {1{`RANDOM}};
  targets_4_0 = _RAND_40[31:0];
  _RAND_41 = {1{`RANDOM}};
  targets_4_1 = _RAND_41[31:0];
  _RAND_42 = {1{`RANDOM}};
  targets_5_0 = _RAND_42[31:0];
  _RAND_43 = {1{`RANDOM}};
  targets_5_1 = _RAND_43[31:0];
  _RAND_44 = {1{`RANDOM}};
  targets_6_0 = _RAND_44[31:0];
  _RAND_45 = {1{`RANDOM}};
  targets_6_1 = _RAND_45[31:0];
  _RAND_46 = {1{`RANDOM}};
  targets_7_0 = _RAND_46[31:0];
  _RAND_47 = {1{`RANDOM}};
  targets_7_1 = _RAND_47[31:0];
  _RAND_48 = {1{`RANDOM}};
  counters_0_0 = _RAND_48[1:0];
  _RAND_49 = {1{`RANDOM}};
  counters_0_1 = _RAND_49[1:0];
  _RAND_50 = {1{`RANDOM}};
  counters_1_0 = _RAND_50[1:0];
  _RAND_51 = {1{`RANDOM}};
  counters_1_1 = _RAND_51[1:0];
  _RAND_52 = {1{`RANDOM}};
  counters_2_0 = _RAND_52[1:0];
  _RAND_53 = {1{`RANDOM}};
  counters_2_1 = _RAND_53[1:0];
  _RAND_54 = {1{`RANDOM}};
  counters_3_0 = _RAND_54[1:0];
  _RAND_55 = {1{`RANDOM}};
  counters_3_1 = _RAND_55[1:0];
  _RAND_56 = {1{`RANDOM}};
  counters_4_0 = _RAND_56[1:0];
  _RAND_57 = {1{`RANDOM}};
  counters_4_1 = _RAND_57[1:0];
  _RAND_58 = {1{`RANDOM}};
  counters_5_0 = _RAND_58[1:0];
  _RAND_59 = {1{`RANDOM}};
  counters_5_1 = _RAND_59[1:0];
  _RAND_60 = {1{`RANDOM}};
  counters_6_0 = _RAND_60[1:0];
  _RAND_61 = {1{`RANDOM}};
  counters_6_1 = _RAND_61[1:0];
  _RAND_62 = {1{`RANDOM}};
  counters_7_0 = _RAND_62[1:0];
  _RAND_63 = {1{`RANDOM}};
  counters_7_1 = _RAND_63[1:0];
  _RAND_64 = {1{`RANDOM}};
  lru_0 = _RAND_64[0:0];
  _RAND_65 = {1{`RANDOM}};
  lru_1 = _RAND_65[0:0];
  _RAND_66 = {1{`RANDOM}};
  lru_2 = _RAND_66[0:0];
  _RAND_67 = {1{`RANDOM}};
  lru_3 = _RAND_67[0:0];
  _RAND_68 = {1{`RANDOM}};
  lru_4 = _RAND_68[0:0];
  _RAND_69 = {1{`RANDOM}};
  lru_5 = _RAND_69[0:0];
  _RAND_70 = {1{`RANDOM}};
  lru_6 = _RAND_70[0:0];
  _RAND_71 = {1{`RANDOM}};
  lru_7 = _RAND_71[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
