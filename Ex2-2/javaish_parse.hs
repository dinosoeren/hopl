{-# OPTIONS_GHC -w #-}
module JavaishParse where
import JavaishTok
import Control.Applicative(Applicative(..))
import Control.Monad (ap)

-- parser produced by Happy Version 1.19.5

data HappyAbsSyn t4 t5 t6 t7 t8 t9 t10 t11 t12 t13 t14 t15 t16 t17 t18
	= HappyTerminal (Token)
	| HappyErrorToken Int
	| HappyAbsSyn4 t4
	| HappyAbsSyn5 t5
	| HappyAbsSyn6 t6
	| HappyAbsSyn7 t7
	| HappyAbsSyn8 t8
	| HappyAbsSyn9 t9
	| HappyAbsSyn10 t10
	| HappyAbsSyn11 t11
	| HappyAbsSyn12 t12
	| HappyAbsSyn13 t13
	| HappyAbsSyn14 t14
	| HappyAbsSyn15 t15
	| HappyAbsSyn16 t16
	| HappyAbsSyn17 t17
	| HappyAbsSyn18 t18

action_0 (19) = happyShift action_3
action_0 (4) = happyGoto action_4
action_0 (5) = happyGoto action_2
action_0 _ = happyFail

action_1 (19) = happyShift action_3
action_1 (5) = happyGoto action_2
action_1 _ = happyFail

action_2 (19) = happyShift action_8
action_2 (6) = happyGoto action_6
action_2 (7) = happyGoto action_7
action_2 _ = happyReduce_4

action_3 (38) = happyShift action_5
action_3 _ = happyFail

action_4 (53) = happyAccept
action_4 _ = happyFail

action_5 (39) = happyShift action_11
action_5 _ = happyFail

action_6 _ = happyReduce_1

action_7 (19) = happyShift action_8
action_7 (6) = happyGoto action_10
action_7 (7) = happyGoto action_7
action_7 _ = happyReduce_4

action_8 (38) = happyShift action_9
action_8 _ = happyFail

action_9 (27) = happyShift action_13
action_9 (39) = happyShift action_14
action_9 _ = happyFail

action_10 _ = happyReduce_3

action_11 (25) = happyShift action_12
action_11 _ = happyFail

action_12 (22) = happyShift action_21
action_12 _ = happyFail

action_13 (38) = happyShift action_20
action_13 _ = happyFail

action_14 (28) = happyShift action_17
action_14 (29) = happyShift action_18
action_14 (38) = happyShift action_19
action_14 (10) = happyGoto action_15
action_14 (12) = happyGoto action_16
action_14 _ = happyReduce_11

action_15 (25) = happyShift action_28
action_15 (8) = happyGoto action_26
action_15 (9) = happyGoto action_27
action_15 _ = happyReduce_8

action_16 (38) = happyShift action_25
action_16 _ = happyFail

action_17 (42) = happyShift action_24
action_17 _ = happyReduce_16

action_18 _ = happyReduce_15

action_19 _ = happyReduce_17

action_20 (39) = happyShift action_23
action_20 _ = happyFail

action_21 (23) = happyShift action_22
action_21 _ = happyFail

action_22 (24) = happyShift action_35
action_22 _ = happyFail

action_23 (28) = happyShift action_17
action_23 (29) = happyShift action_18
action_23 (38) = happyShift action_19
action_23 (10) = happyGoto action_34
action_23 (12) = happyGoto action_16
action_23 _ = happyReduce_11

action_24 (43) = happyShift action_33
action_24 _ = happyFail

action_25 (48) = happyShift action_32
action_25 _ = happyFail

action_26 (40) = happyShift action_31
action_26 _ = happyFail

action_27 (25) = happyShift action_28
action_27 (8) = happyGoto action_30
action_27 (9) = happyGoto action_27
action_27 _ = happyReduce_8

action_28 (28) = happyShift action_17
action_28 (29) = happyShift action_18
action_28 (38) = happyShift action_19
action_28 (12) = happyGoto action_29
action_28 _ = happyFail

action_29 (38) = happyShift action_39
action_29 _ = happyFail

action_30 _ = happyReduce_7

action_31 _ = happyReduce_5

action_32 (28) = happyShift action_17
action_32 (29) = happyShift action_18
action_32 (38) = happyShift action_19
action_32 (10) = happyGoto action_38
action_32 (12) = happyGoto action_16
action_32 _ = happyReduce_11

action_33 _ = happyReduce_14

action_34 (25) = happyShift action_28
action_34 (8) = happyGoto action_37
action_34 (9) = happyGoto action_27
action_34 _ = happyReduce_8

action_35 (46) = happyShift action_36
action_35 _ = happyFail

action_36 (21) = happyShift action_42
action_36 _ = happyFail

action_37 (40) = happyShift action_41
action_37 _ = happyFail

action_38 _ = happyReduce_10

action_39 (46) = happyShift action_40
action_39 _ = happyFail

action_40 (28) = happyShift action_17
action_40 (29) = happyShift action_18
action_40 (38) = happyShift action_19
action_40 (11) = happyGoto action_44
action_40 (12) = happyGoto action_45
action_40 _ = happyFail

action_41 _ = happyReduce_6

action_42 (42) = happyShift action_43
action_42 _ = happyFail

action_43 (43) = happyShift action_48
action_43 _ = happyFail

action_44 (47) = happyShift action_47
action_44 _ = happyFail

action_45 (38) = happyShift action_46
action_45 _ = happyFail

action_46 (28) = happyShift action_17
action_46 (29) = happyShift action_18
action_46 (38) = happyShift action_19
action_46 (11) = happyGoto action_51
action_46 (12) = happyGoto action_45
action_46 _ = happyReduce_12

action_47 (39) = happyShift action_50
action_47 _ = happyFail

action_48 (38) = happyShift action_49
action_48 _ = happyFail

action_49 (47) = happyShift action_53
action_49 _ = happyFail

action_50 (28) = happyShift action_17
action_50 (29) = happyShift action_18
action_50 (38) = happyShift action_19
action_50 (10) = happyGoto action_52
action_50 (12) = happyGoto action_16
action_50 _ = happyReduce_11

action_51 _ = happyReduce_13

action_52 (30) = happyShift action_57
action_52 (36) = happyShift action_58
action_52 (38) = happyShift action_59
action_52 (39) = happyShift action_60
action_52 (52) = happyShift action_61
action_52 (13) = happyGoto action_55
action_52 (14) = happyGoto action_56
action_52 _ = happyFail

action_53 (39) = happyShift action_54
action_53 _ = happyFail

action_54 (30) = happyShift action_57
action_54 (36) = happyShift action_58
action_54 (38) = happyShift action_59
action_54 (39) = happyShift action_60
action_54 (52) = happyShift action_61
action_54 (13) = happyGoto action_70
action_54 _ = happyFail

action_55 _ = happyReduce_24

action_56 (26) = happyShift action_69
action_56 (30) = happyShift action_57
action_56 (36) = happyShift action_58
action_56 (38) = happyShift action_59
action_56 (39) = happyShift action_60
action_56 (52) = happyShift action_61
action_56 (13) = happyGoto action_68
action_56 _ = happyFail

action_57 (46) = happyShift action_67
action_57 _ = happyFail

action_58 (46) = happyShift action_66
action_58 _ = happyFail

action_59 (42) = happyShift action_64
action_59 (51) = happyShift action_65
action_59 _ = happyFail

action_60 (30) = happyShift action_57
action_60 (36) = happyShift action_58
action_60 (38) = happyShift action_59
action_60 (39) = happyShift action_60
action_60 (52) = happyShift action_61
action_60 (13) = happyGoto action_55
action_60 (14) = happyGoto action_63
action_60 _ = happyFail

action_61 (46) = happyShift action_62
action_61 _ = happyFail

action_62 (20) = happyShift action_74
action_62 (32) = happyShift action_75
action_62 (33) = happyShift action_76
action_62 (34) = happyShift action_77
action_62 (37) = happyShift action_78
action_62 (38) = happyShift action_79
action_62 (46) = happyShift action_80
action_62 (50) = happyShift action_81
action_62 (15) = happyGoto action_87
action_62 (16) = happyGoto action_73
action_62 _ = happyFail

action_63 (30) = happyShift action_57
action_63 (36) = happyShift action_58
action_63 (38) = happyShift action_59
action_63 (39) = happyShift action_60
action_63 (40) = happyShift action_86
action_63 (52) = happyShift action_61
action_63 (13) = happyGoto action_68
action_63 _ = happyFail

action_64 (20) = happyShift action_74
action_64 (32) = happyShift action_75
action_64 (33) = happyShift action_76
action_64 (34) = happyShift action_77
action_64 (37) = happyShift action_78
action_64 (38) = happyShift action_79
action_64 (46) = happyShift action_80
action_64 (50) = happyShift action_81
action_64 (15) = happyGoto action_85
action_64 (16) = happyGoto action_73
action_64 _ = happyFail

action_65 (20) = happyShift action_74
action_65 (32) = happyShift action_75
action_65 (33) = happyShift action_76
action_65 (34) = happyShift action_77
action_65 (37) = happyShift action_78
action_65 (38) = happyShift action_79
action_65 (46) = happyShift action_80
action_65 (50) = happyShift action_81
action_65 (15) = happyGoto action_84
action_65 (16) = happyGoto action_73
action_65 _ = happyFail

action_66 (20) = happyShift action_74
action_66 (32) = happyShift action_75
action_66 (33) = happyShift action_76
action_66 (34) = happyShift action_77
action_66 (37) = happyShift action_78
action_66 (38) = happyShift action_79
action_66 (46) = happyShift action_80
action_66 (50) = happyShift action_81
action_66 (15) = happyGoto action_83
action_66 (16) = happyGoto action_73
action_66 _ = happyFail

action_67 (20) = happyShift action_74
action_67 (32) = happyShift action_75
action_67 (33) = happyShift action_76
action_67 (34) = happyShift action_77
action_67 (37) = happyShift action_78
action_67 (38) = happyShift action_79
action_67 (46) = happyShift action_80
action_67 (50) = happyShift action_81
action_67 (15) = happyGoto action_82
action_67 (16) = happyGoto action_73
action_67 _ = happyFail

action_68 _ = happyReduce_25

action_69 (20) = happyShift action_74
action_69 (32) = happyShift action_75
action_69 (33) = happyShift action_76
action_69 (34) = happyShift action_77
action_69 (37) = happyShift action_78
action_69 (38) = happyShift action_79
action_69 (46) = happyShift action_80
action_69 (50) = happyShift action_81
action_69 (15) = happyGoto action_72
action_69 (16) = happyGoto action_73
action_69 _ = happyFail

action_70 (40) = happyShift action_71
action_70 _ = happyFail

action_71 (40) = happyShift action_102
action_71 _ = happyFail

action_72 (42) = happyShift action_88
action_72 (44) = happyShift action_89
action_72 (45) = happyShift action_90
action_72 (48) = happyShift action_101
action_72 (49) = happyShift action_92
action_72 _ = happyFail

action_73 _ = happyReduce_28

action_74 (28) = happyShift action_99
action_74 (38) = happyShift action_100
action_74 _ = happyFail

action_75 _ = happyReduce_30

action_76 _ = happyReduce_31

action_77 _ = happyReduce_33

action_78 _ = happyReduce_29

action_79 _ = happyReduce_32

action_80 (20) = happyShift action_74
action_80 (32) = happyShift action_75
action_80 (33) = happyShift action_76
action_80 (34) = happyShift action_77
action_80 (37) = happyShift action_78
action_80 (38) = happyShift action_79
action_80 (46) = happyShift action_80
action_80 (50) = happyShift action_81
action_80 (15) = happyGoto action_98
action_80 (16) = happyGoto action_73
action_80 _ = happyFail

action_81 (20) = happyShift action_74
action_81 (32) = happyShift action_75
action_81 (33) = happyShift action_76
action_81 (34) = happyShift action_77
action_81 (37) = happyShift action_78
action_81 (38) = happyShift action_79
action_81 (46) = happyShift action_80
action_81 (50) = happyShift action_81
action_81 (15) = happyGoto action_97
action_81 (16) = happyGoto action_73
action_81 _ = happyFail

action_82 (42) = happyShift action_88
action_82 (44) = happyShift action_89
action_82 (45) = happyShift action_90
action_82 (47) = happyShift action_96
action_82 (49) = happyShift action_92
action_82 _ = happyFail

action_83 (42) = happyShift action_88
action_83 (44) = happyShift action_89
action_83 (45) = happyShift action_90
action_83 (47) = happyShift action_95
action_83 (49) = happyShift action_92
action_83 _ = happyFail

action_84 (42) = happyShift action_88
action_84 (44) = happyShift action_89
action_84 (45) = happyShift action_90
action_84 (48) = happyShift action_94
action_84 (49) = happyShift action_92
action_84 _ = happyFail

action_85 (42) = happyShift action_88
action_85 (43) = happyShift action_93
action_85 (44) = happyShift action_89
action_85 (45) = happyShift action_90
action_85 (49) = happyShift action_92
action_85 _ = happyFail

action_86 _ = happyReduce_18

action_87 (42) = happyShift action_88
action_87 (44) = happyShift action_89
action_87 (45) = happyShift action_90
action_87 (47) = happyShift action_91
action_87 (49) = happyShift action_92
action_87 _ = happyFail

action_88 (20) = happyShift action_74
action_88 (32) = happyShift action_75
action_88 (33) = happyShift action_76
action_88 (34) = happyShift action_77
action_88 (37) = happyShift action_78
action_88 (38) = happyShift action_79
action_88 (46) = happyShift action_80
action_88 (50) = happyShift action_81
action_88 (15) = happyGoto action_116
action_88 (16) = happyGoto action_73
action_88 _ = happyFail

action_89 (20) = happyShift action_74
action_89 (32) = happyShift action_75
action_89 (33) = happyShift action_76
action_89 (34) = happyShift action_77
action_89 (37) = happyShift action_78
action_89 (38) = happyShift action_79
action_89 (46) = happyShift action_80
action_89 (50) = happyShift action_81
action_89 (15) = happyGoto action_113
action_89 (16) = happyGoto action_115
action_89 _ = happyFail

action_90 (20) = happyShift action_74
action_90 (32) = happyShift action_75
action_90 (33) = happyShift action_76
action_90 (34) = happyShift action_77
action_90 (37) = happyShift action_78
action_90 (38) = happyShift action_79
action_90 (46) = happyShift action_80
action_90 (50) = happyShift action_81
action_90 (15) = happyGoto action_113
action_90 (16) = happyGoto action_114
action_90 _ = happyFail

action_91 (48) = happyShift action_112
action_91 _ = happyFail

action_92 (35) = happyShift action_110
action_92 (38) = happyShift action_111
action_92 _ = happyFail

action_93 (51) = happyShift action_109
action_93 _ = happyFail

action_94 _ = happyReduce_22

action_95 (30) = happyShift action_57
action_95 (36) = happyShift action_58
action_95 (38) = happyShift action_59
action_95 (39) = happyShift action_60
action_95 (52) = happyShift action_61
action_95 (13) = happyGoto action_108
action_95 _ = happyFail

action_96 (30) = happyShift action_57
action_96 (36) = happyShift action_58
action_96 (38) = happyShift action_59
action_96 (39) = happyShift action_60
action_96 (52) = happyShift action_61
action_96 (13) = happyGoto action_107
action_96 _ = happyFail

action_97 (42) = happyShift action_88
action_97 (44) = happyShift action_89
action_97 (45) = happyShift action_90
action_97 (49) = happyShift action_92
action_97 _ = happyReduce_38

action_98 (42) = happyShift action_88
action_98 (44) = happyShift action_89
action_98 (45) = happyShift action_90
action_98 (47) = happyShift action_106
action_98 (49) = happyShift action_92
action_98 _ = happyFail

action_99 (42) = happyShift action_105
action_99 _ = happyFail

action_100 (46) = happyShift action_104
action_100 _ = happyFail

action_101 (40) = happyShift action_103
action_101 _ = happyFail

action_102 _ = happyReduce_2

action_103 _ = happyReduce_9

action_104 (47) = happyShift action_122
action_104 _ = happyFail

action_105 (20) = happyShift action_74
action_105 (32) = happyShift action_75
action_105 (33) = happyShift action_76
action_105 (34) = happyShift action_77
action_105 (37) = happyShift action_78
action_105 (38) = happyShift action_79
action_105 (46) = happyShift action_80
action_105 (50) = happyShift action_81
action_105 (15) = happyGoto action_121
action_105 (16) = happyGoto action_73
action_105 _ = happyFail

action_106 _ = happyReduce_39

action_107 (31) = happyShift action_120
action_107 _ = happyFail

action_108 _ = happyReduce_20

action_109 (20) = happyShift action_74
action_109 (32) = happyShift action_75
action_109 (33) = happyShift action_76
action_109 (34) = happyShift action_77
action_109 (37) = happyShift action_78
action_109 (38) = happyShift action_79
action_109 (46) = happyShift action_80
action_109 (50) = happyShift action_81
action_109 (15) = happyGoto action_119
action_109 (16) = happyGoto action_73
action_109 _ = happyFail

action_110 _ = happyReduce_36

action_111 (46) = happyShift action_118
action_111 _ = happyFail

action_112 _ = happyReduce_21

action_113 (42) = happyShift action_88
action_113 (44) = happyShift action_89
action_113 (45) = happyShift action_90
action_113 (49) = happyShift action_92
action_113 _ = happyFail

action_114 (42) = happyReduce_28
action_114 (44) = happyReduce_28
action_114 (45) = happyReduce_28
action_114 (49) = happyReduce_28
action_114 _ = happyReduce_27

action_115 (42) = happyReduce_28
action_115 (44) = happyReduce_28
action_115 (45) = happyReduce_28
action_115 (49) = happyReduce_28
action_115 _ = happyReduce_26

action_116 (42) = happyShift action_88
action_116 (43) = happyShift action_117
action_116 (44) = happyShift action_89
action_116 (45) = happyShift action_90
action_116 (49) = happyShift action_92
action_116 _ = happyFail

action_117 _ = happyReduce_35

action_118 (20) = happyShift action_74
action_118 (32) = happyShift action_75
action_118 (33) = happyShift action_76
action_118 (34) = happyShift action_77
action_118 (37) = happyShift action_78
action_118 (38) = happyShift action_79
action_118 (46) = happyShift action_80
action_118 (50) = happyShift action_81
action_118 (15) = happyGoto action_126
action_118 (16) = happyGoto action_73
action_118 (17) = happyGoto action_127
action_118 _ = happyReduce_43

action_119 (42) = happyShift action_88
action_119 (44) = happyShift action_89
action_119 (45) = happyShift action_90
action_119 (48) = happyShift action_125
action_119 (49) = happyShift action_92
action_119 _ = happyFail

action_120 (30) = happyShift action_57
action_120 (36) = happyShift action_58
action_120 (38) = happyShift action_59
action_120 (39) = happyShift action_60
action_120 (52) = happyShift action_61
action_120 (13) = happyGoto action_124
action_120 _ = happyFail

action_121 (42) = happyShift action_88
action_121 (43) = happyShift action_123
action_121 (44) = happyShift action_89
action_121 (45) = happyShift action_90
action_121 (49) = happyShift action_92
action_121 _ = happyFail

action_122 _ = happyReduce_34

action_123 _ = happyReduce_40

action_124 _ = happyReduce_19

action_125 _ = happyReduce_23

action_126 (41) = happyShift action_130
action_126 (42) = happyShift action_88
action_126 (44) = happyShift action_89
action_126 (45) = happyShift action_90
action_126 (49) = happyShift action_92
action_126 (18) = happyGoto action_129
action_126 _ = happyReduce_41

action_127 (47) = happyShift action_128
action_127 _ = happyFail

action_128 _ = happyReduce_37

action_129 _ = happyReduce_42

action_130 (20) = happyShift action_74
action_130 (32) = happyShift action_75
action_130 (33) = happyShift action_76
action_130 (34) = happyShift action_77
action_130 (37) = happyShift action_78
action_130 (38) = happyShift action_79
action_130 (46) = happyShift action_80
action_130 (50) = happyShift action_81
action_130 (15) = happyGoto action_131
action_130 (16) = happyGoto action_73
action_130 _ = happyFail

action_131 (42) = happyShift action_88
action_131 (44) = happyShift action_89
action_131 (45) = happyShift action_90
action_131 (49) = happyShift action_92
action_131 _ = happyReduce_44

happyReduce_1 = happySpecReduce_2  4 happyReduction_1
happyReduction_1 (HappyAbsSyn6  happy_var_2)
	(HappyAbsSyn5  happy_var_1)
	 =  HappyAbsSyn4
		 (Program happy_var_1 happy_var_2
	)
happyReduction_1 _ _  = notHappyAtAll 

happyReduce_2 = happyReduce 17 5 happyReduction_2
happyReduction_2 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn13  happy_var_15) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_12)) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn5
		 (MClass happy_var_2 happy_var_12 happy_var_15
	) `HappyStk` happyRest

