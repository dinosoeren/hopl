{-# OPTIONS_GHC -w #-}
module Main( main ) where
import JavaishTok
import Control.Applicative(Applicative(..))
import Control.Monad (ap)

-- parser produced by Happy Version 1.19.5

data HappyAbsSyn t4 t5 t6 t7 t8 t9 t10 t11 t12 t13 t14 t15 t16 t17 t18 t19 t20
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
	| HappyAbsSyn19 t19
	| HappyAbsSyn20 t20

action_0 (21) = happyShift action_3
action_0 (4) = happyGoto action_4
action_0 (5) = happyGoto action_2
action_0 _ = happyFail

action_1 (21) = happyShift action_3
action_1 (5) = happyGoto action_2
action_1 _ = happyFail

action_2 (21) = happyShift action_8
action_2 (6) = happyGoto action_6
action_2 (7) = happyGoto action_7
action_2 _ = happyReduce_4

action_3 (40) = happyShift action_5
action_3 _ = happyFail

action_4 (55) = happyAccept
action_4 _ = happyFail

action_5 (41) = happyShift action_11
action_5 _ = happyFail

action_6 _ = happyReduce_1

action_7 (21) = happyShift action_8
action_7 (6) = happyGoto action_10
action_7 (7) = happyGoto action_7
action_7 _ = happyReduce_4

action_8 (40) = happyShift action_9
action_8 _ = happyFail

action_9 (29) = happyShift action_13
action_9 (41) = happyShift action_14
action_9 _ = happyFail

action_10 _ = happyReduce_3

action_11 (27) = happyShift action_12
action_11 _ = happyFail

action_12 (24) = happyShift action_22
action_12 _ = happyFail

action_13 (40) = happyShift action_21
action_13 _ = happyFail

action_14 (30) = happyShift action_18
action_14 (31) = happyShift action_19
action_14 (40) = happyShift action_20
action_14 (10) = happyGoto action_15
action_14 (11) = happyGoto action_16
action_14 (13) = happyGoto action_17
action_14 _ = happyReduce_11

action_15 (27) = happyShift action_29
action_15 (8) = happyGoto action_27
action_15 (9) = happyGoto action_28
action_15 _ = happyReduce_8

action_16 _ = happyReduce_10

action_17 (40) = happyShift action_26
action_17 _ = happyFail

action_18 (44) = happyShift action_25
action_18 _ = happyReduce_18

action_19 _ = happyReduce_17

action_20 _ = happyReduce_19

action_21 (41) = happyShift action_24
action_21 _ = happyFail

action_22 (25) = happyShift action_23
action_22 _ = happyFail

action_23 (26) = happyShift action_36
action_23 _ = happyFail

action_24 (30) = happyShift action_18
action_24 (31) = happyShift action_19
action_24 (40) = happyShift action_20
action_24 (10) = happyGoto action_35
action_24 (11) = happyGoto action_16
action_24 (13) = happyGoto action_17
action_24 _ = happyReduce_11

action_25 (45) = happyShift action_34
action_25 _ = happyFail

action_26 (50) = happyShift action_33
action_26 _ = happyFail

action_27 (42) = happyShift action_32
action_27 _ = happyFail

action_28 (27) = happyShift action_29
action_28 (8) = happyGoto action_31
action_28 (9) = happyGoto action_28
action_28 _ = happyReduce_8

action_29 (30) = happyShift action_18
action_29 (31) = happyShift action_19
action_29 (40) = happyShift action_20
action_29 (13) = happyGoto action_30
action_29 _ = happyFail

action_30 (40) = happyShift action_40
action_30 _ = happyFail

action_31 _ = happyReduce_7

action_32 _ = happyReduce_5

action_33 (30) = happyShift action_18
action_33 (31) = happyShift action_19
action_33 (40) = happyShift action_20
action_33 (11) = happyGoto action_39
action_33 (13) = happyGoto action_17
action_33 _ = happyReduce_12

action_34 _ = happyReduce_16

action_35 (27) = happyShift action_29
action_35 (8) = happyGoto action_38
action_35 (9) = happyGoto action_28
action_35 _ = happyReduce_8

action_36 (48) = happyShift action_37
action_36 _ = happyFail

action_37 (23) = happyShift action_43
action_37 _ = happyFail

action_38 (42) = happyShift action_42
action_38 _ = happyFail

action_39 _ = happyReduce_13

action_40 (48) = happyShift action_41
action_40 _ = happyFail

action_41 (30) = happyShift action_18
action_41 (31) = happyShift action_19
action_41 (40) = happyShift action_20
action_41 (12) = happyGoto action_45
action_41 (13) = happyGoto action_46
action_41 _ = happyFail

action_42 _ = happyReduce_6

action_43 (44) = happyShift action_44
action_43 _ = happyFail

action_44 (45) = happyShift action_49
action_44 _ = happyFail

action_45 (49) = happyShift action_48
action_45 _ = happyFail

action_46 (40) = happyShift action_47
action_46 _ = happyFail

action_47 (30) = happyShift action_18
action_47 (31) = happyShift action_19
action_47 (40) = happyShift action_20
action_47 (12) = happyGoto action_52
action_47 (13) = happyGoto action_46
action_47 _ = happyReduce_14

action_48 (41) = happyShift action_51
action_48 _ = happyFail

action_49 (40) = happyShift action_50
action_49 _ = happyFail

action_50 (49) = happyShift action_54
action_50 _ = happyFail

action_51 (30) = happyShift action_18
action_51 (31) = happyShift action_19
action_51 (40) = happyShift action_20
action_51 (10) = happyGoto action_53
action_51 (11) = happyGoto action_16
action_51 (13) = happyGoto action_17
action_51 _ = happyReduce_11

action_52 _ = happyReduce_15

action_53 (32) = happyShift action_58
action_53 (38) = happyShift action_59
action_53 (40) = happyShift action_60
action_53 (41) = happyShift action_61
action_53 (54) = happyShift action_62
action_53 (14) = happyGoto action_56
action_53 (15) = happyGoto action_57
action_53 _ = happyFail

action_54 (41) = happyShift action_55
action_54 _ = happyFail

action_55 (32) = happyShift action_58
action_55 (38) = happyShift action_59
action_55 (40) = happyShift action_60
action_55 (41) = happyShift action_61
action_55 (54) = happyShift action_62
action_55 (14) = happyGoto action_71
action_55 _ = happyFail

action_56 _ = happyReduce_26

action_57 (28) = happyShift action_70
action_57 (32) = happyShift action_58
action_57 (38) = happyShift action_59
action_57 (40) = happyShift action_60
action_57 (41) = happyShift action_61
action_57 (54) = happyShift action_62
action_57 (14) = happyGoto action_69
action_57 _ = happyFail

action_58 (48) = happyShift action_68
action_58 _ = happyFail

action_59 (48) = happyShift action_67
action_59 _ = happyFail

action_60 (44) = happyShift action_65
action_60 (53) = happyShift action_66
action_60 _ = happyFail

action_61 (32) = happyShift action_58
action_61 (38) = happyShift action_59
action_61 (40) = happyShift action_60
action_61 (41) = happyShift action_61
action_61 (54) = happyShift action_62
action_61 (14) = happyGoto action_56
action_61 (15) = happyGoto action_64
action_61 _ = happyFail

action_62 (48) = happyShift action_63
action_62 _ = happyFail

action_63 (22) = happyShift action_76
action_63 (34) = happyShift action_77
action_63 (35) = happyShift action_78
action_63 (36) = happyShift action_79
action_63 (39) = happyShift action_80
action_63 (40) = happyShift action_81
action_63 (48) = happyShift action_82
action_63 (52) = happyShift action_83
action_63 (16) = happyGoto action_89
action_63 (17) = happyGoto action_74
action_63 (18) = happyGoto action_75
action_63 _ = happyFail

action_64 (32) = happyShift action_58
action_64 (38) = happyShift action_59
action_64 (40) = happyShift action_60
action_64 (41) = happyShift action_61
action_64 (42) = happyShift action_88
action_64 (54) = happyShift action_62
action_64 (14) = happyGoto action_69
action_64 _ = happyFail

action_65 (22) = happyShift action_76
action_65 (34) = happyShift action_77
action_65 (35) = happyShift action_78
action_65 (36) = happyShift action_79
action_65 (39) = happyShift action_80
action_65 (40) = happyShift action_81
action_65 (48) = happyShift action_82
action_65 (52) = happyShift action_83
action_65 (16) = happyGoto action_87
action_65 (17) = happyGoto action_74
action_65 (18) = happyGoto action_75
action_65 _ = happyFail

action_66 (22) = happyShift action_76
action_66 (34) = happyShift action_77
action_66 (35) = happyShift action_78
action_66 (36) = happyShift action_79
action_66 (39) = happyShift action_80
action_66 (40) = happyShift action_81
action_66 (48) = happyShift action_82
action_66 (52) = happyShift action_83
action_66 (16) = happyGoto action_86
action_66 (17) = happyGoto action_74
action_66 (18) = happyGoto action_75
action_66 _ = happyFail

action_67 (22) = happyShift action_76
action_67 (34) = happyShift action_77
action_67 (35) = happyShift action_78
action_67 (36) = happyShift action_79
action_67 (39) = happyShift action_80
action_67 (40) = happyShift action_81
action_67 (48) = happyShift action_82
action_67 (52) = happyShift action_83
action_67 (16) = happyGoto action_85
action_67 (17) = happyGoto action_74
action_67 (18) = happyGoto action_75
action_67 _ = happyFail

action_68 (22) = happyShift action_76
action_68 (34) = happyShift action_77
action_68 (35) = happyShift action_78
action_68 (36) = happyShift action_79
action_68 (39) = happyShift action_80
action_68 (40) = happyShift action_81
action_68 (48) = happyShift action_82
action_68 (52) = happyShift action_83
action_68 (16) = happyGoto action_84
action_68 (17) = happyGoto action_74
action_68 (18) = happyGoto action_75
action_68 _ = happyFail

action_69 _ = happyReduce_27

action_70 (22) = happyShift action_76
action_70 (34) = happyShift action_77
action_70 (35) = happyShift action_78
action_70 (36) = happyShift action_79
action_70 (39) = happyShift action_80
action_70 (40) = happyShift action_81
action_70 (48) = happyShift action_82
action_70 (52) = happyShift action_83
action_70 (16) = happyGoto action_73
action_70 (17) = happyGoto action_74
action_70 (18) = happyGoto action_75
action_70 _ = happyFail

action_71 (42) = happyShift action_72
action_71 _ = happyFail

action_72 (42) = happyShift action_104
action_72 _ = happyFail

action_73 (46) = happyShift action_90
action_73 (47) = happyShift action_91
action_73 (50) = happyShift action_103
action_73 _ = happyFail

action_74 _ = happyReduce_30

action_75 (44) = happyShift action_101
action_75 (51) = happyShift action_102
action_75 _ = happyReduce_32

action_76 (30) = happyShift action_99
action_76 (40) = happyShift action_100
action_76 _ = happyFail

action_77 _ = happyReduce_37

action_78 _ = happyReduce_38

action_79 _ = happyReduce_40

action_80 _ = happyReduce_36

action_81 _ = happyReduce_39

action_82 (22) = happyShift action_76
action_82 (34) = happyShift action_77
action_82 (35) = happyShift action_78
action_82 (36) = happyShift action_79
action_82 (39) = happyShift action_80
action_82 (40) = happyShift action_81
action_82 (48) = happyShift action_82
action_82 (52) = happyShift action_83
action_82 (16) = happyGoto action_98
action_82 (17) = happyGoto action_74
action_82 (18) = happyGoto action_75
action_82 _ = happyFail

action_83 (22) = happyShift action_76
action_83 (34) = happyShift action_77
action_83 (35) = happyShift action_78
action_83 (36) = happyShift action_79
action_83 (39) = happyShift action_80
action_83 (40) = happyShift action_81
action_83 (48) = happyShift action_82
action_83 (52) = happyShift action_83
action_83 (17) = happyGoto action_97
action_83 (18) = happyGoto action_75
action_83 _ = happyFail

action_84 (46) = happyShift action_90
action_84 (47) = happyShift action_91
action_84 (49) = happyShift action_96
action_84 _ = happyFail

action_85 (46) = happyShift action_90
action_85 (47) = happyShift action_91
action_85 (49) = happyShift action_95
action_85 _ = happyFail

action_86 (46) = happyShift action_90
action_86 (47) = happyShift action_91
action_86 (50) = happyShift action_94
action_86 _ = happyFail

action_87 (45) = happyShift action_93
action_87 (46) = happyShift action_90
action_87 (47) = happyShift action_91
action_87 _ = happyFail

action_88 _ = happyReduce_20

action_89 (46) = happyShift action_90
action_89 (47) = happyShift action_91
action_89 (49) = happyShift action_92
action_89 _ = happyFail

action_90 (22) = happyShift action_76
action_90 (34) = happyShift action_77
action_90 (35) = happyShift action_78
action_90 (36) = happyShift action_79
action_90 (39) = happyShift action_80
action_90 (40) = happyShift action_81
action_90 (48) = happyShift action_82
action_90 (52) = happyShift action_83
action_90 (17) = happyGoto action_117
action_90 (18) = happyGoto action_75
action_90 _ = happyFail

action_91 (22) = happyShift action_76
action_91 (34) = happyShift action_77
action_91 (35) = happyShift action_78
action_91 (36) = happyShift action_79
action_91 (39) = happyShift action_80
action_91 (40) = happyShift action_81
action_91 (48) = happyShift action_82
action_91 (52) = happyShift action_83
action_91 (17) = happyGoto action_116
action_91 (18) = happyGoto action_75
action_91 _ = happyFail

action_92 (50) = happyShift action_115
action_92 _ = happyFail

action_93 (53) = happyShift action_114
action_93 _ = happyFail

action_94 _ = happyReduce_24

action_95 (32) = happyShift action_58
action_95 (38) = happyShift action_59
action_95 (40) = happyShift action_60
action_95 (41) = happyShift action_61
action_95 (54) = happyShift action_62
action_95 (14) = happyGoto action_113
action_95 _ = happyFail

action_96 (32) = happyShift action_58
action_96 (38) = happyShift action_59
action_96 (40) = happyShift action_60
action_96 (41) = happyShift action_61
action_96 (54) = happyShift action_62
action_96 (14) = happyGoto action_112
action_96 _ = happyFail

action_97 _ = happyReduce_31

action_98 (46) = happyShift action_90
action_98 (47) = happyShift action_91
action_98 (49) = happyShift action_111
action_98 _ = happyFail

action_99 (44) = happyShift action_110
action_99 _ = happyFail

action_100 (48) = happyShift action_109
action_100 _ = happyFail

action_101 (22) = happyShift action_76
action_101 (34) = happyShift action_77
action_101 (35) = happyShift action_78
action_101 (36) = happyShift action_79
action_101 (39) = happyShift action_80
action_101 (40) = happyShift action_81
action_101 (48) = happyShift action_82
action_101 (52) = happyShift action_83
action_101 (16) = happyGoto action_108
action_101 (17) = happyGoto action_74
action_101 (18) = happyGoto action_75
action_101 _ = happyFail

action_102 (37) = happyShift action_106
action_102 (40) = happyShift action_107
action_102 _ = happyFail

action_103 (42) = happyShift action_105
action_103 _ = happyFail

action_104 _ = happyReduce_2

action_105 _ = happyReduce_9

action_106 _ = happyReduce_34

action_107 (48) = happyShift action_123
action_107 _ = happyFail

action_108 (45) = happyShift action_122
action_108 (46) = happyShift action_90
action_108 (47) = happyShift action_91
action_108 _ = happyFail

action_109 (49) = happyShift action_121
action_109 _ = happyFail

action_110 (22) = happyShift action_76
action_110 (34) = happyShift action_77
action_110 (35) = happyShift action_78
action_110 (36) = happyShift action_79
action_110 (39) = happyShift action_80
action_110 (40) = happyShift action_81
action_110 (48) = happyShift action_82
action_110 (52) = happyShift action_83
action_110 (16) = happyGoto action_120
action_110 (17) = happyGoto action_74
action_110 (18) = happyGoto action_75
action_110 _ = happyFail

action_111 _ = happyReduce_43

action_112 (33) = happyShift action_119
action_112 _ = happyFail

action_113 _ = happyReduce_22

action_114 (22) = happyShift action_76
action_114 (34) = happyShift action_77
action_114 (35) = happyShift action_78
action_114 (36) = happyShift action_79
action_114 (39) = happyShift action_80
action_114 (40) = happyShift action_81
action_114 (48) = happyShift action_82
action_114 (52) = happyShift action_83
action_114 (16) = happyGoto action_118
action_114 (17) = happyGoto action_74
action_114 (18) = happyGoto action_75
action_114 _ = happyFail

action_115 _ = happyReduce_23

action_116 _ = happyReduce_29

action_117 _ = happyReduce_28

action_118 (46) = happyShift action_90
action_118 (47) = happyShift action_91
action_118 (50) = happyShift action_128
action_118 _ = happyFail

action_119 (32) = happyShift action_58
action_119 (38) = happyShift action_59
action_119 (40) = happyShift action_60
action_119 (41) = happyShift action_61
action_119 (54) = happyShift action_62
action_119 (14) = happyGoto action_127
action_119 _ = happyFail

action_120 (45) = happyShift action_126
action_120 (46) = happyShift action_90
action_120 (47) = happyShift action_91
action_120 _ = happyFail

action_121 _ = happyReduce_42

action_122 _ = happyReduce_33

action_123 (22) = happyShift action_76
action_123 (34) = happyShift action_77
action_123 (35) = happyShift action_78
action_123 (36) = happyShift action_79
action_123 (39) = happyShift action_80
action_123 (40) = happyShift action_81
action_123 (48) = happyShift action_82
action_123 (52) = happyShift action_83
action_123 (16) = happyGoto action_124
action_123 (17) = happyGoto action_74
action_123 (18) = happyGoto action_75
action_123 (19) = happyGoto action_125
action_123 _ = happyReduce_46

action_124 (43) = happyShift action_131
action_124 (46) = happyShift action_90
action_124 (47) = happyShift action_91
action_124 (20) = happyGoto action_130
action_124 _ = happyReduce_44

action_125 (49) = happyShift action_129
action_125 _ = happyFail

action_126 _ = happyReduce_41

action_127 _ = happyReduce_21

action_128 _ = happyReduce_25

action_129 _ = happyReduce_35

action_130 _ = happyReduce_45

action_131 (22) = happyShift action_76
action_131 (34) = happyShift action_77
action_131 (35) = happyShift action_78
action_131 (36) = happyShift action_79
action_131 (39) = happyShift action_80
action_131 (40) = happyShift action_81
action_131 (48) = happyShift action_82
action_131 (52) = happyShift action_83
action_131 (16) = happyGoto action_132
action_131 (17) = happyGoto action_74
action_131 (18) = happyGoto action_75
action_131 _ = happyFail

action_132 (46) = happyShift action_90
action_132 (47) = happyShift action_91
action_132 _ = happyReduce_47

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
	(HappyAbsSyn14  happy_var_15) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_12)) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_2)) `HappyStk`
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
	(HappyTerminal (TIdent _ happy_var_2)) `HappyStk`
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
	(HappyTerminal (TIdent _ happy_var_4)) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_2)) `HappyStk`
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
	(HappyAbsSyn16  happy_var_11) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_9) `HappyStk`
	(HappyAbsSyn10  happy_var_8) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn12  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_3)) `HappyStk`
	(HappyAbsSyn13  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn9
		 (MethodDecl happy_var_2 happy_var_3 happy_var_5 happy_var_8 happy_var_9 happy_var_11
	) `HappyStk` happyRest

happyReduce_10 = happySpecReduce_1  10 happyReduction_10
happyReduction_10 (HappyAbsSyn11  happy_var_1)
	 =  HappyAbsSyn10
		 (happy_var_1
	)
happyReduction_10 _  = notHappyAtAll 

happyReduce_11 = happySpecReduce_0  10 happyReduction_11
happyReduction_11  =  HappyAbsSyn10
		 (VEmpty
	)

happyReduce_12 = happySpecReduce_3  11 happyReduction_12
happyReduction_12 _
	(HappyTerminal (TIdent _ happy_var_2))
	(HappyAbsSyn13  happy_var_1)
	 =  HappyAbsSyn11
		 (VarDeclList happy_var_1 happy_var_2 VEmpty
	)
happyReduction_12 _ _ _  = notHappyAtAll 

happyReduce_13 = happyReduce 4 11 happyReduction_13
happyReduction_13 ((HappyAbsSyn11  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_2)) `HappyStk`
	(HappyAbsSyn13  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn11
		 (VarDeclList happy_var_1 happy_var_2 happy_var_4
	) `HappyStk` happyRest

happyReduce_14 = happySpecReduce_2  12 happyReduction_14
happyReduction_14 (HappyTerminal (TIdent _ happy_var_2))
	(HappyAbsSyn13  happy_var_1)
	 =  HappyAbsSyn12
		 (FormalList happy_var_1 happy_var_2 FEmpty
	)
happyReduction_14 _ _  = notHappyAtAll 

happyReduce_15 = happySpecReduce_3  12 happyReduction_15
happyReduction_15 (HappyAbsSyn12  happy_var_3)
	(HappyTerminal (TIdent _ happy_var_2))
	(HappyAbsSyn13  happy_var_1)
	 =  HappyAbsSyn12
		 (FormalList happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_15 _ _ _  = notHappyAtAll 

happyReduce_16 = happySpecReduce_3  13 happyReduction_16
happyReduction_16 _
	_
	_
	 =  HappyAbsSyn13
		 (TypeIntArray
	)

happyReduce_17 = happySpecReduce_1  13 happyReduction_17
happyReduction_17 _
	 =  HappyAbsSyn13
		 (TypeBoolean
	)

happyReduce_18 = happySpecReduce_1  13 happyReduction_18
happyReduction_18 _
	 =  HappyAbsSyn13
		 (TypeInt
	)

happyReduce_19 = happySpecReduce_1  13 happyReduction_19
happyReduction_19 (HappyTerminal (TIdent _ happy_var_1))
	 =  HappyAbsSyn13
		 (TypeIdent happy_var_1
	)
happyReduction_19 _  = notHappyAtAll 

happyReduce_20 = happySpecReduce_3  14 happyReduction_20
happyReduction_20 _
	(HappyAbsSyn15  happy_var_2)
	_
	 =  HappyAbsSyn14
		 (SList happy_var_2
	)
happyReduction_20 _ _ _  = notHappyAtAll 

happyReduce_21 = happyReduce 7 14 happyReduction_21
happyReduction_21 ((HappyAbsSyn14  happy_var_7) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn14  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SIfElse happy_var_3 happy_var_5 happy_var_7
	) `HappyStk` happyRest

happyReduce_22 = happyReduce 5 14 happyReduction_22
happyReduction_22 ((HappyAbsSyn14  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SWhile happy_var_3 happy_var_5
	) `HappyStk` happyRest

happyReduce_23 = happyReduce 5 14 happyReduction_23
happyReduction_23 (_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SPrint happy_var_3
	) `HappyStk` happyRest

happyReduce_24 = happyReduce 4 14 happyReduction_24
happyReduction_24 (_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_1)) `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SEqual happy_var_1 happy_var_3
	) `HappyStk` happyRest

happyReduce_25 = happyReduce 7 14 happyReduction_25
happyReduction_25 (_ `HappyStk`
	(HappyAbsSyn16  happy_var_6) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_1)) `HappyStk`
	happyRest)
	 = HappyAbsSyn14
		 (SArrayEqual happy_var_1 happy_var_3 happy_var_6
	) `HappyStk` happyRest

happyReduce_26 = happySpecReduce_1  15 happyReduction_26
happyReduction_26 (HappyAbsSyn14  happy_var_1)
	 =  HappyAbsSyn15
		 (StatementList Empty happy_var_1
	)
happyReduction_26 _  = notHappyAtAll 

happyReduce_27 = happySpecReduce_2  15 happyReduction_27
happyReduction_27 (HappyAbsSyn14  happy_var_2)
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn15
		 (StatementList happy_var_1 happy_var_2
	)
happyReduction_27 _ _  = notHappyAtAll 

happyReduce_28 = happySpecReduce_3  16 happyReduction_28
happyReduction_28 (HappyAbsSyn17  happy_var_3)
	(HappyTerminal (TOp _ happy_var_2))
	(HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn16
		 (ExpOp happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_28 _ _ _  = notHappyAtAll 

happyReduce_29 = happySpecReduce_3  16 happyReduction_29
happyReduction_29 (HappyAbsSyn17  happy_var_3)
	(HappyTerminal (TComOp _ happy_var_2))
	(HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn16
		 (ExpComOp happy_var_1 happy_var_2 happy_var_3
	)
happyReduction_29 _ _ _  = notHappyAtAll 

happyReduce_30 = happySpecReduce_1  16 happyReduction_30
happyReduction_30 (HappyAbsSyn17  happy_var_1)
	 =  HappyAbsSyn16
		 (happy_var_1
	)
happyReduction_30 _  = notHappyAtAll 

happyReduce_31 = happySpecReduce_2  17 happyReduction_31
happyReduction_31 (HappyAbsSyn17  happy_var_2)
	_
	 =  HappyAbsSyn17
		 (ExpNot happy_var_2
	)
happyReduction_31 _ _  = notHappyAtAll 

happyReduce_32 = happySpecReduce_1  17 happyReduction_32
happyReduction_32 (HappyAbsSyn18  happy_var_1)
	 =  HappyAbsSyn17
		 (happy_var_1
	)
happyReduction_32 _  = notHappyAtAll 

happyReduce_33 = happyReduce 4 18 happyReduction_33
happyReduction_33 (_ `HappyStk`
	(HappyAbsSyn16  happy_var_3) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn18  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn18
		 (ExpArray happy_var_1 happy_var_3
	) `HappyStk` happyRest

happyReduce_34 = happySpecReduce_3  18 happyReduction_34
happyReduction_34 _
	_
	(HappyAbsSyn18  happy_var_1)
	 =  HappyAbsSyn18
		 (ExpLength happy_var_1
	)
happyReduction_34 _ _ _  = notHappyAtAll 

happyReduce_35 = happyReduce 6 18 happyReduction_35
happyReduction_35 (_ `HappyStk`
	(HappyAbsSyn19  happy_var_5) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_3)) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn18  happy_var_1) `HappyStk`
	happyRest)
	 = HappyAbsSyn18
		 (ExpFCall happy_var_1 happy_var_3 happy_var_5
	) `HappyStk` happyRest

happyReduce_36 = happySpecReduce_1  18 happyReduction_36
happyReduction_36 (HappyTerminal (TIntLiteral _ happy_var_1))
	 =  HappyAbsSyn18
		 (ExpInt happy_var_1
	)
happyReduction_36 _  = notHappyAtAll 

happyReduce_37 = happySpecReduce_1  18 happyReduction_37
happyReduction_37 _
	 =  HappyAbsSyn18
		 (ExpBool True
	)

happyReduce_38 = happySpecReduce_1  18 happyReduction_38
happyReduction_38 _
	 =  HappyAbsSyn18
		 (ExpBool False
	)

happyReduce_39 = happySpecReduce_1  18 happyReduction_39
happyReduction_39 (HappyTerminal (TIdent _ happy_var_1))
	 =  HappyAbsSyn18
		 (ExpIdent happy_var_1
	)
happyReduction_39 _  = notHappyAtAll 

happyReduce_40 = happySpecReduce_1  18 happyReduction_40
happyReduction_40 _
	 =  HappyAbsSyn18
		 (ExpThis
	)

happyReduce_41 = happyReduce 5 18 happyReduction_41
happyReduction_41 (_ `HappyStk`
	(HappyAbsSyn16  happy_var_4) `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn18
		 (ExpNewInt happy_var_4
	) `HappyStk` happyRest

happyReduce_42 = happyReduce 4 18 happyReduction_42
happyReduction_42 (_ `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TIdent _ happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn18
		 (ExpNewIdent happy_var_2
	) `HappyStk` happyRest

happyReduce_43 = happySpecReduce_3  18 happyReduction_43
happyReduction_43 _
	(HappyAbsSyn16  happy_var_2)
	_
	 =  HappyAbsSyn18
		 (ExpExp happy_var_2
	)
happyReduction_43 _ _ _  = notHappyAtAll 

happyReduce_44 = happySpecReduce_1  19 happyReduction_44
happyReduction_44 (HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn19
		 (ExpListExp happy_var_1
	)
happyReduction_44 _  = notHappyAtAll 

happyReduce_45 = happySpecReduce_2  19 happyReduction_45
happyReduction_45 (HappyAbsSyn20  happy_var_2)
	(HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn19
		 (ExpList happy_var_1 happy_var_2
	)
happyReduction_45 _ _  = notHappyAtAll 

happyReduce_46 = happySpecReduce_0  19 happyReduction_46
happyReduction_46  =  HappyAbsSyn19
		 (ExpListEmpty
	)

happyReduce_47 = happySpecReduce_2  20 happyReduction_47
happyReduction_47 (HappyAbsSyn16  happy_var_2)
	_
	 =  HappyAbsSyn20
		 (ExpRest happy_var_2
	)
happyReduction_47 _ _  = notHappyAtAll 

happyNewToken action sts stk [] =
	action 55 55 notHappyAtAll (HappyState action) sts stk []

happyNewToken action sts stk (tk:tks) =
	let cont i = action i i tk (HappyState action) sts stk tks in
	case tk of {
	TClass _ -> cont 21;
	TNew _ -> cont 22;
	TString _ -> cont 23;
	TStatic _ -> cont 24;
	TVoid _ -> cont 25;
	TMain _ -> cont 26;
	TPublic _ -> cont 27;
	TReturn _ -> cont 28;
	TExtend _ -> cont 29;
	TInt _ -> cont 30;
	TBool _ -> cont 31;
	TIf _ -> cont 32;
	TElse _ -> cont 33;
	TTrue _ -> cont 34;
	TFalse _ -> cont 35;
	TThis _ -> cont 36;
	TLength _ -> cont 37;
	TWhile _ -> cont 38;
	TIntLiteral _ happy_dollar_dollar -> cont 39;
	TIdent _ happy_dollar_dollar -> cont 40;
	TLeftBrace _ -> cont 41;
	TRightBrace _ -> cont 42;
	TComma _ -> cont 43;
	TLeftBrack _ -> cont 44;
	TRightBrack _ -> cont 45;
	TOp _ happy_dollar_dollar -> cont 46;
	TComOp _ happy_dollar_dollar -> cont 47;
	TLeftParen _ -> cont 48;
	TRightParen _ -> cont 49;
	TSemiColon _ -> cont 50;
	TPeriod _ -> cont 51;
	TNot _ -> cont 52;
	TEquals _ -> cont 53;
	TPrint _ -> cont 54;
	_ -> happyError' (tk:tks)
	}

happyError_ 55 tk tks = happyError' tks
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


-- "tuple" = "double", "triple", "quadruple", ...

-- type Program = ( MainClass, ClassDeclList )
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

getLineNum :: AlexPosn -> Int
getLineNum (AlexPn offset lineNum colNum) = lineNum

getColumnNum :: AlexPosn -> Int
getColumnNum (AlexPn offset lineNum colNum) = colNum

-- alexScanTokens :: String ‐> [token]

--alexScanTokens2 str = go (alexStartPos, '\n', str)

alexScanTokens2 str = go (alexStartPos, '\n', [], str)
    where go inp@(pos, _, _, str) =
            case alexScan inp 0 of
                AlexEOF -> []
                ( AlexError _ ) -> error ("lexical error @ line " ++ show (getLineNum(pos)) ++ " and column " ++ show (getColumnNum(pos)))
                ( AlexSkip inp' len ) -> go inp'
                ( AlexToken inp' len act ) -> act pos (take len str) : go inp'

parseError :: [Token] -> a
parseError tokenList = let pos = tokenPosn(head(tokenList))
    in
    error ( show(getLineNum(pos)) ++ ":" ++ show(getColumnNum(pos)) ++ " error: " ++ msg (head(tokenList)) )
    where msg token =
            case token of
                ( TSemiColon _ ) -> "unexpected semicolon"
                ( TIdent _ v ) -> "unexpected variable " ++ v
                _ -> "\n\nCall Suicide Prevention Hotline @ 1-800-273-8255.\n"

main = do
  inStr <- getContents
  let parseTree = javaish (alexScanTokens2 inStr)
  putStrLn ("parseTree:" ++ show(parseTree))
  print "done"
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