happyReduce_3 = happySpecReduce_2  6 happyReduction_3
happyReduction_3 (HappyAbsSyn6  happy_var_2)
	(HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn6
		 (ClassDeclList happy_var_1 happy_var_2
	)
happyReduction_3 _ _  = notHappyAtAll 

happyReduce_4 = happySpecReduce_0  6 happyReduction_4
happyReduction_4  =  HappyAbsSyn6
		 (CEmpty
	)

happyReduce_5 = happyReduce 6 7 happyReduction_5
happyReduction_5 (_ `HappyStk`
	(HappyAbsSyn8  happy_var_5) `HappyStk`
	(HappyAbsSyn10  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (ClassDecl happy_var_2 "void" happy_var_4 happy_var_5
	) `HappyStk` happyRest

happyReduce_6 = happyReduce 8 7 happyReduction_6
happyReduction_6 (_ `HappyStk`
	(HappyAbsSyn8  happy_var_7) `HappyStk`
	(HappyAbsSyn10  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_4)) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn7
		 (ClassDecl happy_var_2 happy_var_4 happy_var_6 happy_var_7
	) `HappyStk` happyRest

happyReduce_7 = happySpecReduce_2  8 happyReduction_7
happyReduction_7 (HappyAbsSyn8  happy_var_2)
	(HappyAbsSyn9  happy_var_1)
	 =  HappyAbsSyn8
		 (MethodDeclList happy_var_1 happy_var_2
	)
happyReduction_7 _ _  = notHappyAtAll 

happyReduce_8 = happySpecReduce_0  8 happyReduction_8
happyReduction_8  =  HappyAbsSyn8
		 (MEmpty
	)

happyReduce_9 = happyReduce 13 9 happyReduction_9
happyReduction_9 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_11) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn14  happy_var_9) `HappyStk`
	(HappyAbsSyn10  happy_var_8) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn11  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_3)) `HappyStk`
	(HappyAbsSyn12  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn9
		 (MethodDecl happy_var_2 happy_var_3 happy_var_5 happy_var_8 happy_var_9 happy_var_11
	) `HappyStk` happyRest

happyReduce_10 = happyReduce 4 10 happyReduction_10
happyReduction_10 ((HappyAbsSyn10  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_2)) `HappyStk`
	(HappyAbsSyn12  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn10
		 (VarDeclList happy_var_1 happy_var_2 happy_var_4
	) `HappyStk` happyRest

happyReduce_11 = happySpecReduce_0  10 happyReduction_11
happyReduction_11  =  HappyAbsSyn10
		 (VEmpty
	)

happyReduce_12 = happySpecReduce_2  11 happyReduction_12
happyReduction_12 (HappyTerminal (TIdent happy_var_2))
	(HappyAbsSyn12  happy_var_1)
	 =  HappyAbsSyn11
		 (FormalList happy_var_1 happy_var_2 FEmpty
	)
happyReduction_12 _ _  = notHappyAtAll 

happyReduce_13 = happySpecReduce_3  11 happyReduction_13
happyReduction_13 (HappyAbsSyn11  happy_var_3)
	(HappyTerminal (TIdent happy_var_2))
	(HappyAbsSyn12  happy_var_1)
	 =  HappyAbsSyn11
		 (FormalList happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_13 _ _ _  = notHappyAtAll 

happyReduce_14 = happySpecReduce_3  12 happyReduction_14
happyReduction_14 _
	_
	_
	 =  HappyAbsSyn12
		 (TypeIntArray
	)

happyReduce_15 = happySpecReduce_1  12 happyReduction_15
happyReduction_15 _
	 =  HappyAbsSyn12
		 (TypeBoolean
	)

happyReduce_16 = happySpecReduce_1  12 happyReduction_16
happyReduction_16 _
	 =  HappyAbsSyn12
		 (TypeInt
	)

happyReduce_17 = happySpecReduce_1  12 happyReduction_17
happyReduction_17 (HappyTerminal (TIdent happy_var_1))
	 =  HappyAbsSyn12
		 (TypeIdent happy_var_1
	)
happyReduction_17 _  = notHappyAtAll 

happyReduce_18 = happySpecReduce_3  13 happyReduction_18
happyReduction_18 _
	(HappyAbsSyn14  happy_var_2)
	_
	 =  HappyAbsSyn13
		 (SList happy_var_2
	)
happyReduction_18 _ _ _  = notHappyAtAll 

happyReduce_19 = happyReduce 7 13 happyReduction_19
happyReduction_19 ((HappyAbsSyn13  happy_var_7) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn13  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (SIfElse happy_var_3 happy_var_5 happy_var_7
	) `HappyStk` happyRest

happyReduce_20 = happyReduce 5 13 happyReduction_20
happyReduction_20 ((HappyAbsSyn13  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (SWhile happy_var_3 happy_var_5
	) `HappyStk` happyRest

happyReduce_21 = happyReduce 5 13 happyReduction_21
happyReduction_21 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (SPrint happy_var_3
	) `HappyStk` happyRest

happyReduce_22 = happyReduce 4 13 happyReduction_22
happyReduction_22 (_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_1)) `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (SEqual happy_var_1 happy_var_3
	) `HappyStk` happyRest

happyReduce_23 = happyReduce 7 13 happyReduction_23
happyReduction_23 (_ `HappyStk`
	(HappyAbsSyn15  happy_var_6) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_1)) `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (SArrayEqual happy_var_1 happy_var_3 happy_var_6
	) `HappyStk` happyRest

happyReduce_24 = happySpecReduce_1  14 happyReduction_24
happyReduction_24 (HappyAbsSyn13  happy_var_1)
	 =  HappyAbsSyn14
		 (StatementList Empty happy_var_1
	)
happyReduction_24 _  = notHappyAtAll 

happyReduce_25 = happySpecReduce_2  14 happyReduction_25
happyReduction_25 (HappyAbsSyn13  happy_var_2)
	(HappyAbsSyn14  happy_var_1)
	 =  HappyAbsSyn14
		 (StatementList happy_var_1 happy_var_2
	)
happyReduction_25 _ _  = notHappyAtAll 

happyReduce_26 = happySpecReduce_3  15 happyReduction_26
happyReduction_26 (HappyAbsSyn16  happy_var_3)
	(HappyTerminal (TOp happy_var_2))
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn15
		 (ExpOp happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_26 _ _ _  = notHappyAtAll 

happyReduce_27 = happySpecReduce_3  15 happyReduction_27
happyReduction_27 (HappyAbsSyn16  happy_var_3)
	(HappyTerminal (TComOp happy_var_2))
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn15
		 (ExpComOp happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_27 _ _ _  = notHappyAtAll 

happyReduce_28 = happySpecReduce_1  15 happyReduction_28
happyReduction_28 (HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn15
		 (happy_var_1
	)
happyReduction_28 _  = notHappyAtAll 

happyReduce_29 = happySpecReduce_1  16 happyReduction_29
happyReduction_29 (HappyTerminal (TIntLiteral happy_var_1))
	 =  HappyAbsSyn16
		 (ExpInt happy_var_1
	)
happyReduction_29 _  = notHappyAtAll 

happyReduce_30 = happySpecReduce_1  16 happyReduction_30
happyReduction_30 _
	 =  HappyAbsSyn16
		 (ExpBool True
	)

happyReduce_31 = happySpecReduce_1  16 happyReduction_31
happyReduction_31 _
	 =  HappyAbsSyn16
		 (ExpBool False
	)

happyReduce_32 = happySpecReduce_1  16 happyReduction_32
happyReduction_32 (HappyTerminal (TIdent happy_var_1))
	 =  HappyAbsSyn16
		 (ExpIdent happy_var_1
	)
happyReduction_32 _  = notHappyAtAll 

happyReduce_33 = happySpecReduce_1  16 happyReduction_33
happyReduction_33 _
	 =  HappyAbsSyn16
		 (ExpThis
	)

happyReduce_34 = happyReduce 4 16 happyReduction_34
happyReduction_34 (_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn16
		 (ExpNewIdent happy_var_2
	) `HappyStk` happyRest

happyReduce_35 = happyReduce 4 16 happyReduction_35
happyReduction_35 (_ `HappyStk`
	(HappyAbsSyn15  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn16
		 (ExpArray happy_var_1 happy_var_3
	) `HappyStk` happyRest

happyReduce_36 = happySpecReduce_3  16 happyReduction_36
happyReduction_36 _
	_
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn16
		 (ExpLength happy_var_1
	)
happyReduction_36 _ _ _  = notHappyAtAll 

happyReduce_37 = happyReduce 6 16 happyReduction_37
happyReduction_37 (_ `HappyStk`
	(HappyAbsSyn17  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent happy_var_3)) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn16
		 (ExpFCall happy_var_1 happy_var_3 happy_var_5
	) `HappyStk` happyRest

happyReduce_38 = happySpecReduce_2  16 happyReduction_38
happyReduction_38 (HappyAbsSyn15  happy_var_2)
	_
	 =  HappyAbsSyn16
		 (ExpNot happy_var_2
	)
happyReduction_38 _ _  = notHappyAtAll 

happyReduce_39 = happySpecReduce_3  16 happyReduction_39
happyReduction_39 _
	(HappyAbsSyn15  happy_var_2)
	_
	 =  HappyAbsSyn16
		 (ExpExp happy_var_2
	)
happyReduction_39 _ _ _  = notHappyAtAll 

happyReduce_40 = happyReduce 5 16 happyReduction_40
happyReduction_40 (_ `HappyStk`
	(HappyAbsSyn15  happy_var_4) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn16
		 (ExpNewInt happy_var_4
	) `HappyStk` happyRest

happyReduce_41 = happySpecReduce_1  17 happyReduction_41
happyReduction_41 (HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn17
		 (ExpListExp happy_var_1
	)
happyReduction_41 _  = notHappyAtAll 

happyReduce_42 = happySpecReduce_2  17 happyReduction_42
happyReduction_42 (HappyAbsSyn18  happy_var_2)
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn17
		 (ExpList happy_var_1 happy_var_2
	)
happyReduction_42 _ _  = notHappyAtAll 

happyReduce_43 = happySpecReduce_0  17 happyReduction_43
happyReduction_43  =  HappyAbsSyn17
		 (ExpListEmpty
	)

happyReduce_44 = happySpecReduce_2  18 happyReduction_44
happyReduction_44 (HappyAbsSyn15  happy_var_2)
	_
	 =  HappyAbsSyn18
		 (ExpRest happy_var_2
	)
happyReduction_44 _ _  = notHappyAtAll 

happyNewToken action sts stk [] =
	action 53 53 notHappyAtAll (HappyState action) sts stk []

happyNewToken action sts stk (tk:tks) =
	let cont i = action i i tk (HappyState action) sts stk tks in
	case tk of {
	TClass -> cont 19;
	TNew -> cont 20;
	TString -> cont 21;
	TStatic -> cont 22;
	TVoid -> cont 23;
	TMain -> cont 24;
	TPublic -> cont 25;
	TReturn -> cont 26;
	TExtend -> cont 27;
	TInt -> cont 28;
	TBool -> cont 29;
	TIf -> cont 30;
	TElse -> cont 31;
	TTrue -> cont 32;
	TFalse -> cont 33;
	TThis -> cont 34;
	TLength -> cont 35;
	TWhile -> cont 36;
	TIntLiteral happy_dollar_dollar -> cont 37;
	TIdent happy_dollar_dollar -> cont 38;
	TLeftBrace -> cont 39;
	TRightBrace -> cont 40;
	TComma -> cont 41;
	TLeftBrack -> cont 42;
	TRightBrack -> cont 43;
	TOp happy_dollar_dollar -> cont 44;
	TComOp happy_dollar_dollar -> cont 45;
	TLeftParen -> cont 46;
	TRightParen -> cont 47;
	TSemiColon -> cont 48;
	TPeriod -> cont 49;
	TNot -> cont 50;
	TEquals -> cont 51;
	TPrint -> cont 52;
	_ -> happyError' (tk:tks)
	}

happyError_ 53 tk tks = happyError' tks
happyError_ _ tk tks = happyError' (tk:tks)

newtype HappyIdentity a = HappyIdentity a
happyIdentity = HappyIdentity
happyRunIdentity (HappyIdentity a) = a

instance Functor HappyIdentity where
    fmap f (HappyIdentity a) = HappyIdentity (f a)

instance Applicative HappyIdentity where
    pure  = return
    (<*>) = ap
instance Monad HappyIdentity where
    return = HappyIdentity
    (HappyIdentity p) >>= q = q p

happyThen :: () => HappyIdentity a -> (a -> HappyIdentity b) -> HappyIdentity b
happyThen = (>>=)
happyReturn :: () => a -> HappyIdentity a
happyReturn = (return)
happyThen1 m k tks = (>>=) m (\a -> k a tks)
happyReturn1 :: () => a -> b -> HappyIdentity a
happyReturn1 = \a tks -> (return) a
happyError' :: () => [(Token)] -> HappyIdentity a
happyError' = HappyIdentity . parseError

javaish tks = happyRunIdentity happySomeParser where
  happySomeParser = happyThen (happyParse action_0 tks) (\x -> case x of {HappyAbsSyn4 z -> happyReturn z; _other -> notHappyAtAll })

happySeq = happyDontSeq


parseError :: [Token] -> a
parseError _ = error "Parse error"

data Program
    = Program MainClass ClassDeclList
      deriving (Show, Eq)

data MainClass
    = MClass String String Statement
      deriving (Show, Eq)

data ClassDeclList
    = ClassDeclList ClassDecl ClassDeclList
    | CEmpty
  deriving (Show, Eq)

data ClassDecl = ClassDecl Ident Ident VarDeclList MethodDeclList
  deriving (Show, Eq)

data MethodDeclList
    = MethodDeclList MethodDecl MethodDeclList
    | MEmpty
    deriving (Show, Eq)
data MethodDecl
    = MethodDecl Type Ident FormalList VarDeclList StatementList Exp
    deriving (Show, Eq)

data VarDeclList =
    VarDeclList Type Ident VarDeclList
    | VEmpty
    deriving (Show, Eq)

data FormalList =
    FormalList Type Ident FormalList
    | FEmpty
  deriving (Show, Eq)

data Type =
    TypeIntArray
    | TypeBoolean
    | TypeInt
    | TypeIdent Ident
    deriving (Show, Eq)

data Statement
    = Statement String
    | SList StatementList
    | SIfElse Exp Statement Statement
    | SWhile Exp Statement
    | SPrint Exp
    | SEqual Ident Exp
    | SArrayEqual Ident Exp Exp
    | StatementError
    deriving (Show, Eq)

data StatementList
    = StatementList StatementList Statement
    | Empty
    deriving (Show, Eq)

data Exp
    = Exp String
    | ExpOp Exp Char Exp
    | ExpComOp Exp Char Exp
    | ExpArray Exp Exp -- "Exp [ Exp ]"
    | ExpFCall Exp Ident ExpList -- Exp . Ident ( ExpList )
    | ExpInt Int
    | ExpNewInt Exp
    | ExpBool Bool -- True or False
    | ExpIdent Ident
    | ExpNewIdent Ident -- new Ident ()
    | ExpExp Exp -- Exp ( Exp )
    | ExpThis
    | ExpNot Exp
    | ExpLength Exp
    | ExpError
    deriving (Show, Eq)

data Op
     = And
     | LessThan
     | Plus
     | Minus
     | Times
     deriving (Show, Eq)

type Ident = String
type Integer_Literal = Int
data ExpList
    = ExpList Exp ExpRest
    | ExpListEmpty
    | ExpListExp Exp
    deriving (Show, Eq)
data ExpRest
    = ExpRest Exp
    deriving (Show, Eq)
{-# LINE 1 "templates/GenericTemplate.hs" #-}
{-# LINE 1 "templates/GenericTemplate.hs" #-}
{-# LINE 1 "<built-in>" #-}
{-# LINE 16 "<built-in>" #-}
{-# LINE 1 "/Library/Frameworks/GHC.framework/Versions/8.0.1-x86_64/usr/lib/ghc-8.0.1/include/ghcversion.h" #-}


















{-# LINE 17 "<built-in>" #-}
{-# LINE 1 "/var/folders/r6/c8w13tz97099w_r0q0n10yc00000gn/T/ghc21642_0/ghc_2.h" #-}



























































































































































































































































































































































































{-# LINE 18 "<built-in>" #-}
{-# LINE 1 "templates/GenericTemplate.hs" #-}
-- Id: GenericTemplate.hs,v 1.26 2005/01/14 14:47:22 simonmar Exp 


{-# LINE 13 "templates/GenericTemplate.hs" #-}


{-# LINE 46 "templates/GenericTemplate.hs" #-}









{-# LINE 67 "templates/GenericTemplate.hs" #-}


{-# LINE 77 "templates/GenericTemplate.hs" #-}










infixr 9 `HappyStk`
data HappyStk a = HappyStk a (HappyStk a)

-----------------------------------------------------------------------------
-- starting the parse

happyParse start_state = happyNewToken start_state notHappyAtAll notHappyAtAll

-----------------------------------------------------------------------------
-- Accepting the parse

-- If the current token is (1), it means we've just accepted a partial
-- parse (a %partial parser).  We must ignore the saved token on the top of
-- the stack in this case.
happyAccept (1) tk st sts (_ `HappyStk` ans `HappyStk` _) =
        happyReturn1 ans
happyAccept j tk st sts (HappyStk ans _) = 
         (happyReturn1 ans)

-----------------------------------------------------------------------------
-- Arrays only: do the next action


{-# LINE 155 "templates/GenericTemplate.hs" #-}

-----------------------------------------------------------------------------
-- HappyState data type (not arrays)



newtype HappyState b c = HappyState
        (Int ->                    -- token number
         Int ->                    -- token number (yes, again)
         b ->                           -- token semantic value
         HappyState b c ->              -- current state
         [HappyState b c] ->            -- state stack
         c)



-----------------------------------------------------------------------------
-- Shifting a token

happyShift new_state (1) tk st sts stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--     trace "shifting the error token" $
     new_state i i tk (HappyState (new_state)) ((st):(sts)) (stk)

happyShift new_state i tk st sts stk =
     happyNewToken new_state ((st):(sts)) ((HappyTerminal (tk))`HappyStk`stk)

-- happyReduce is specialised for the common cases.

happySpecReduce_0 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_0 nt fn j tk st@((HappyState (action))) sts stk
     = action nt j tk st ((st):(sts)) (fn `HappyStk` stk)

happySpecReduce_1 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_1 nt fn j tk _ sts@(((st@(HappyState (action))):(_))) (v1`HappyStk`stk')
     = let r = fn v1 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_2 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_2 nt fn j tk _ ((_):(sts@(((st@(HappyState (action))):(_))))) (v1`HappyStk`v2`HappyStk`stk')
     = let r = fn v1 v2 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_3 i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happySpecReduce_3 nt fn j tk _ ((_):(((_):(sts@(((st@(HappyState (action))):(_))))))) (v1`HappyStk`v2`HappyStk`v3`HappyStk`stk')
     = let r = fn v1 v2 v3 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happyReduce k i fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyReduce k nt fn j tk st sts stk
     = case happyDrop (k - ((1) :: Int)) sts of
         sts1@(((st1@(HappyState (action))):(_))) ->
                let r = fn stk in  -- it doesn't hurt to always seq here...
                happyDoSeq r (action nt j tk st1 sts1 r)

happyMonadReduce k nt fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyMonadReduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
          let drop_stk = happyDropStk k stk in
          happyThen1 (fn stk tk) (\r -> action nt j tk st1 sts1 (r `HappyStk` drop_stk))

happyMonad2Reduce k nt fn (1) tk st sts stk
     = happyFail (1) tk st sts stk
happyMonad2Reduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
         let drop_stk = happyDropStk k stk





             new_state = action

          in
          happyThen1 (fn stk tk) (\r -> happyNewToken new_state sts1 (r `HappyStk` drop_stk))

happyDrop (0) l = l
happyDrop n ((_):(t)) = happyDrop (n - ((1) :: Int)) t

happyDropStk (0) l = l
happyDropStk n (x `HappyStk` xs) = happyDropStk (n - ((1)::Int)) xs

-----------------------------------------------------------------------------
-- Moving to a new state after a reduction









happyGoto action j tk st = action j j tk (HappyState action)


-----------------------------------------------------------------------------
-- Error recovery ((1) is the error token)

-- parse error if we are in recovery and we fail again
happyFail (1) tk old_st _ stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--      trace "failing" $ 
        happyError_ i tk

{-  We don't need state discarding for our restricted implementation of
    "error".  In fact, it can cause some bogus parses, so I've disabled it
    for now --SDM

-- discard a state
happyFail  (1) tk old_st (((HappyState (action))):(sts)) 
                                                (saved_tok `HappyStk` _ `HappyStk` stk) =
--      trace ("discarding state, depth " ++ show (length stk))  $
        action (1) (1) tk (HappyState (action)) sts ((saved_tok`HappyStk`stk))
-}

-- Enter error recovery: generate an error token,
--                       save the old token and carry on.
happyFail  i tk (HappyState (action)) sts stk =
--      trace "entering error recovery" $
        action (1) (1) tk (HappyState (action)) sts ( (HappyErrorToken (i)) `HappyStk` stk)

-- Internal happy errors:

notHappyAtAll :: a
notHappyAtAll = error "Internal Happy error\n"

-----------------------------------------------------------------------------
-- Hack to get the typechecker to accept our action functions







-----------------------------------------------------------------------------
-- Seq-ing.  If the --strict flag is given, then Happy emits 
--      happySeq = happyDoSeq
-- otherwise it emits
--      happySeq = happyDontSeq

happyDoSeq, happyDontSeq :: a -> b -> b
happyDoSeq   a b = a `seq` b
happyDontSeq a b = b

-----------------------------------------------------------------------------
-- Don't inline any functions from the template.  GHC has a nasty habit
-- of deciding to inline happyGoto everywhere, which increases the size of
-- the generated parser quite a bit.









{-# NOINLINE happyShift #-}
{-# NOINLINE happySpecReduce_0 #-}
{-# NOINLINE happySpecReduce_1 #-}
{-# NOINLINE happySpecReduce_2 #-}
{-# NOINLINE happySpecReduce_3 #-}
{-# NOINLINE happyReduce #-}
{-# NOINLINE happyMonadReduce #-}
{-# NOINLINE happyGoto #-}
{-# NOINLINE happyFail #-}

-- end of Happy Template.

