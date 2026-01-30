$ERRORPRINT
$XREF
$PAGEWIDTH(79)
$INCLUDE(MACRO_F.ASM)
$LIST
NAME NA
;***********************************
;
;       1997 / 03 / 06 VER 1.03
;       1997 / 03 / 18 VER 1.04
;       1997 / 04 / 07 VER 1.05
;       1999 / 01 / 21 VER 2.09
;       2000 / 01 / 19 VER 2.17
;       2001 / 03 / 19 VER 2.20
;       2001 / 03 / 21 VER 3.00
;       2001 / 04 / 20 VER 3.01
;       2001 / 11 / 30 VER 3.10
;       2001 / 12 / 25 VER 3.20
;       2001 / 12 / 27 VER 3.21
;
;       2002 / 12 / 13 VER CALC BUG
;
;       2003 / 10 / 06 VER 1.00
;       2003 / 12 / 26 VER HANGUL
;       2006 / 12 / 13 VER 110_2
;	2026 / 01 / 29 VER TEST_MODE
;
;
;
;***********************************
;
;++++++++++++++++++++++++++++++++++++++++++++++++
WORKBUF         EQU     53H
;++++++++++++++++++++++++++++++++++++++++++++++++
HSIZE_1 EQU     40
PORT_PHOTO_IN1          EQU     08800H ;0E000H
;
 PUBLIC  DISPLAY_SCREEN,DISPLAY_SCREEN_NC
 PUBLIC  SCREEN_BLOCK_CLEAR,SCREEN_BLOCK_MARK
 PUBLIC  SCREEN_BLOCK_CLEAR_216,SCREEN_BLOCK_MARK_216
 PUBLIC  CURSOR_POSITION_SET,LINE_TABLE
 PUBLIC  V_LINE_D,H_LINE,S_LINE,V_LINE_CLR
 PUBLIC  H_LINE_START_3,DSP_ASCII,DSP_ASCII1
 PUBLIC  DISPLAY_DIGIT_CALC,DISPLAY_DIGIT_CALC_DP
 PUBLIC  DSP_S216,DSP_DF_WEIGHT
 PUBLIC  DSP_COUNT_UNDER,DSP_COUNT_PASS,DSP_COUNT_OVER
 PUBLIC  DSP_RATIO_PASS,DSP_RATIO_UNDER,DSP_RATIO_OVER
 PUBLIC  DSP_SET_UNDER,DSP_SET_PASS,DSP_SET_OVER
 PUBLIC  DSP_TIME,DSP_DATE,DSP_WEIGHT_2
 PUBLIC  DSP_WEIGHT,DSP_WEIGHT_AC,DSP_CONV_2,DSP_CONV_1P
 PUBLIC  DSP_CONV_1,DSP_CONV_1_DP,DSP_CONV_2P
 PUBLIC  DSP_CONV_2_DP,DSP_UNIT,DSP_PART_NUM
 PUBLIC  DSP_WEIGHT_MINUS,DSP_ICON_ZERO_ON,DSP_ICON_ZERO_OFF
 PUBLIC  DSP_ICON_OPR,DSP_ICON_HOLD,DSP_ICON_METAL
 PUBLIC  DSP_ICON_PRT,DSP_ICON_TX,DSP_ICON_RX
 PUBLIC  DSP_ICON_ZERO,DSP_ICON_STABLE
 PUBLIC  DSP_ICON_ZTRK_OFF,DSP_ICON_ZTRK_P,DSP_ICON_ZTRK_M,DSP_ICON_ZTRK_C
 PUBLIC  DISPLAY_VALUE_B,DSP_ENABLE_CK,DISPLAY_VALUE_0
 PUBLIC  SCREEN_VALUE_TABLE_10,SCREEN_VALUE_TABLE_11
 PUBLIC  SCREEN_VALUE_TABLE_16
 PUBLIC  SCREEN_VALUE_TABLE_30,SCREEN_VALUE_TABLE_31
 PUBLIC  SCREEN_CHANGE_10,SCREEN_CHANGE_11
 PUBLIC  SCREEN_CHANGE_5,SCREEN_CHANGE_16
 PUBLIC  SCREEN_FUNCTION_30,SCREEN_FUNCTION_31
 PUBLIC  SCREEN_VALUE_TABLE_SIZE
 PUBLIC  DSP_HAN_MSG_HELP_TABLE,DSP_ENGLISH_MSG_HELP_TABLE
 PUBLIC  S_0,S_1,S_2,S_3,S_4
 PUBLIC  C_0,C_1,C_2
 PUBLIC  DSP_ASCII_OUT_1,DSP_ASCII_OUT_2
 PUBLIC  SCREEN_VALUE_TABLE
 PUBLIC  SCREEN_VALUE_LOAD,SCREEN_VALUE_LOAD_0
 PUBLIC  DSP_SET_D_UNDER,DSP_SET_D_OVER
 PUBLIC  DSP_TARE,DSP_DYNAMIC,DSP_PART_NAME,DSP_SPEED
 PUBLIC  PART_NAME_IN_INT,TABLE_TO_DPTR_LOAD
 PUBLIC  SCREEN_MARK_POSITION,SCREEN_FUNCTION_TABLE
 PUBLIC  VALUE_RANGE_9,VALUE_RANGE_22,VALUE_RANGE_23
 PUBLIC  DSP_XBAR,DSP_LEVEL,DSP_RATIO_ALL
 PUBLIC  DSP_PASS_MARK,DSP_UNDER_MARK,DSP_OVER_MARK
 PUBLIC  DSP_WEIGHT_MINUS_AC,DSP_METAL_MARK,DSP_CONTINUE_MARK
 PUBLIC  DSP_SD,DSP_AVG,DSP_RATIO_PASS_WEIGHT
 PUBLIC  DSP_TOTAL_PASS_WEIGHT,DSP_COUNT_NG_RATIO
 PUBLIC  DSP_COUNT_NG,DSP_DOUBLE_MARK
 PUBLIC  DSP_OVER_LOAD_MARK,GRADE_BAR
 PUBLIC  DSP_ZERO,DSP_S107_DP
 PUBLIC  REMOTE_IN_PUT_CHECK
 PUBLIC  PART_INITIAL,CONVERT_WITH_PARITY
 PUBLIC  PASS_CONTINUE_XXX,UNDER_CONTINUE_XXX,OVER_CONTINUE_XXX
 PUBLIC  DSP_COUNT_METAL  ; VER METAL
;
;
 EXTRN   BIT(REVERSE_FLAG,LINE_FLAG,DF_SIGN_FLAG)
 EXTRN   BIT(ENGLISH_FLAG,OPERATE_FLAG,METAL_DETECT_FLAG)
 EXTRN   BIT(PRT_ON,COMM_TX_ON,COMM_RX_ON,ZERO_ON)
 EXTRN   BIT(STEADY_ON,GROSS_ON,NET_ON,HOLD_ON)
 EXTRN   BIT(EDIT_FLAG,DEFLECTION_FLAG,CLEAR_FLAG)
 EXTRN   BIT(REMOTE_OPERATE_FLAG,CONTINUE_REJECT_FLAG,PASSWORD_FLAG,PASSWORD_FLAG_2)
;
 EXTRN   XDATA(L_W_BUF,R_W_BUF,H_W_BUF,M_C_BUF)  ; VER METAL
 EXTRN   XDATA(L_C_BUF,P_C_BUF,H_C_BUF,M_R_BUF)  ; VER METAL
 EXTRN   XDATA(DH_W_BUF,DL_W_BUF,DYNAMIC_BUF,SPEED_BUF)
 EXTRN   XDATA(TARE_BUF,TP_W_BUF,CHECK_WEIGHT_BACKUP)
 EXTRN   XDATA(PART_NAME_BUF)
 EXTRN   XDATA(L_R_BUF,P_R_BUF,H_R_BUF)
 EXTRN   XDATA(AVG_BUF,SD_BUF,TIME_BUF,HAPSAN_BUF)
 EXTRN   XDATA(HAN_IMAGE,POSITION_BACK_UP_BUF)
 EXTRN   XDATA(DECIMAL_POINT_VALUE,WEIGT_BACKUP_VALUE,MOTION_BAND_VALUE)
 EXTRN   XDATA(ZERO_TRK_VALUE,AUTO_ZERO_VALUE,DIGITAL_FILITER_VALUE)
 EXTRN   XDATA(DECISION_TIME_VALUE,DELAY_SIGNAL_VALUE,ON_SIGNAL_VALUE)
 EXTRN   XDATA(UNIT_VALUE,DELAY_SIGNAL_VALUE_2,ON_SIGNAL_VALUE_2)
 EXTRN   XDATA(OPERATION_VALUE,DECISION_VALUE,REMOTE_VALUE,HAN_ENG_VALUE)
 EXTRN   XDATA(DECISION_TIME_VALUE_2,DECISION_VALUE_2)
 EXTRN   XDATA(BAUD_RATE_VALUE0,BAUD_RATE_VALUE1,PARITY_VALUE0,PARITY_VALUE1)
 EXTRN   XDATA(GRADE_INC_BUF_2,ZERO_TRK_REF)
 EXTRN   XDATA(SET_V_BACK_BUF)
 EXTRN   XDATA(CONTINUE_XXX_VALUE,CONTINUE_XXX_COUNT,CONTINUE_XXX_STATE)
 EXTRN   XDATA(HOLD_TIME_VALUE,ID_NUMBER_VALUE) ; VER 2.20
 EXTRN   DATA(LCD_INST_ADDR)
;
 EXTRN   DATA(DATE_SET_BUF,TIME_SET_BUF,NUMKTIM)
 EXTRN   DATA(HAN_3,HAN_T_1,HAN_T_2,HAN_T_3,HAN_1,HAN_2)
 EXTRN   DATA(SCREEN_MODE_BUF,MS_FLAG)
 EXTRN   DATA(CURSOR_START_1,CURSOR_START_2,CURSOR_START_3)
 EXTRN   DATA(R00,R01,R02,R03,R04,R05,R06,R07)
 EXTRN   DATA(R11,R12,R13,R15,R16,R17)
 EXTRN   DATA(DP_VALUE,PART_BUF,TMP_BUF2)
 EXTRN   DATA(LV_BUF_0,LV_BUF_1,LV_BUF_2,LV_BUF_3,LV_BUF_4)
 EXTRN   DATA(LV_BUF_5,LV_BUF_6,LV_BUF_7,LV_BUF_8)
 EXTRN   DATA(LV_BUF_9,LV_BUF_10,LV_OFFSET_H)
 EXTRN   DATA(AC_FLAG,DSP_TEMP_BUF,KEY_BUF)
 EXTRN   DATA(DF_WEIGHT,HOLD_TIMER,WEITBUF)
 EXTRN   DATA(MREAD,MWRITE,CSRW)
 EXTRN   DATA(CSRDIR_D,CSRDIR_R,CSRDIR_L,CSRDIR_U)
 EXTRN   DATA(POSITION_BUF,PART_NAME_POINTER,PART_NAME_COUNTER)
 EXTRN   DATA(CAPACITY,XR_AVG_BUF,XR_WEIGHT_BUF)
 EXTRN   DATA(DSP_ZERO_REF_BUF,PART_SIZE)       ; VER METAL

;
 EXTRN   CODE(LCD_CLEAR_1,LCD_CLEAR_2,LCD_CLEAR_3)
 EXTRN   CODE(FT_UNIT_5,FT_UNIT_2,FT_S216_0)
 EXTRN   CODE(FT_S216_F46,FT_S7111_0,FT_S7111_F46,FT_S216_F32)
 EXTRN   CODE(FT_S7111_F32)
 EXTRN   CODE(GRA_DP,GRA_DP_DUMMY,WORKBUF_CLR)
 EXTRN   CODE(DSP_HANGUL,DSP_HANGUL_LP,DECIMAL_POINT_1)
 EXTRN   CODE(EMPTY_CK_LP,DSP_CONV_5,NANUGI)
 EXTRN   CODE(DSP_CONV_7,GRA_DP_FAST_16)
 EXTRN   CODE(EX_LOAD_DPTR,MOTOR_OFF,MOTOR_OFF_X)
 EXTRN   CODE(X2BYTES,X3BYTES,X4BYTES,R1ADR0R0,R1SBR0R1_LP)
 EXTRN   CODE(NIB3LSFT,NIB4LSFT,COMPR1R0,COMPARE1,BLOCKX)
 EXTRN   CODE(EX_SAVE_LP,EX_LOAD_LP,BUF_CLR,BEEP)
 EXTRN   CODE(HEX_SUB_STR_LP,EDIT_FLAG_ON)
 EXTRN   CODE(PART_VALUE_ALL_LOAD,PART_NAME_LOAD)
 EXTRN   CODE(TIME_LOAD,DATE_LOAD,CALIBRATION_MODE)
 EXTRN   CODE(XBAR_BASIC_DISPLAY,XBAR_GRAPHIC_X)
 EXTRN   CODE(LEVEL_BASIC_DISPLAY,LEVEL_GRAPHIC)
 EXTRN   CODE(AC_TEST,RATIO_CALC,EXMOV,EXMOV_LP)
 EXTRN   CODE(FT_S216_M,FT_S548_M,FT_S672_M,FT_S548_P,DSP_LP_0,FT_S672_P)
 EXTRN   CODE(KEY_BOARD_TEST_X,HAPSAN_CALC,AD_CONVERTOR_TEST_X)
 EXTRN   CODE(GRADE_DISPLAY,XR_INIT,KEY_IN_PASS,NUMBER_KEY)
 EXTRN   CODE(OPERATE,MOTOR_ON,CONTINUE_XXX_PROCESS)
 EXTRN   CODE(DSP_ZTRK_ZERO)     ; VER 2.20
 EXTRN   CODE(BRANCH_JMP,STRCLR) ; VER 3.21
;
;
;--------------------------------------
;80320 SFR DEFINE
SCON1                   EQU     0C0H
SBUF1                   EQU     0C1H
T2CON                   EQU     0C8H
T2MOD                   EQU     0C9H
RCAP2L                  EQU     0CAH
RCAP2H                  EQU     0CBH
TL2                     EQU     0CCH
TH2                     EQU     0CDH
CKCON                   EQU     08EH
;       BIT DEFINE
TR2                     EQU     0CAH
TI1                     EQU     0C1H
RI1                     EQU     0C0H
ES1                     EQU     0AEH
;
;--------------------------------------
        CSEG    AT 4500H
;***********************************************
;*   Subroutine Name: CONVERT_WITH_PARITY      *
;*                                             *
;*   Input  : DPTR = Address of PARITY_VALUE   *
;*            R0   = DATA to convert           *
;*                                             *
;*   Output : ACC                              *
;*                                             *
;*   Destroys...  DPTR                         *
;*                                             *
;***********************************************
CONVERT_WITH_PARITY:
        MOVX    A,@DPTR
        JZ      CONVERT_WITH_NONE    ; NONE
        DEC     A
        JZ      CONVERT_WITH_ODD     ; ODD
        MOV     A,R0
        MOV     C,P
        MOV     ACC.7,C
        RET
;
CONVERT_WITH_ODD:
        MOV     A,R0
        MOV     C,P
        CPL     C
        MOV     ACC.7,C
        RET
;
CONVERT_WITH_NONE:
        MOV     A,R0
        RET
;
PASS_CONTINUE_XXX:
        MOV     DPTR,#CONTINUE_XXX_VALUE
        MOVX    A,@DPTR
        JNZ     $+3
        RET
;
        MOV     DPTR,#CONTINUE_XXX_COUNT
        MOVX    A,@DPTR
        JNZ     CONTINUE_XXX_COUNT_DEC
        RET
;
UNDER_CONTINUE_XXX:
        MOV     DPTR,#CONTINUE_XXX_VALUE
        MOVX    A,@DPTR
        JNZ     $+3
        RET
;
        MOV     DPTR,#CONTINUE_XXX_STATE
        MOVX    A,@DPTR
        JZ      UNDER_CONTINUE_XXX_1ST
;
        DEC     A
        JZ      CONTINUE_XXX_COUNT_DEC
;
CONTINUE_XXX_COMMON:
        MOV     DPTR,#CONTINUE_XXX_COUNT
        MOVX    A,@DPTR
        INC     A
        MOVX    @DPTR,A
        MOV     R0,A           ; R0 = COUNT
        MOV     DPTR,#CONTINUE_XXX_VALUE
        MOVX    A,@DPTR
        ANL     A,#0F0H
        SWAP    A
        MOV     B,#10
        MUL     AB             ; (HIGN_NIBLE * 10) + LOW_NIBLE
        MOV     B,A            ; ACC IS HEX VALUE OF DELAY_SIGNAL_VALUE
        MOVX    A,@DPTR
        ANL     A,#0FH
        ADD     A,B            ; A = VALUE(HEX)
        CLR     C
        SUBB    A,R0
        JZ      $+3
        RET
;
        JMP     CONTINUE_XXX_PROCESS
;
;
UNDER_CONTINUE_XXX_1ST:
        MOV     A,#02    ; UNDER STATE IS 02
        MOVX    @DPTR,A
        JMP     CONTINUE_XXX_COMMON
;
CONTINUE_XXX_COUNT_DEC:
        MOV     DPTR,#CONTINUE_XXX_COUNT
        MOVX    A,@DPTR
        DEC     A
        MOVX    @DPTR,A
        JZ      $+3
        RET
;
        MOV     DPTR,#CONTINUE_XXX_STATE
        CLR     A
        MOVX    @DPTR,A
        RET
;
OVER_CONTINUE_XXX:
        MOV     DPTR,#CONTINUE_XXX_VALUE
        MOVX    A,@DPTR
        JNZ     $+3
        RET
;
        MOV     DPTR,#CONTINUE_XXX_STATE
        MOVX    A,@DPTR
        JZ      OVER_CONTINUE_XXX_1ST
;
        DEC     A
        JNZ     CONTINUE_XXX_COUNT_DEC
        JMP     CONTINUE_XXX_COMMON

OVER_CONTINUE_XXX_1ST:
        MOV     A,#01    ; OVER STATE IS 01
        MOVX    @DPTR,A
        JMP     CONTINUE_XXX_COMMON
;
PART_INITIAL:
        MOV     DPTR,#SET_V_BACK_BUF
        MOV     R6,#50
        CLR     A
PART_INITIAL_LP_2:                         ; LOW PART_MAX_NUMBER
        MOV     R7,#PART_SIZE
PART_INITIAL_LP_1:
        MOVX    @DPTR,A
        INC     DPTR
        DJNZ    R7,PART_INITIAL_LP_1
        DJNZ    R6,PART_INITIAL_LP_2
        RET
;
SCREEN_VALUE_LOAD:
        CALL    SCREEN_VALUE_LOAD_0
        INC     DPTR
        MOV     A,POSITION_BUF
        MOV     B,#SCREEN_VALUE_TABLE_SIZE
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
        RET
;
SCREEN_VALUE_LOAD_0:
        MOV     DPTR,#SCREEN_VALUE_TABLE
        MOV     A,SCREEN_MODE_BUF
        DEC     A
TABLE_TO_DPTR_LOAD:
        MOV     B,#02
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
;
        CLR     A
        MOVC    A,@A+DPTR
        MOV     B,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,B
        RET
;
DISPLAY_SCREEN_TABLE:
        DW      SCREEN_1    ; 1 BASIC
        DW      SCREEN_2    ; 2 LEVEL
        DW      SCREEN_3    ; 3 X-BAR
        DW      SCREEN_4    ; 4 HISTOGRAM
        DW      SCREEN_5    ; 5 SET NAME
        DW      SCREEN_6    ; 6 OFFSET BASIC
        DW      SCREEN_7    ; 7 OFFSET LEVEL
        DW      SCREEN_8    ; 8 OFFSET X-BAR
        DW      SCREEN_9    ; 9 SET OPTION
        DW      SCREEN_10   ; 10 MENU1
        DW      SCREEN_11   ; 11 MENU2
        DW      SCREEN_12   ; 12 SET NAME PASSWORD
        DW      SCREEN_13   ; 13 UNDER NG. VER 3.20
        DW      SCREEN_14   ; 14 OVER NG.  VER 3.20
        DW      SCREEN_15   ; 15 PASS WORD
        DW      SCREEN_16   ; 16 SYSTEM TEST
        DW      SCREEN_17   ; 17 A/C RUN TEST
        DW      SCREEN_18   ; 18 A/D CONVERTER TEST
        DW      SCREEN_19   ; 19 KEY TEST
        DW      SCREEN_20   ; 20 ZERO TRK TEST  ; VER 2.20
        DW      SCREEN_1    ; 21
        DW      SCREEN_22   ; 22 SET UP1 (USER  SETUP)
        DW      SCREEN_23   ; 23 SET UP2 (MAKER SETUP)
        DW      SCREEN_24   ; 24 DATE/TIME
        DW      SCREEN_25   ; 25 CALIBRATION
        DW      SCREEN_26   ; 26 Calibration PASSWORD
        DW      SCREEN_1    ; 27
        DW      SCREEN_1    ; 28
        DW      SCREEN_1    ; 29
        DW      SCREEN_30   ; 30 HANGUL INPUT
        DW      SCREEN_31   ; 31 ENGLISH INPUT
        DW      SCREEN_1    ; DUMMY
;
MAX_SCREEN      EQU     ($-DISPLAY_SCREEN_TABLE)/2
;
SCREEN_VALUE_TABLE:
        DW      SCREEN_VALUE_TABLE_1    ; 1
        DW      SCREEN_VALUE_TABLE_2    ; 2
        DW      SCREEN_VALUE_TABLE_3    ; 3
        DW      SCREEN_VALUE_TABLE_4    ; 4
        DW      SCREEN_VALUE_TABLE_5    ; 5
        DW      SCREEN_VALUE_TABLE_6    ; 6
        DW      SCREEN_VALUE_TABLE_7    ; 7
        DW      SCREEN_VALUE_TABLE_8    ; 8
        DW      SCREEN_VALUE_TABLE_9    ; 9
        DW      SCREEN_VALUE_TABLE_10   ; 10
        DW      SCREEN_VALUE_TABLE_11   ; 11
        DW      SCREEN_VALUE_TABLE_1    ; 12
        DW      SCREEN_VALUE_TABLE_16   ; 13 VER 3.20
        DW      SCREEN_VALUE_TABLE_16   ; 14
        DW      SCREEN_VALUE_TABLE_16   ; 15
        DW      SCREEN_VALUE_TABLE_16   ; 16
        DW      SCREEN_VALUE_TABLE_1    ; 17
        DW      SCREEN_VALUE_TABLE_1    ; 18
        DW      SCREEN_VALUE_TABLE_1    ; 19
        DW      SCREEN_VALUE_TABLE_20   ; 20 VER 2.20
        DW      SCREEN_VALUE_TABLE_1    ; 21
        DW      SCREEN_VALUE_TABLE_22   ; 22
        DW      SCREEN_VALUE_TABLE_23   ; 23
        DW      SCREEN_VALUE_TABLE_24   ; 24
        DW      SCREEN_VALUE_TABLE_1    ; 25
        DW      SCREEN_VALUE_TABLE_1    ; 26
        DW      SCREEN_VALUE_TABLE_1    ; 27
        DW      SCREEN_VALUE_TABLE_1    ; 28
        DW      SCREEN_VALUE_TABLE_1    ; 29
        DW      SCREEN_VALUE_TABLE_30   ; 30
        DW      SCREEN_VALUE_TABLE_31   ; 31
;
SCREEN_MARK_POSITION:
        DW      SCREEN_MARK_POSITION_1  ; 1
        DW      SCREEN_MARK_POSITION_2  ; 2
        DW      SCREEN_MARK_POSITION_3  ; 3
        DW      SCREEN_MARK_POSITION_4  ; 4
        DW      SCREEN_MARK_POSITION_5  ; 5
        DW      SCREEN_MARK_POSITION_6  ; 6
        DW      SCREEN_MARK_POSITION_7  ; 7
        DW      SCREEN_MARK_POSITION_8  ; 8
        DW      SCREEN_MARK_POSITION_9  ; 9
        DW      SCREEN_MARK_POSITION_10 ; 10
        DW      SCREEN_MARK_POSITION_11 ; 11
        DW      SCREEN_MARK_POSITION_1  ; 12
        DW      SCREEN_MARK_POSITION_16 ; 13  VER 3.20
        DW      SCREEN_MARK_POSITION_16 ; 14
        DW      SCREEN_MARK_POSITION_16 ; 15
        DW      SCREEN_MARK_POSITION_16 ; 16
        DW      SCREEN_MARK_POSITION_1  ; 17
        DW      SCREEN_MARK_POSITION_1  ; 18
        DW      SCREEN_MARK_POSITION_1  ; 19
        DW      SCREEN_MARK_POSITION_20 ; 20    VER 2.20
        DW      SCREEN_MARK_POSITION_1  ; 21
        DW      SCREEN_MARK_POSITION_22 ; 22
        DW      SCREEN_MARK_POSITION_23 ; 23
        DW      SCREEN_MARK_POSITION_24 ; 24
        DW      SCREEN_MARK_POSITION_1  ; 25
        DW      SCREEN_MARK_POSITION_1  ; 26
        DW      SCREEN_MARK_POSITION_1  ; 27
        DW      SCREEN_MARK_POSITION_1  ; 28
        DW      SCREEN_MARK_POSITION_1  ; 29
        DW      SCREEN_MARK_POSITION_30 ; 30
        DW      SCREEN_MARK_POSITION_31 ; 31
;
SCREEN_FUNCTION_TABLE:
        DW      SCREEN_FUNCTION_1       ; 1
        DW      SCREEN_FUNCTION_2       ; 2
        DW      SCREEN_FUNCTION_3       ; 3
        DW      SCREEN_FUNCTION_4       ; 4
        DW      SCREEN_FUNCTION_5       ; 5
        DW      SCREEN_FUNCTION_6       ; 6
        DW      SCREEN_FUNCTION_7       ; 7
        DW      SCREEN_FUNCTION_8       ; 8
        DW      SCREEN_FUNCTION_9       ; 9
        DW      SCREEN_FUNCTION_10      ; 10
        DW      SCREEN_FUNCTION_11      ; 11
        DW      SCREEN_FUNCTION_1       ; 12
        DW      SCREEN_FUNCTION_13      ; 13  VER 3.20
        DW      SCREEN_FUNCTION_14      ; 14
        DW      SCREEN_FUNCTION_16      ; 15
        DW      SCREEN_FUNCTION_16      ; 16
        DW      SCREEN_FUNCTION_1       ; 17
        DW      SCREEN_FUNCTION_1       ; 18
        DW      SCREEN_FUNCTION_1       ; 19
        DW      SCREEN_FUNCTION_20      ; 20    VER 2.20
        DW      SCREEN_FUNCTION_1       ; 21
        DW      SCREEN_FUNCTION_22      ; 22
        DW      SCREEN_FUNCTION_23      ; 23
        DW      SCREEN_FUNCTION_24      ; 24
        DW      SCREEN_FUNCTION_1       ; 25
        DW      SCREEN_FUNCTION_1       ; 26
        DW      SCREEN_FUNCTION_1       ; 27
        DW      SCREEN_FUNCTION_1       ; 28
        DW      SCREEN_FUNCTION_1       ; 29
        DW      SCREEN_FUNCTION_30      ; 30
        DW      SCREEN_FUNCTION_31      ; 31
;====================================================
;
;
OUT_LINE        EQU     01      ; 1 = OUT LINE DWG.
A_CODE_2        EQU     02      ; 2 = SIZE 2  ASCII CODE CHR. DISPLAY
A_CODE_1        EQU     03      ; 3 = SIZE 1  ASCII CODE CHR. DISPLAY
M_CODE_2        EQU     04      ; 4 = SIZE 2   MSG. CODE CHR. DISPLAY
M_CODE_1        EQU     05      ; 5 = SIZE 1   MSG. CODE CHR. DISPLAY
R_BLOCK         EQU     06      ; 6 = REVESE BLOCK SET.    SCREEN 2
S_CALL          EQU     07      ; 7 = SERVICE ROUTINE CALL
;
BOX_COMMAND     EQU     05
;---------------------------------------------------
;       ENTER FUNCTION
E_0     EQU     00        ; PART_VALUE_SAVE_ET
E_1     EQU     01        ; SCREEN_CHANGE_ET
E_2     EQU     02        ; NORMAL_SAVE_ET
E_3     EQU     03        ; COUNT_CLEAR_ET
E_4     EQU     04        ; PART_NUMBER_ET
E_5     EQU     05        ; SET WEIGHT
E_6     EQU     06        ; SET WEIGHT
E_7     EQU     07        ; TARE WEIGHT
E_8     EQU     08        ; DYNAMIC
E_9     EQU     09        ; SET_UP ENTER
E_10    EQU     10        ; DATE ENTER
E_11    EQU     11        ; TIME ENTER
E_12    EQU     12        ; XR COUNT ENTER
E_13    EQU     13        ; SPEED
E_14    EQU     14        ; MAX_ET
E_15    EQU     15        ; MIN_ET
;
;---------------------------------------------------
;       COURSOR MOVE
C_0     EQU     00      ; REPLACE BUFFER
C_1     EQU     01      ; CURSOR MOVE ONLY
C_2     EQU     02      ; SETUP VALUE
;---------------------------------------------------
;       MODE STATUS FLAG CODE   (MS_FLAG)
S_0      EQU     00000000B ; NON STATUS
S_1      EQU     00000001B ; NUMERIC DISPLAY
S_2      EQU     00000010B ; CHOICE
S_3      EQU     00000011B ; NUMERIC & CUROSR
S_4      EQU     00000100B ; ENTER ONLY
S_5      EQU     00001000B ; CLEAR ONLY
S_6      EQU     00000110B
S_7      EQU     00000111B
S_8      EQU     00001000B
S_9      EQU     00001001B
;---------------------------------------------------
;       HELP MSG. CODE
M_0      EQU     00      ; NON MSG.
M_1      EQU     01
M_2      EQU     02
M_3      EQU     03
M_4      EQU     04
M_5      EQU     05
M_6      EQU     06
M_7      EQU     07
M_8      EQU     08
M_9      EQU     09
M_10     EQU     10
M_11     EQU     11
M_12     EQU     12
M_13     EQU     13
M_14     EQU     14
M_15     EQU     15
M_16     EQU     16
M_17     EQU     17
M_18     EQU     18
M_19     EQU     19
M_20     EQU     20
M_21     EQU     21
M_22     EQU     22
;---------------------------------------------------
SCREEN_VALUE_TABLE_SIZE EQU     011
;
;---------------------------------------------------
SCREEN_1:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*25)+20
;        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+3
        DB      29      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+6
        DB      09      ; MSG CODE low
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+19
        DB      07      ; MSG CODE pass
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+32
        DB      08      ; MSG CODE high
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      04      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;                    ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
;                        ; under box
       %H_LINE(32,139,80)         ; X,Y,L
       %H_LINE(32,156,80)         ; X,Y,L
       %V_LINE(32,140,16)        ; X,Y,L
       %V_LINE(111,140,16)        ; X,Y,L
;                       ; pass box
       %H_LINE(128,139,96)         ; X,Y,L
       %H_LINE(128,156,96)         ; X,Y,L
       %V_LINE(128,140,16)        ; X,Y,L
       %V_LINE(223,140,16)        ; X,Y,L
;                       ; over box
       %H_LINE(240,139,80)         ; X,Y,L
       %H_LINE(240,156,80)         ; X,Y,L
       %V_LINE(240,140,16)        ; X,Y,L
       %V_LINE(319,140,16)        ; X,Y,L
;
        DB      BOX_COMMAND
;
;                       ; WEIGHT/DEF BOX
       %H_LINE(32,24,48)        ; X,Y,L
       %H_LINE(32,41,48)        ; X,Y,L
       %V_LINE(32,25,16)        ; X,Y,L
       %V_LINE(79,25,16)        ; X,Y,L
;
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_OVER
;        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_1:
        DB      0       ;6     ; CHOICE MAX NUMBER -1   VER 1.10_6
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02H
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_2
;1
        DB      E_6,C_0
        DB      L_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+3
        DB      11,16
        DB      S_1,M_2
;2
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+17                ; DISPLAY POSITION
        DB      11,16
        DB      S_1,M_2
;3
        DB      E_6,C_0
        DB      H_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+29
        DB      11,16
        DB      S_1,M_2
;4
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+6
        DB      8,16
        DB      S_0,M_12
;5
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+16
        DB      12,16
        DB      S_0,M_12
;6
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+32
        DB      8,16
        DB      S_0,M_12
;
SCREEN_MARK_POSITION_1:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,0,0 ; 0     ;  VER 1.10_6
;        DB      3,2,0,4 ; 1
;        DB      1,3,0,5 ; 2
;        DB      2,1,0,6 ; 3
;        DB      6,5,1,0 ; 4
;        DB      4,6,2,0 ; 5
;        DB      5,4,3,0 ; 6
;
;        DB      0,0,5,2 ; 0
;        DB      3,2,0,4 ; 1
;        DB      1,3,0,5 ; 2
;        DB      2,1,0,6 ; 3
;        DB      6,5,1,0 ; 4
;        DB      4,6,2,0 ; 5
;        DB      5,4,3,0 ; 6
;
SCREEN_FUNCTION_1:
        DB      3,4,1,15,6
;---------------------------------------------------
SCREEN_2:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+4
        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+3
        DB      29      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+6
        DB      09      ; MSG CODE low
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+19
        DB      07      ; MSG CODE pass
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+32
        DB      08      ; MSG CODE high
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      04      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;                        ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
;                        ; under box
       %H_LINE(32,109,80)         ; X,Y,L
       %H_LINE(32,126,80)         ; X,Y,L
       %V_LINE(32,110,16)        ; X,Y,L
       %V_LINE(111,110,16)        ; X,Y,L
;
;                       ; pass box
       %H_LINE(128,109,96)         ; X,Y,L
       %H_LINE(128,126,96)         ; X,Y,L
       %V_LINE(128,110,16)        ; X,Y,L
       %V_LINE(223,110,16)        ; X,Y,L
;
;                       ; over box
       %H_LINE(240,109,80)         ; X,Y,L
       %H_LINE(240,126,80)         ; X,Y,L
       %V_LINE(240,110,16)        ; X,Y,L
       %V_LINE(319,110,16)        ; X,Y,L
;
;
        DB      BOX_COMMAND
;
;                       ; WEIGHT/DEF BOX
       %H_LINE(32,49,48)        ; X,Y,L
       %H_LINE(32,66,48)        ; X,Y,L
       %V_LINE(32,50,16)        ; X,Y,L
       %V_LINE(79,50,16)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_OVER
        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DW      LEVEL_BASIC_DISPLAY
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_2:  ; VER 1.10_6
        DB      0       ;7     ; CHOICE MAX NUMBER -1
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02H
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_2
;1
        DB      E_7,C_0
        DB      TARE_BUF,05
        DB      0       ; 2 BYTE IMAGE
        DW      (HSIZE_1*25)+11
        DB      11,16
        DB      S_1,M_2
;2
        DB      E_6,C_0
        DB      L_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+6
        DB      7,16
        DB      S_1,M_2
;3
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+19
        DB      7,16
        DB      S_1,M_2
;4
        DB      E_6,C_0
        DB      H_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+32
        DB      7,16
        DB      S_1,M_2
;5
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      03
        DW      (HSIZE_1*183)+8
        DB      5,16
        DB      S_0,M_12
;6
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      03
        DW      (HSIZE_1*183)+19
        DB      7,16
        DB      S_0,M_12
;7
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      03
        DW      (HSIZE_1*183)+34
        DB      5,16
        DB      S_0,M_12
;
SCREEN_MARK_POSITION_2:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,0,0 ; 0     ;  VER 1.10_6
;        DB      0,0,6,1 ; 0
;        DB      1,1,0,3 ; 1
;        DB      4,3,1,5 ; 2
;        DB      2,4,1,6 ; 3
;        DB      3,2,1,7 ; 4
;        DB      7,6,2,0 ; 5
;        DB      5,7,3,0 ; 6
;        DB      6,5,4,0 ; 7
;
SCREEN_FUNCTION_2:
        DB      3,4,1,15,6
;---------------------------------------------------
SCREEN_3:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+4
        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+3
        DB      29      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      04      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H
        DW      (HSIZE_1*202)+3
        DB      'Xn',0
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH
;

        DB      OUT_LINE
;                    ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
        DB      BOX_COMMAND
;
;                       ; WEIGHT/DEF BOX
       %H_LINE(32,49,48)        ; X,Y,L
       %H_LINE(32,66,48)        ; X,Y,L
       %V_LINE(32,50,16)        ; X,Y,L
       %V_LINE(79,50,16)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_OVER
        DW      DSP_RATIO_ALL
        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DW      XR_INIT
        DW      DSP_XR
        DW      XBAR_BASIC_DISPLAY
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_3:
        DB      8     ; CHOICE MAX NUMBER -1  VER 1.10_6
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_0
;1
        DB      E_7,C_0
        DB      TARE_BUF,05
        DB      0       ; 2 BYTE IMAGE
        DW      (HSIZE_1*25)+11
        DB      12,16
        DB      S_1,M_0
;2
        DB      E_6,C_0
        DB      H_W_BUF,05
        DB      01
        DW      (HSIZE_1*122)+4
        DB      7,16
        DB      S_1,M_0
;3
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      01
        DW      (HSIZE_1*152)+4
        DB      7,16
        DB      S_1,M_0
;4
        DB      E_6,C_0
        DB      L_W_BUF,05
        DB      01
        DW      (HSIZE_1*182)+4
        DB      7,16
        DB      S_1,M_0
;5
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      03
        DW      (HSIZE_1*115)+36
        DB      4,16
        DB      S_0,M_0
;6
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      03
        DW      (HSIZE_1*146)+34
        DB      6,16
        DB      S_0,M_0
;7
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      03
        DW      (HSIZE_1*178)+36
        DB      4,16
        DB      S_0,M_0
;8
        DB      E_12,C_0
        DB      XR_AVG_BUF,21H
        DB      03
        DW      (HSIZE_1*202)+8
        DB      4,16
        DB      S_1,M_0

SCREEN_MARK_POSITION_3:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,8,8 ; 0     ;  VER 1.10_6
        DB      0,0,8,8 ; 1     ;  VER 1.10_6
        DB      0,0,8,8 ; 2     ;  VER 1.10_6
        DB      0,0,8,8 ; 3     ;  VER 1.10_6
        DB      0,0,8,8 ; 4     ;  VER 1.10_6
        DB      0,0,8,8 ; 5     ;  VER 1.10_6
        DB      0,0,8,8 ; 6     ;  VER 1.10_6
        DB      0,0,8,8 ; 7     ;  VER 1.10_6
        DB      8,8,0,0 ; 8     ;  VER 1.10_6
;        DB      0,0,8,1 ; 0
;        DB      1,5,0,2 ; 1
;        DB      2,5,1,3 ; 2
;        DB      3,6,2,4 ; 3
;        DB      4,7,3,8 ; 4
;        DB      2,5,1,6 ; 5
;        DB      3,6,5,7 ; 6
;        DB      4,7,6,8 ; 7
;        DB      8,7,4,0 ; 8
;
SCREEN_FUNCTION_3:
        DB      3,4,1,15,6
;---------------------------------------------------
SCREEN_4:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB      0       ; MSG CODE part
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*28)+1
        DB      02      ; MSG CODE name
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*47)+1
        DB      18      ; MSG CODE name
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      30      ; MSG CODE DELETE
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+8
;        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      15      ; MSG CODE TOTAL
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE FIRST
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*55)+24  ; 65 VER METAL
        DB      19      ; MSG CODE count
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+24
        DB      20      ; MSG CODE weight
;
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*55)+37 ; 65 VER METAL
        DB      25H,0   ; PERCENT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+37
        DB      25H,0   ; PERCENT
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      A_CODE_1
;
        DB      00H
        DW      (HSIZE_1*66)+0
        DB      ' + ',0
;
;
        DB      00H
        DW      (HSIZE_1*131)+0
        DB      '>  0',0
;
;
        DB      00H
        DW      (HSIZE_1*196)+0
        DB      ' - ',0
;
        DB      00H
        DW      (HSIZE_1*71)+23 ; 84
        DB      '+>',0
;
        DB      00H
        DW      (HSIZE_1*84)+23 ; 97
        DB      'o>',0
;
        DB      00H
        DW      (HSIZE_1*97)+23 ; 110
        DB      '->',0
;
        DB      00H
        DW      (HSIZE_1*110)+23 ; VER METAL
        DB      'm>',0
;
        DB      00H
        DW      (HSIZE_1*123)+23 ; 123
        DB      'x>',0
;
        DB      00H
        DW      (HSIZE_1*158)+23
        DB      'P',0
;
        DB      00H
        DW      (HSIZE_1*171)+23
        DB      7FH,0
;
        DB      00H
        DW      (HSIZE_1*184)+23
        DB      'sd',0
;
        DB      00H
        DW      (HSIZE_1*199)+23
        DB      'G',7EH,0
;
        DB      0FFH

        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                       ; UPPER BOX
       %VV_LINE(0,0,25)        ; X,Y,L
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(0,0,320)        ; X,Y,L
       %HH_LINE(0,24,320)        ; X,Y,L
;
;                       ; HISTOGRAM VERTICAL LINE
       %VV_LINE(37,68,146)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      HAPSAN_CALC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_COUNT_METAL ; VER METAL
        DW      DSP_SET_PASS
        DW      DSP_RATIO_ALL
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      GRADE_SET_LINE
        DW      GRADE_DISPLAY
;
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_4:
        DB      5     ; CHOICE MAX NUMBER -1
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11  ; VER BUG
        DB      4,16
        DB      S_1,M_0
;1
        DB      E_0,C_0
        DB      R_W_BUF,05
        DB      00
        DW      (HSIZE_1*48)+11
        DB      12,16
        DB      S_1,M_0
;2
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      03
        DW      (HSIZE_1*71)+29 ; 84
        DB      4,16
        DB      S_0,M_12
;3
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      03
        DW      (HSIZE_1*84)+27 ; 97
        DB      6,16
        DB      S_0,M_12
;4
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      03
        DW      (HSIZE_1*97)+29 ; 110
        DB      4,16
        DB      S_0,M_12
;5
        DB      E_3,C_0
        DB      M_C_BUF,31H
        DB      03
        DW      (HSIZE_1*110)+29 ; VER METAL
        DB      4,16
        DB      S_0,M_12
;6
        DB      E_3,C_0
        DB      TP_W_BUF,06H
        DB      02
        DW      (HSIZE_1*158)+28
        DB      6,16
        DB      S_0,M_12
;7
        DB      E_3,C_0
        DB      AVG_BUF,06H
        DB      02
        DW      (HSIZE_1*171)+30
        DB      4,16
        DB      S_0,M_12
;8               NG COUNT  /
        DB      E_3,C_0
        DB      HAPSAN_BUF,51H
        DB      03
        DW      (HSIZE_1*123)+27
        DB      4,16
        DB      S_0,M_0
;9               NG RATIO  /
        DB      E_3,C_0
        DB      HAPSAN_BUF,05H
        DB      01
        DW      (HSIZE_1*123)+34
        DB      4,16
        DB      S_0,M_0
;10              PASS TOTAL /
        DB      E_3,C_0
        DB      HAPSAN_BUF,08H
        DB      01
        DW      (HSIZE_1*158)+24
        DB      4,16
        DB      S_0,M_0
;11              PASS TOTAL RATIO /
        DB      E_3,C_0
        DB      HAPSAN_BUF,05H
        DB      01
        DW      (HSIZE_1*158)+34
        DB      4,16
        DB      S_0,M_0
;12              PASS AVG
        DB      E_3,C_0
        DB      HAPSAN_BUF,05H
        DB      01
        DW      (HSIZE_1*171)+27
        DB      4,16
        DB      S_0,M_12
;12               SD
        DB      E_3,C_0
        DB      HAPSAN_BUF,06H
        DB      01
        DW      (HSIZE_1*184)+26
        DB      4,16
        DB      S_0,M_12
;

SCREEN_MARK_POSITION_4:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,0,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,4 ; 3
        DB      4,4,3,5 ; 4
        DB      5,5,4,5 ; 5
;
SCREEN_FUNCTION_4:
        DB      2,0,5,14,6
;---------------------------------------------------
SCREEN_12:      ; ver password
;
        DB      A_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*110)+10
        DB      ' PASSWORD ',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      S_CALL
        DW      PASSWORD_3
        DW      LCD_CLEAR_1
        DB      0FFH    ; SCREEN CALL FINISH
;
SCREEN_5:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB      0       ; MSG CODE part
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*40)+14
        DB      21      ; MSG CODE name
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*70)+3
        DB      23      ; MSG CODE name
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+3
        DB      18      ; MSG CODE ref
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+29
        DB      04      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+3
        DB      24      ; MSG CODE hi
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*130)+3
        DB      25      ; MSG CODE low
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*150)+3
        DB      26      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*150)+27
        DB      32      ; MSG CODE SPEED
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*170)+3
        DB      22      ; MSG CODE dynamic
;
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE PREV
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
;

        DB      OUT_LINE
;
;       SET BOX
       %H_LINE(18,68,294)    ; X,Y,L
       %H_LINE(18,88,294)    ; X,Y,L
       %H_LINE(18,108,294)   ; X,Y,L
       %H_LINE(18,128,294)   ; X,Y,L
       %H_LINE(18,148,294)   ; X,Y,L
       %H_LINE(18,168,294)   ; X,Y,L
       %H_LINE(18,188,295)   ; X,Y,L
       %V_LINE(18,68,120)    ; X,Y,L
       %V_LINE(312,68,120)   ; X,Y,L
       %V_LINE(94,68,100)    ; X,Y,L
       %V_LINE(150,168,20)   ; X,Y,L
       %V_LINE(206,88,80)    ; X,Y,L
       %V_LINE(262,148,20)   ; X,Y,L
;
;       TOP BOX
       %VV_LINE(0,0,25)      ; X,Y,L
       %VV_LINE(318,0,25)    ; X,Y,L
       %HH_LINE(0,0,320)     ; X,Y,L
       %HH_LINE(0,24,320)    ; X,Y,L
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_SET_UNDER
        DW      DSP_SET_D_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_OVER
        DW      DSP_SET_D_OVER
        DW      DSP_TARE
        DW      DSP_SPEED
        DW      PART_NAME_LOAD
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_DYNAMIC
        DW      PART_NAME_COUNT_INT
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_5:
        DB      9       ; CHOICE MAX NUMBER -1
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_2
;1
        DB      E_1,C_0
        DB      PART_NAME_BUF,08
        DB      05
        DW      (HSIZE_1*70)+16
        DB      16,16
        DB      S_0,M_1
;2
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      00
        DW      (HSIZE_1*90)+14
        DB      11,16
        DB      S_1,M_2
;3
        DB      E_6,C_0
        DB      H_W_BUF,05
        DB      00
        DW      (HSIZE_1*110)+14
        DB      11,16
        DB      S_1,M_2
;4
        DB      E_6,C_0
        DB      L_W_BUF,05
        DB      00
        DW      (HSIZE_1*130)+14
        DB      11,16
        DB      S_1,M_2
;5
        DB      E_5,C_0
        DB      DH_W_BUF,05
        DB      00
        DW      (HSIZE_1*110)+27
        DB      11,16
        DB      S_1,M_2
;6
        DB      E_5,C_0
        DB      DL_W_BUF,05
        DB      00
        DW      (HSIZE_1*130)+27
        DB      11,16
        DB      S_1,M_2
;7
        DB      E_7,C_0
        DB      TARE_BUF,05
        DB      00
        DW      (HSIZE_1*150)+14
        DB      11,16
        DB      S_1,M_2
;8
        DB      E_13,C_0
        DB      SPEED_BUF,01
        DB      02
        DW      (HSIZE_1*150)+35
        DB      2,16
        DB      S_1,M_22
;9
        DB      E_8,C_0
        DB      DYNAMIC_BUF,06
        DB      02
        DW      (HSIZE_1*170)+21
        DB      12,16
        DB      S_1,M_2
;
SCREEN_MARK_POSITION_5:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,9,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,5,1,3 ; 2
        DB      3,5,2,4 ; 3
        DB      4,6,3,7 ; 4
        DB      3,5,2,6 ; 5
        DB      4,6,5,8 ; 6
        DB      7,8,4,9 ; 7
        DB      7,8,6,9 ; 8
        DB      9,9,7,0 ; 9
;
SCREEN_FUNCTION_5:
        DB      3,0,0,14,6
SCREEN_CHANGE_5:
        DB      0,31,0,0,0,0        ; IF ENGLISH MODE 30 --> 31
;---------------------------------------------------
SCREEN_6:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*25)+20
;        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+3
        DB      04      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+6
        DB      09      ; MSG CODE low
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+19
        DB      07      ; MSG CODE pass
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+32
        DB      08      ; MSG CODE high
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      29      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
       %VV_LINE(21,0,219)        ; X,Y,L
;
;                        ; under box
       %H_LINE(32,139,80)         ; X,Y,L
       %H_LINE(32,156,80)         ; X,Y,L
       %V_LINE(32,140,16)        ; X,Y,L
       %V_LINE(111,140,16)        ; X,Y,L
;                       ; pass box
       %H_LINE(128,139,96)         ; X,Y,L
       %H_LINE(128,156,96)         ; X,Y,L
       %V_LINE(128,140,16)        ; X,Y,L
       %V_LINE(223,140,16)        ; X,Y,L
;                       ; over box
       %H_LINE(240,139,80)         ; X,Y,L
       %H_LINE(240,156,80)         ; X,Y,L
       %V_LINE(240,140,16)        ; X,Y,L
       %V_LINE(319,140,16)        ; X,Y,L
;
        DB      BOX_COMMAND
;
       %H_LINE(32,24,48)        ; X,Y,L
       %H_LINE(32,41,48)        ; X,Y,L
       %V_LINE(32,25,16)        ; X,Y,L
       %V_LINE(79,25,16)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_D_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_D_OVER
;        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DW      DEFLECTION_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_6:
        DB      0       ;7     ; CHOICE MAX NUMBER -1  VER 1.10_6
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02H
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_2
;;1
;        DB      E_7,C_0
;        DB      TARE_BUF,05
;        DB      0       ; 2 BYTE IMAGE
;        DW      (HSIZE_1*25)+26
;        DB      12,16
;        DB      S_1,M_2
;1
        DB      E_5,C_0
        DB      DL_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+3
        DB      11,16
        DB      S_1,M_2
;2
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+17      ; DISPLAY POSITION
        DB      12,16
        DB      S_1,M_2
;3
        DB      E_5,C_0
        DB      DH_W_BUF,05
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*160)+29
        DB      11,16
        DB      S_1,M_2
;4
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+6
        DB      8,16
        DB      S_0,M_12
;5
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+16
        DB      12,16
        DB      S_0,M_12
;6
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      02                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*180)+32
        DB      8,16
        DB      S_0,M_12
;
SCREEN_MARK_POSITION_6:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,0,0 ; 0     ;  VER 1.10_6
;        DB      0,0,5,2 ; 0
;        DB      3,2,0,4 ; 1
;        DB      1,3,0,5 ; 2
;        DB      2,1,0,6 ; 3
;        DB      6,5,1,0 ; 4
;        DB      4,6,2,0 ; 5
;        DB      5,4,3,0 ; 6
;
SCREEN_FUNCTION_6:
        DB      3,4,1,16,6
;---------------------------------------------------
SCREEN_7:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+4
        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+3
        DB      04      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+6
        DB      09      ; MSG CODE low
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+19
        DB      07      ; MSG CODE pass
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+32
        DB      08      ; MSG CODE high
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      29      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;                        ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
;                        ; under box
       %H_LINE(32,109,80)         ; X,Y,L
       %H_LINE(32,126,80)         ; X,Y,L
       %V_LINE(32,110,16)        ; X,Y,L
       %V_LINE(111,110,16)        ; X,Y,L
;
;                       ; pass box
       %H_LINE(128,109,96)         ; X,Y,L
       %H_LINE(128,126,96)         ; X,Y,L
       %V_LINE(128,110,16)        ; X,Y,L
       %V_LINE(223,110,16)        ; X,Y,L
;
;                       ; over box
       %H_LINE(240,109,80)         ; X,Y,L
       %H_LINE(240,126,80)         ; X,Y,L
       %V_LINE(240,110,16)        ; X,Y,L
       %V_LINE(319,110,16)        ; X,Y,L
;
        DB      BOX_COMMAND
;
;                       ; WEIGHT/DEF BOX
       %H_LINE(32,49,48)        ; X,Y,L
       %H_LINE(32,66,48)        ; X,Y,L
       %V_LINE(32,50,16)        ; X,Y,L
       %V_LINE(79,50,16)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_D_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_D_OVER
        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DW      LEVEL_BASIC_DISPLAY
        DW      DEFLECTION_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_7:
        DB      0       ;7     ; CHOICE MAX NUMBER -1  VER 1.10_6
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02H
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_2
;1
        DB      E_7,C_0
        DB      TARE_BUF,05
        DB      0       ; 2 BYTE IMAGE
        DW      (HSIZE_1*25)+11
        DB      11,16
        DB      S_1,M_2
;2
        DB      E_5,C_0
        DB      DL_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+6
        DB      7,16
        DB      S_1,M_2
;3
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+19
        DB      7,16
        DB      S_1,M_2
;4
        DB      E_5,C_0
        DB      DH_W_BUF,05
        DB      01
        DW      (HSIZE_1*169)+32
        DB      7,16
        DB      S_1,M_2
;5
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      03
        DW      (HSIZE_1*183)+8
        DB      5,16
        DB      S_0,M_12
;6
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      03
        DW      (HSIZE_1*183)+19
        DB      7,16
        DB      S_0,M_12
;7
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      03
        DW      (HSIZE_1*183)+34
        DB      5,16
        DB      S_0,M_12
;
SCREEN_MARK_POSITION_7:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,0,0 ; 0     ;  VER 1.10_6
;        DB      0,0,6,1 ; 0
;        DB      1,1,0,3 ; 1
;        DB      4,3,1,5 ; 2
;        DB      2,4,1,6 ; 3
;        DB      3,2,1,7 ; 4
;        DB      7,6,2,0 ; 5
;        DB      5,7,3,0 ; 6
;        DB      6,5,4,0 ; 7
;
SCREEN_FUNCTION_7:
        DB      3,4,1,16,6
;---------------------------------------------------
SCREEN_8:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+3
        DB      0       ; MSG CODE part
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*25)+4
        DB      01      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+3
        DB      04      ; MSG CODE tare
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      10      ; MSG CODE PRINT
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      29      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      17      ; MSG CODE edit
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      05      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H
        DW      (HSIZE_1*202)+3
        DB      'Xn',0
;
;        DB      00H     ; NOT REVERSE
;        DW      (HSIZE_1*221)+11
;        DB      '*',0
;
        DB      0FFH
;

        DB      OUT_LINE
;                    ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
        DB      BOX_COMMAND
;
;                       ; WEIGHT/DEF BOX
       %H_LINE(32,49,48)        ; X,Y,L
       %H_LINE(32,66,48)        ; X,Y,L
       %V_LINE(32,50,16)        ; X,Y,L
       %V_LINE(79,50,16)        ; X,Y,L
;
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_COUNT_UNDER
        DW      DSP_COUNT_PASS
        DW      DSP_COUNT_OVER
        DW      DSP_SET_D_UNDER
        DW      DSP_SET_PASS
        DW      DSP_SET_D_OVER
        DW      DSP_RATIO_ALL
        DW      DSP_TARE
        DW      DSP_PART_NUM
        DW      DSP_PART_NAME
        DW      DSP_UNIT
        DW      DSP_ICON_ALL
        DW      XR_INIT
        DW      DSP_XR
        DW      XBAR_BASIC_DISPLAY
        DW      DEFLECTION_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_8:
        DB      8     ; CHOICE MAX NUMBER -1  VER 1.10_6
;0
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_0
;1
        DB      E_7,C_0
        DB      TARE_BUF,05
        DB      0       ; 2 BYTE IMAGE
        DW      (HSIZE_1*25)+11
        DB      12,16
        DB      S_1,M_0
;2
        DB      E_5,C_0
        DB      DH_W_BUF,05
        DB      01
        DW      (HSIZE_1*122)+4
        DB      7,16
        DB      S_1,M_0
;3
        DB      E_5,C_0
        DB      R_W_BUF,05
        DB      01
        DW      (HSIZE_1*152)+4
        DB      7,16
        DB      S_1,M_0
;4
        DB      E_5,C_0
        DB      DL_W_BUF,05
        DB      01
        DW      (HSIZE_1*182)+4
        DB      7,16
        DB      S_1,M_0
;5
        DB      E_3,C_0
        DB      H_C_BUF,31H
        DB      03
        DW      (HSIZE_1*115)+36
        DB      4,16
        DB      S_0,M_0
;6
        DB      E_3,C_0
        DB      P_C_BUF,51H
        DB      03
        DW      (HSIZE_1*146)+34
        DB      6,16
        DB      S_0,M_0
;7
        DB      E_3,C_0
        DB      L_C_BUF,31H
        DB      03
        DW      (HSIZE_1*178)+36
        DB      4,16
        DB      S_0,M_0
;8
        DB      E_12,C_0
        DB      XR_AVG_BUF,21H
        DB      03
        DW      (HSIZE_1*202)+8
        DB      4,16
        DB      S_1,M_0

SCREEN_MARK_POSITION_8:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,8,8 ; 0     ;  VER 1.10_6
        DB      0,0,8,8 ; 1     ;  VER 1.10_6
        DB      0,0,8,8 ; 2     ;  VER 1.10_6
        DB      0,0,8,8 ; 3     ;  VER 1.10_6
        DB      0,0,8,8 ; 4     ;  VER 1.10_6
        DB      0,0,8,8 ; 5     ;  VER 1.10_6
        DB      0,0,8,8 ; 6     ;  VER 1.10_6
        DB      0,0,8,8 ; 7     ;  VER 1.10_6
        DB      8,8,0,0 ; 8     ;  VER 1.10_6
;        DB      0,0,8,1 ; 0
;        DB      1,5,0,2 ; 1
;        DB      2,5,1,3 ; 2
;        DB      3,6,2,4 ; 3
;        DB      4,7,3,8 ; 4
;        DB      2,5,1,6 ; 5
;        DB      3,6,5,7 ; 6
;        DB      4,7,6,8 ; 7
;        DB      8,7,4,0 ; 8
;
SCREEN_FUNCTION_8:
        DB      3,4,1,16,6
;------------------------------------------------------------------
SCREEN_9:

       DB      M_CODE_2
; ITEM
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB      0       ; MSG CODE part
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*40)+12
        DB      86      ;MSG CODE data/time setup
;
       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*60)+19
       DB      92      ; MSG CODE No 1

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*60)+29
       DB      93      ; MSG CODE No 2

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*80)+3
       DB      94      ; MSG CODE BAUD RATE

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*100)+3
       DB      95      ; MSG CODE PARITY

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*130)+3
       DB      67      ; MSG CODE REJECT DELAY

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*150)+3
       DB      68      ; MSG CODE REJECT RUN

; FUNCTION KEY
       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*221)+0
       DB      03      ; MSG CODE zero

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*221)+24
       DB      28      ; MSG CODE PREV

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*221)+32
       DB      05      ; MSG CODE menu
;
       DB      0FFH    ; MSG CODE FINISH

       DB      A_CODE_2

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*221)+11
       DB      '*',0

       DB      00H     ; NOT REVERSE
       DW      (HSIZE_1*221)+19
       DB      '*',0

       DB      0FFH    ; MSG CODE FINISH
;
       DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                       ; UPPER BOX
       %VV_LINE(0,0,25)        ; X,Y,L
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(0,0,320)        ; X,Y,L
       %HH_LINE(0,24,320)        ; X,Y,L
;
       DB      00      ; OUT_LINE FINISH


       DB      S_CALL
;
        DW      DSP_WEIGHT_AC
        DW      DSP_UNIT
       DW      DSP_SET_UP_COMM
        DW      DSP_PART_NUM
;
       DW      EDIT_FLAG_ON
       DB      0FFH    ; SCREEN CALL FINISH

       DB      00H      ; SCREEN SERVICE FINISH

SCREEN_VALUE_TABLE_9:
        DB      7       ; CHOICE MAX NUMBER -1
;0
        DB      E_9,C_2
        DB      LOW BAUD_RATE_VALUE0,02
        DB      02
        DW      (HSIZE_1*80)+20
        DB      4,16
        DB      S_1,M_10
;1
        DB      E_9,C_2
        DB      LOW BAUD_RATE_VALUE1,02
        DB      02
        DW      (HSIZE_1*80)+30
        DB      4,16
        DB      S_1,M_10
;2
        DB      E_9,C_2
        DB      LOW PARITY_VALUE0,02
        DB      02
        DW      (HSIZE_1*100)+20
        DB      4,16
        DB      S_1,M_17
;3
        DB      E_9,C_2
        DB      LOW PARITY_VALUE1,02
        DB      02
        DW      (HSIZE_1*100)+30
        DB      4,16
        DB      S_1,M_17
;4
        DB      E_9,C_2
        DB      LOW DELAY_SIGNAL_VALUE,02
        DB      02
        DW      (HSIZE_1*130)+20
        DB      4,16
        DB      S_1,M_8
;5
        DB      E_9,C_2
        DB      LOW DELAY_SIGNAL_VALUE_2,02
        DB      02
        DW      (HSIZE_1*130)+30
        DB      4,16
        DB      S_1,M_8
;6
        DB      E_9,C_2
        DB      LOW ON_SIGNAL_VALUE,02
        DB      02
        DW      (HSIZE_1*150)+20
        DB      4,16
        DB      S_1,M_8
;7
        DB      E_9,C_2
        DB      LOW ON_SIGNAL_VALUE_2,02
        DB      02
        DW      (HSIZE_1*150)+30
        DB      4,16
        DB      S_1,M_8
;
;
part_pos_9r:
        DB      0FFH,C_0     ; E_4,C_0   TRIC
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_0
;
        DB      0FFH       ; SET-UP LOOP FINISH
;
part_pos_9 equ (part_pos_9r-screen_value_table_9)/11

SCREEN_MARK_POSITION_9:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      7,1,7,2 ; 0
        DB      0,2,6,3 ; 1
        DB      1,3,0,4 ; 2
        DB      2,4,1,5 ; 3
        DB      3,5,2,6 ; 4
        DB      4,6,3,7 ; 5
        DB      5,7,4,1 ; 6
        DB      6,0,5,0 ; 7
;
SCREEN_FUNCTION_9:
        DB      3,0,0,14,6
VALUE_RANGE_9:
        DB      00,4H  ; 0
        DB      00,4H  ; 1
        DB      00,2H  ; 2
        DB      00,2H  ; 3
        DB      00,99H ; 4
        DB      00,99H ; 5
        DB      00,99H ; 6
        DB      00,99H ; 7
;---------------------------------------------------
SCREEN_10:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB      0       ; MSG CODE part
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*30)+12
        DB      44      ; MSG CODE menu title
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+2
        DB      33      ; MSG CODE main screen
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*70)+2
        DB      34      ; MSG CODE level screen
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+2
        DB      35      ; MSG CODE x-bar screen
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+2
        DB      38      ; MSG CODE histogram
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*130)+2
        DB      37      ; MSG CODE set item
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*150)+2
        DB      39      ; MSG CODE set time and date
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*170)+2
        DB      36      ; MSG CODE set option
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE PREV

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      13      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                       ; UPPER BOX
       %VV_LINE(0,0,25)        ; X,Y,L
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(0,0,320)        ; X,Y,L
       %HH_LINE(0,24,320)        ; X,Y,L
;
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_PART_NUM
        DW      DSP_UNIT
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_10:
        DB      6       ; CHOICE MAX NUMBER -1
;0
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*50)+2
        DB      28,16
        DB      S_2,M_14
;1
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*70)+2
        DB      28,16
        DB      S_2,M_14
;2
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*90)+2
        DB      28,16
        DB      S_2,M_14
;3
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*110)+2
        DB      28,16
        DB      S_2,M_14
;4
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*130)+2
        DB      28,16
        DB      S_2,M_14
;5
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*150)+2
        DB      28,16
        DB      S_2,M_14
;6
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*170)+2
        DB      28,16
        DB      S_2,M_14
; DUMMY
part_pos_10r:
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11  ; VER BUG
        DB      4,16
        DB      S_1,M_0
;
part_pos_10 equ (part_pos_10r-screen_value_table_10)/11
SCREEN_MARK_POSITION_10:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,6,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,4 ; 3
        DB      4,4,3,5 ; 4
        DB      5,5,4,6 ; 5
        DB      6,6,5,0 ; 6
;
SCREEN_FUNCTION_10:
        DB      3,0,0,14,13   ; SEE (GROUP3_SERVICE_TABLE)
        DB      0,11          ; PREV.(DUMMY),NEXT SCREEN NUMBER
SCREEN_CHANGE_10:
        DB      1,2,3,4,12,24,9  ; ver password
;        DB      1,2,3,4,5,24,9
;------------------------------------------------------------------
SCREEN_11:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB      0       ; MSG CODE part
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*30)+12
        DB      44      ; MSG CODE menu
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+2
        DB      41      ; MSG CODE
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*70)+2
        DB      42      ; MSG CODE
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+2
        DB      43      ; MSG CODE
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*180)+5
        DB      84      ; MSG CODE
;
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE next

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE pre
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;                       ; UPPER BOX
       %VV_LINE(0,0,25)        ; X,Y,L
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(0,0,320)        ; X,Y,L
       %HH_LINE(0,24,320)        ; X,Y,L
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_PART_NUM
        DW      DSP_UNIT
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_11:
        DB      2       ; CHOICE MAX NUMBER -1
;0
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*50)+2
        DB      28,16
        DB      S_2,M_14
;1
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*70)+2
        DB      28,16
        DB      S_2,M_14
;2
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*90)+2
        DB      28,16
        DB      S_2,M_14
;dummy
part_pos_11r:
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11  ; VER BUG
        DB      4,16
        DB      S_1,M_0
part_pos_11 equ (part_pos_11r-screen_value_table_11)/11
;
SCREEN_MARK_POSITION_11:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,2,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,0 ; 2
;
SCREEN_FUNCTION_11:
        DB      3,0,0,14,12   ; SEE (GROUP3_SERVICE_TABLE)
        DB      10,0    ; PREV.,NEXT(DUMMY) SCREEN NUMBER
SCREEN_CHANGE_11:
        DB      26,22,15        ; VER password
;        DB      25,22,15
;------------------------------------------------------------------
;------------------------------------------------------------------

SCREEN_13:         ; VER 3.20
;
        DB      A_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*64)+4
        DB      ' N.G UNDER N.G ',0

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*120)+6
        DB      'PRESS F5 KEY,',0

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+8
        DB      'TO CONTINUE',0
;
        DB      0FFH    ; MSG CODE FINISH

        DB      OUT_LINE
        DB      1,70   ; pass box
        DW      30,15
        DB      1,70   ; pass box
        DW      260,20

        DB      1,190
        DW      30,250

        DB      2,70
        DW      30,120

        DB      2,70
        DW      280,120

        DB      00H     ; OUT_LINE FINISH

;        DB      S_CALL
;        DB      0FFH    ; SCREEN CALL FINISH
        DB      00H
SCREEN_FUNCTION_13:
        DB      0,0,0,0,14
;
;------------------------------------------------------------------

SCREEN_14:
;
        DB      A_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*64)+5
        DB      ' N.G OVER N.G ',0      ; VER 3.20

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*120)+6
        DB      'PRESS F5 KEY,',0

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+8
        DB      'TO CONTINUE',0
;
        DB      0FFH    ; MSG CODE FINISH

        DB      OUT_LINE
        DB      1,70   ; pass box
        DW      30,15
        DB      1,70   ; pass box
        DW      260,20

        DB      1,190
        DW      30,250

        DB      2,70
        DW      30,120

        DB      2,70
        DW      280,120

        DB      00H     ; OUT_LINE FINISH

;        DB      S_CALL
;        DB      0FFH    ; SCREEN CALL FINISH
        DB      00H
SCREEN_FUNCTION_14:
        DB      0,0,0,0,14
;
;
SCREEN_15:
;
        DB      A_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*110)+10
        DB      ' PASSWORD ',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      S_CALL
;        DW      MOTOR_OFF_X    ; VER 2.20
        DW      PASSWORD_1
        DW      LCD_CLEAR_1
        DB      0FFH    ; SCREEN CALL FINISH
;
SCREEN_16:
        DB      M_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*20)+10
        DB      46      ; MSG CODE system test
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+4
        DB      48      ; MSG CODE a/c run test
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*70)+4
        DB      42      ; MSG CODE maker set up

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+4
        DB      47      ; MSG CODE a/d count test
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+4
        DB      49      ; MSG CODE key test
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*130)+4
        DB      50      ; MSG CODE rejector test
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE first

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE menu
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
;        DW      MOTOR_OFF_X    ; VER 2.20
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
;
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_16:
        DB      4       ; CHOICE MAX NUMBER -1
;0
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*50)+4
        DB      24,16
        DB      S_2,M_14
;1
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*70)+4
        DB      24,16
        DB      S_2,M_14
;2
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*90)+4
        DB      24,16
        DB      S_2,M_14
;3
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*110)+4
        DB      24,16
        DB      S_2,M_14
;4
        DB      E_1,C_1
        DB      0,0,0   ; DUMMY
        DW      (HSIZE_1*130)+4
        DB      24,16
        DB      S_2,M_14
;;5
;        DB      E_1,C_1
;        DB      0,0,0   ; DUMMY
;        DW      (HSIZE_1*150)+4
;        DB      24,16
;        DB      S_2,M_14
;
;
SCREEN_MARK_POSITION_16:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,4,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,4 ; 3
        DB      4,4,3,0 ; 4
;        DB      5,5,4,0 ; 5
;
SCREEN_FUNCTION_16:
        DB      0,0,0,14,12   ; SEE (GROUP3_SERVICE_TABLE)
        DB      11,0    ; PREV.,NEXT(DUMMY) SCREEN NUMBER
SCREEN_CHANGE_16:
        DB      17,23,18,19,20,16 ; VER 2.20
;------------------------------------------------------------------
SCREEN_17:
        DB      M_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+27
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      MOTOR_OFF_X    ; VER 2.20
        DW      AC_TEST
        DB      0FFH    ; SCREEN CALL FINISH
        DB      00
;------------------------------------------------------------------
SCREEN_18:
        DB      M_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      04      ; MSG CODE def.
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+27
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      MOTOR_OFF_X    ; VER 2.20
        DW      AD_CONVERTOR_TEST_X
        DB      0FFH    ; SCREEN CALL FINISH
        DB      00
;------------------------------------------------------------------
SCREEN_19:
        DB      M_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+27
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      MOTOR_OFF_X    ; VER 2.20
        DW      KEY_BOARD_TEST_X
        DB      0FFH    ; SCREEN CALL FINISH
        DB      00
;------------------------------------------------------------------
SCREEN_20:   ; 20 ZERO TRK TEST  ; VER 2.20
        DB      M_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*30)+6
        DB      45      ; MSG CODE 'ZERO TRK. SETUP'
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*50)+3
        DB      62      ; MSG CODE f11 stablity
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*70)+3
        DB      63      ; MSG CODE f12 zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*90)+3
        DB      64      ; MSG CODE  f13 forced zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*110)+3
        DB      65      ; MSG CODE  f14 digital filter
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;                     ; VER 2.20
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE FIRST
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_1
;
        DB      00H
        DW      (HSIZE_1*222)+9
        DB      'RESET',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                        ; VERTICAL LINE
       %VV_LINE(21,0,219)        ; X,Y,L
;
;                       ; UPPER BOX 2
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(21,0,298)        ; X,Y,L
       %HH_LINE(21,24,298)        ; X,Y,L
;
;
        DB      00      ; OUT_LINE FINISH
;
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_PART_NUM
        DW      DSP_UNIT
        DW      DSP_ZTRK_SETUP
        DW      DSP_ZTRK_ZERO
        DW      DSP_ICON_ALL
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00H     ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_20:   ; 20 VER 2.20
        DB      3       ; CHOICE MAX NUMBER -1
;0
        DB      E_9,C_2
        DB      LOW MOTION_BAND_VALUE,02
        DB      02
        DW      (HSIZE_1*50)+23
        DB      4,16
        DB      S_1,M_5
;1
        DB      E_9,C_2
        DB      LOW ZERO_TRK_VALUE,02
        DB      02
        DW      (HSIZE_1*70)+23
        DB      4,16
        DB      S_1,M_5
;2
        DB      E_9,C_2
        DB      LOW AUTO_ZERO_VALUE,02
        DB      02
        DW      (HSIZE_1*90)+23
        DB      4,16
        DB      S_1,M_6
;3
        DB      E_9,C_2
        DB      LOW DIGITAL_FILITER_VALUE,02
        DB      02
        DW      (HSIZE_1*110)+23
        DB      4,16
        DB      S_1,M_13
;
        DB      0FFH
;
;
SCREEN_MARK_POSITION_20: ; 20    VER 2.20
;               L R U D
        DB      0,0,3,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,0 ; 3
;
SCREEN_FUNCTION_20:      ; 20    VER 2.20
        DB      3,17,0,14,13   ; SEE (GROUP3_SERVICE_TABLE)
        DB      0,16    ; PREV.,NEXT(DUMMY) SCREEN NUMBER
;------------------------------------------------------------------
;------------------------------------------------------------------
SCREEN_22:      ; VER 3.01
;
        DB      M_CODE_2
;
;MENU NAME
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*10)+10
        DB      59      ; MSG CODE setup message
;
;MENU ITEM
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*40)+3
        DB      60      ; MSG CODE f01 decimal point
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*60)+3
        DB      61      ; MSG CODE  f02 unit
;
;        DB      00H     ; NOT REVERSE       ; VER 110_2
;        DW      (HSIZE_1*80)+3
;        DB      91      ; MSG CODE  f03 KOREAN/english mode change
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*100)+3
        DB      71      ; MSG CODE  f04 on/off when start
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*120)+3
        DB      69      ; MSG CODE  f05 continue xxx
;                  ; VER 2.20 DISPLAY HOLD TIME SET
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*140)+3
        DB      70      ; MSG CODE 'F06 DISPLAY HOLD TIME'
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*160)+3
        DB      82      ; MSG CODE 'F07 ID. NUMBER SET'
;
;FUNCTION KEY LABEL
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE  first
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE  prev
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      DSP_SET_UP_1
;        DW      MOTOR_OFF_X
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_22:
        DB      5       ; VER 110_2   6
;0
        DB      E_9,C_2
        DB      LOW DECIMAL_POINT_VALUE,02
        DB      02
        DW      (HSIZE_1*40)+34
        DB      4,16
        DB      S_1,M_3
;1
        DB      E_9,C_2
        DB      LOW UNIT_VALUE,02
        DB      02
        DW      (HSIZE_1*60)+34
        DB      4,16
        DB      S_1,M_4
;2           ; VER 110_2
;        DB      E_9,C_2
;        DB      LOW HAN_ENG_VALUE, 02
;        DB      02
;        DW      (HSIZE_1*80)+34
;        DB      4,16
;        DB      S_1,M_16
;3
        DB      E_9,C_2
        DB      LOW OPERATION_VALUE,02
        DB      02
        DW      (HSIZE_1*100)+34
        DB      4,16
        DB      S_1,M_9
;4
        DB      E_9,C_2
        DB      LOW CONTINUE_XXX_VALUE,02
        DB      02
        DW      (HSIZE_1*120)+34
        DB      4,16
        DB      S_1,M_19
;5              VER 2.20
        DB      E_9,C_2
        DB      LOW HOLD_TIME_VALUE,02
        DB      02
        DW      (HSIZE_1*140)+34
        DB      4,16
        DB      S_1,M_21        ; VER 3.00
;6              VER 3.01
        DB      E_9,C_2
        DB      LOW ID_NUMBER_VALUE,02
        DB      02
        DW      (HSIZE_1*160)+34
        DB      4,16
        DB      S_1,M_19
        DB      0FFH
;
SCREEN_MARK_POSITION_22:    ;LEFT,RIGHT,UP,DOWN
;               L R U D     ; VER 110_2
        DB      0,0,5,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,4 ; 3
        DB      4,4,3,5 ; 4
        DB      5,5,4,0 ; 5
;
;        DB      0,0,6,1 ; 0
;        DB      1,1,0,2 ; 1
;        DB      2,2,1,3 ; 2
;        DB      3,3,2,4 ; 3
;        DB      4,4,3,5 ; 4
;        DB      5,5,4,6 ; 5
;        DB      6,6,5,0 ; 6     VER 3.01
;
SCREEN_FUNCTION_22:
        DB      0,0,0,14,12   ;  13 SEE (GROUP3_SERVICE_TABLE)
        DB      11,0          ; PREV.,NEXT(DUMMY) SCREEN NUMBER
;
VALUE_RANGE_22:
        DB      00,03         ; 0 DECIMAL POINT
        DB      00,03         ; 1 UNIT
;        DB      00,01         ; 2 HAN/ENG   ; VER 110_2
        DB      00,01         ; 3 WHEN START, ON/OFF
        DB      00,99H        ; 4 CONTINUE XXX
        DB      00,99H        ; 5 HOLD TIME
        DB      00,99H        ; 6 ID. NUMBER
;
;------------------------------------------------------------------
SCREEN_23:
;
        DB      M_CODE_2
        DB      01H      ; NOT REVERSE
        DW      (HSIZE_1*5)+10
        DB      59       ; MSG CODE setup value

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*30)+3
        DB      62      ; MSG CODE f11 stablity
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*49)+3
        DB      63      ; MSG CODE f12 zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*68)+3
        DB      64      ; MSG CODE  f13 forced zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*87)+3
        DB      65      ; MSG CODE  f14 digital filter
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*106)+3
        DB      66      ; MSG CODE  f15 weighing time 1
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*125)+3
        DB      72      ; MSG CODE  f16 weighing interval 1

        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*144)+3
        DB      56      ; MSG CODE  f17 weighing time 2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*163)+3
        DB      57      ; MSG CODE  f18 weighing interval 2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*182)+3
        DB      73      ; MSG CODE  f19 remote mode
;
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      14      ; MSG CODE PREV
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+27
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      DSP_SET_UP_2
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_23:
        DB      8
;0
        DB      E_9,C_2
        DB      LOW MOTION_BAND_VALUE,02
        DB      02
        DW      (HSIZE_1*30)+34
        DB      4,16
        DB      S_1,M_5
;1
        DB      E_9,C_2
        DB      LOW ZERO_TRK_VALUE,02
        DB      02
        DW      (HSIZE_1*49)+34
        DB      4,16
        DB      S_1,M_5
;2
        DB      E_9,C_2
        DB      LOW AUTO_ZERO_VALUE,02
        DB      02
        DW      (HSIZE_1*68)+34
        DB      4,16
        DB      S_1,M_6
;3
        DB      E_9,C_2
        DB      LOW DIGITAL_FILITER_VALUE,02
        DB      02
        DW      (HSIZE_1*87)+34
        DB      4,16
        DB      S_1,M_13
;4
        DB      E_9,C_2
        DB      LOW DECISION_TIME_VALUE,02
        DB      02
        DW      (HSIZE_1*106)+34
        DB      4,16
        DB      S_1,M_7
;5
        DB      E_9,C_2
        DB      LOW DECISION_VALUE,02
        DB      02
        DW      (HSIZE_1*125)+34
        DB      4,16
        DB      S_1,M_20
;6
        DB      E_9,C_2
        DB      LOW DECISION_TIME_VALUE_2,02
        DB      02
        DW      (HSIZE_1*144)+34
        DB      4,16
        DB      S_1,M_7
;7
        DB      E_9,C_2
        DB      LOW DECISION_VALUE_2,02
        DB      02
        DW      (HSIZE_1*163)+34
        DB      4,16
        DB      S_1,M_20
;8
        DB      E_9,C_2
        DB      LOW REMOTE_VALUE,02
        DB      02
        DW      (HSIZE_1*182)+34
        DB      4,16
        DB      S_1,M_18
;
        DB      0FFH
;
SCREEN_MARK_POSITION_23:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,8,1 ; 0
        DB      1,1,0,2 ; 1
        DB      2,2,1,3 ; 2
        DB      3,3,2,4 ; 3
        DB      4,4,3,5 ; 4
        DB      5,5,4,6 ; 5
        DB      6,6,5,7 ; 6
        DB      7,7,6,8 ; 7
        DB      8,8,7,0 ; 8
;
SCREEN_FUNCTION_23:
        DB      0,0,0,0,12   ; SEE (GROUP3_SERVICE_TABLE)
        DB      16,0    ; PREV.,NEXT(DUMMY) SCREEN NUMBER
;
VALUE_RANGE_23:
        DB      00,99H  ; 0     VER 2.09
        DB      00,99H  ; 1     VER 2.09
        DB      00,99H  ; 2
        DB      01,04   ; 3
        DB      01,99H  ; 4
        DB      01,32H  ; 5
        DB      01,99H  ; 6
        DB      01,32H  ; 7
        DB      00,01   ; 8
;
;------------------------------------------------------------------
SCREEN_24:
;
        DB      M_CODE_2
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*5)+1
        DB       0      ; MSG CODE part
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*40)+10
        DB      74      ;MSG CODE data/time setup
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*65)+19
        DB      79      ; MSG CODE now data
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*85)+5
        DB      75      ; MSG CODE now data
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*105)+5
        DB      76      ; MSG CODE new data
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*130)+19
        DB      80      ; MSG CODE now time
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*150)+5
        DB      77      ; MSG CODE now time
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*170)+5
        DB      78      ; MSG CODE new time
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+0
        DB      03      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      28      ; MSG CODE cancel
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      40      ; MSG CODE end
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                       ; UPPER BOX
       %VV_LINE(0,0,25)        ; X,Y,L
       %VV_LINE(318,0,25)        ; X,Y,L
       %HH_LINE(0,0,320)        ; X,Y,L
       %HH_LINE(0,24,320)        ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      DSP_WEIGHT_AC
        DW      DSP_UNIT
        DW      DSP_PART_NUM
        DW      DSP_TIME
        DW      DSP_DATE
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_24:
        DB      1       ; CHOICE MAX NUMBER -1
;0
        DB      E_10,C_0
        DB      DATE_SET_BUF,06
        DB      02
        DW      (HSIZE_1*105)+20
        DB      12,16
        DB      S_1,M_2
;
;1
        DB      E_11,C_0
        DB      TIME_SET_BUF,06
        DB      02
        DW      (HSIZE_1*170)+20
        DB      12,16
        DB      S_1,M_2
;dummy
part_pos_24r:
        DB      E_4,C_0
        DB      PART_BUF,02
        DB      02
        DW      (HSIZE_1*5)+11
        DB      4,16
        DB      S_1,M_0
part_pos_24 equ (part_pos_24r-screen_value_table_24)/11
;
SCREEN_MARK_POSITION_24:    ;LEFT,RIGHT,UP,DOWN
;               L R U D
        DB      0,0,1,1 ; 0
        DB      1,1,0,0 ; 1
;
SCREEN_FUNCTION_24:
        DB      3,0,0,14,12
        DB      10,0
;------------------------------------------------------------------
SCREEN_26:      ; VER password
;
        DB      A_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*90)+7
        DB      ' Calibration ',0
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*110)+10
        DB      ' PASSWORD ',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      S_CALL
;        DW      MOTOR_OFF_X
        DW      PASSWORD_2
        DW      LCD_CLEAR_1
        DB      0FFH    ; SCREEN CALL FINISH
;
SCREEN_25:
        DB      M_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      40      ; MSG CODE END
;
        DB      0FFH    ; MSG CODE FINISH
;
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+11
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+27
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
        DB      S_CALL
        DW      MOTOR_OFF_X
        DW      CALIBRATION_MODE
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00
;
;
;------------------------------------------------------------------
SCREEN_30:
;
        DB      M_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*10)+14
        DB      87      ;MSG CODE manufactured input
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*40)+3
        DB      88      ; MSG CODE manufactured
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+8
        DB      89      ; MSG CODE zero
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+16
        DB      96      ; MSG CODE UMJERL
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      27      ; MSG CODE CANCEL
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      40    ; MSG CODE end
;
;
        DB      0FFH    ; MSG CODE FINISH
;
;        DB      R_BLOCK
;        DW      (HSIZE_1*10)+13
;        DB      14,16
;
;        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
        DB      BOX_COMMAND
;
;                       ; NAME HORI. LINE
       %H_LINE(112,57,128)         ; X,Y,L
;
;                       ; CHARACTOR BOX
       %HH_LINE(10,66,291)         ; X,Y,L
       %H_LINE(12,87,288)         ; X,Y,L
       %HH_LINE(12,107,288)         ; X,Y,L
       %H_LINE(12,127,288)         ; X,Y,L
       %HH_LINE(12,147,288)         ; X,Y,L
       %H_LINE(12,167,288)         ; X,Y,L
       %HH_LINE(12,187,288)         ; X,Y,L
;
       %VV_LINE(10,68,119)         ; X,Y,L
       %V_LINE(35,68,119)         ; X,Y,L
       %V_LINE(59,68,119)         ; X,Y,L
       %V_LINE(83,68,119)         ; X,Y,L
       %V_LINE(107,68,119)         ; X,Y,L
       %V_LINE(131,68,119)         ; X,Y,L
       %V_LINE(155,68,119)         ; X,Y,L
       %V_LINE(179,68,119)         ; X,Y,L
       %V_LINE(203,68,119)         ; X,Y,L
       %V_LINE(227,68,119)         ; X,Y,L
       %V_LINE(251,68,119)         ; X,Y,L
       %V_LINE(275,68,119)         ; X,Y,L
       %VV_LINE(299,68,119)         ; X,Y,L
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      PART_NAME_IN_INT
        DW      DSP_PART_NAME
        DW      DSP_METRIX_CHARACTOR_30
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_30:
        DB      71       ; CHOICE MAX NUMBER -1
        DW      (HSIZE_1*70)+02,1000000000000000B ;00
        DW      (HSIZE_1*70)+05,1000100000000000B ;01
        DW      (HSIZE_1*70)+08,1000110000000000B ;02
        DW      (HSIZE_1*70)+11,1001000000000000B ;03
        DW      (HSIZE_1*70)+14,1001010000000000B ;04
        DW      (HSIZE_1*70)+17,1001100000000000B ;05
        DW      (HSIZE_1*70)+20,1001110000000000B ;06
        DW      (HSIZE_1*70)+23,1010000000000000B ;07
        DW      (HSIZE_1*70)+26,1010010000000000B ;08
        DW      (HSIZE_1*70)+29,1010100000000000B ;09
        DW      (HSIZE_1*70)+32,1010110000000000B ;10
        DW      (HSIZE_1*70)+35,1011000000000000B ;11

        DW      (HSIZE_1*90)+02,1000000000000000B ;12
        DW      (HSIZE_1*90)+05,1000000000000000B ;13
        DW      (HSIZE_1*90)+08,1000000000000000B ;14
        DW      (HSIZE_1*90)+11,1000000000000000B ;15
        DW      (HSIZE_1*90)+14,1011010000000000B ;16
        DW      (HSIZE_1*90)+17,1011100000000000B ;17
        DW      (HSIZE_1*90)+20,1011110000000000B ;18
        DW      (HSIZE_1*90)+23,1100000000000000B ;19
        DW      (HSIZE_1*90)+26,1100010000000000B ;20
        DW      (HSIZE_1*90)+29,1100100000000000B ;21
        DW      (HSIZE_1*90)+32,1100110000000000B ;22
        DW      (HSIZE_1*90)+35,1101000000000000B ;23

        DW      (HSIZE_1*110)+02,1000000000000000B ;24
        DW      (HSIZE_1*110)+05,1000000001100000B ;25
        DW      (HSIZE_1*110)+08,1000000010000000B ;26
        DW      (HSIZE_1*110)+11,1000000010100000B ;27
        DW      (HSIZE_1*110)+14,1000000011000000B ;28
        DW      (HSIZE_1*110)+17,1000000011100000B ;29
        DW      (HSIZE_1*110)+20,1000000101000000B ;30
        DW      (HSIZE_1*110)+23,1000000101100000B ;31
        DW      (HSIZE_1*110)+26,1000000110000000B ;32
        DW      (HSIZE_1*110)+29,1000000110100000B ;33
        DW      (HSIZE_1*110)+32,1000000111000000B ;34
        DW      (HSIZE_1*110)+35,1000000111100000B ;35

        DW      (HSIZE_1*130)+02,1000000000000000B ;36
        DW      (HSIZE_1*130)+05,1000000000000000B ;37
        DW      (HSIZE_1*130)+08,1000001001000000B ;38
        DW      (HSIZE_1*130)+11,1000001001100000B ;39
        DW      (HSIZE_1*130)+14,1000001010000000B ;40
        DW      (HSIZE_1*130)+17,1000001010100000B ;41
        DW      (HSIZE_1*130)+20,1000001011000000B ;42
        DW      (HSIZE_1*130)+23,1000001011100000B ;43
        DW      (HSIZE_1*130)+26,1000001101000000B ;44
        DW      (HSIZE_1*130)+29,1000001101100000B ;45
        DW      (HSIZE_1*130)+32,1000001110000000B ;46
        DW      (HSIZE_1*130)+35,1000001110100000B ;47

        DW      (HSIZE_1*150)+02,1000000000000010B ;48
        DW      (HSIZE_1*150)+05,1000000000000011B ;49
        DW      (HSIZE_1*150)+08,1000000000000100B ;50
        DW      (HSIZE_1*150)+11,1000000000000101B ;51
        DW      (HSIZE_1*150)+14,1000000000000110B ;52
        DW      (HSIZE_1*150)+17,1000000000000111B ;53
        DW      (HSIZE_1*150)+20,1000000000001000B ;54
        DW      (HSIZE_1*150)+23,1000000000001001B ;55
        DW      (HSIZE_1*150)+26,1000000000001010B ;56
        DW      (HSIZE_1*150)+29,1000000000001011B ;57
        DW      (HSIZE_1*150)+32,1000000000001100B ;58
        DW      (HSIZE_1*150)+35,1000000000010000B ;59

        DW      (HSIZE_1*170)+02,1000000000010001B ;60
        DW      (HSIZE_1*170)+05,1000000000010011B ;61
        DW      (HSIZE_1*170)+08,1000000000010100B ;62
        DW      (HSIZE_1*170)+11,1000000000010101B ;63
        DW      (HSIZE_1*170)+14,1000000000010110B ;64
        DW      (HSIZE_1*170)+17,1000000000010111B ;65
        DW      (HSIZE_1*170)+20,1000000000011000B ;66
        DW      (HSIZE_1*170)+23,1000000000011001B ;67
        DW      (HSIZE_1*170)+26,1000000000011010B ;68
        DW      (HSIZE_1*170)+29,1000000000011011B ;69
        DW      (HSIZE_1*170)+32,1000000000011100B ;70
        DW      (HSIZE_1*170)+35,1000000000011101B ;71
        DB      0FFH    ; FINISH

SCREEN_MARK_POSITION_30:    ;LEFT,RIGHT,UP,DOWN
        DB      0FFH            ; SPECIAL CODE
;                L  R  U  D
        DB      11,01,60,12 ; 00
        DB      00,02,61,13 ; 01
        DB      01,03,62,14 ; 02
        DB      02,04,63,15 ; 03
        DB      03,05,64,16 ; 04
        DB      04,06,65,17 ; 05
        DB      05,07,66,18 ; 06
        DB      06,08,67,19 ; 07
        DB      07,09,68,20 ; 08
        DB      08,10,69,21 ; 09
        DB      09,11,70,22 ; 10
        DB      10,00,71,23 ; 11
;
        DB      23,13,00,24 ; 12
        DB      12,14,01,25 ; 13
        DB      13,15,02,26 ; 14
        DB      14,16,03,27 ; 15
        DB      15,17,04,28 ; 16
        DB      16,18,05,29 ; 17
        DB      17,19,06,30 ; 18
        DB      18,20,07,31 ; 19
        DB      19,21,08,32 ; 20
        DB      20,22,09,33 ; 21
        DB      21,23,10,34 ; 22
        DB      22,12,11,35 ; 23

        DB      35,25,12,36 ; 24
        DB      24,26,13,37 ; 25
        DB      25,27,14,38 ; 26
        DB      26,28,15,39 ; 27
        DB      27,29,16,40 ; 28
        DB      28,30,17,41 ; 29
        DB      29,31,18,42 ; 30
        DB      30,32,19,43 ; 31
        DB      31,33,20,44 ; 32
        DB      32,34,21,45 ; 33
        DB      33,35,22,46 ; 34
        DB      34,24,23,47 ; 35

        DB      47,37,24,48 ; 36
        DB      36,38,25,49 ; 37
        DB      37,39,26,50 ; 38
        DB      38,40,27,51 ; 39
        DB      39,41,28,52 ; 40
        DB      40,42,29,53 ; 41
        DB      41,43,30,54 ; 42
        DB      42,44,31,55 ; 43
        DB      43,45,32,56 ; 44
        DB      44,46,33,57 ; 45
        DB      45,47,34,58 ; 46
        DB      46,36,35,59 ; 47

        DB      59,49,36,60 ; 48
        DB      48,50,37,61 ; 49
        DB      49,51,38,62 ; 50
        DB      50,52,39,63 ; 51
        DB      51,53,40,64 ; 52
        DB      52,54,41,65 ; 53
        DB      53,55,42,66 ; 54
        DB      54,56,43,67 ; 55
        DB      55,57,44,68 ; 56
        DB      56,58,45,69 ; 57
        DB      57,59,46,70 ; 58
        DB      58,48,47,71 ; 59

        DB      71,61,48,00 ; 60
        DB      60,62,49,01 ; 61
        DB      61,63,50,02 ; 62
        DB      62,64,51,03 ; 63
        DB      63,65,52,04 ; 64
        DB      64,66,53,05 ; 65
        DB      65,67,54,06 ; 66
        DB      66,68,55,07 ; 67
        DB      67,69,56,08 ; 68
        DB      68,70,57,09 ; 69
        DB      69,71,58,10 ; 70
        DB      70,60,59,11 ; 71
;
SCREEN_FUNCTION_30:
        DB      0,8,10,11,7
;------------------------------------------------------------------
SCREEN_31:
;
;
        DB      M_CODE_2
;
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*10)+14
        DB      87      ; MSG CODE manufactured input
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*40)+3
        DB      88      ; MSG CODE manufactured
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+08
        DB      90      ; MSG CODE english
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+24
        DB      27      ; MSG CODE move
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+32
        DB      40      ; MSG CODE end
;
;
        DB      0FFH    ; MSG CODE FINISH
;
;        DB      R_BLOCK
;        DW      (HSIZE_1*10)+13
;        DB      14,16
;;
;        DB      0FFH    ; MSG CODE FINISH
;
        DB      A_CODE_2
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+3
        DB      '*',0
;
        DB      00H     ; NOT REVERSE
        DW      (HSIZE_1*221)+19
        DB      '*',0
;
        DB      0FFH    ; MSG CODE FINISH
;
        DB      OUT_LINE
;
       %H_LINE(112,57,128)    ; X,Y,L
;
;       MATRIX BOX
       %HH_LINE(10,66,291)   ; X,Y,L
       %H_LINE(12,87,288)   ; X,Y,L
       %H_LINE(12,107,288)   ; X,Y,L
       %H_LINE(12,127,288)   ; X,Y,L
       %H_LINE(12,147,288)   ; X,Y,L
       %H_LINE(12,167,288)   ; X,Y,L
       %H_LINE(12,187,288)   ; X,Y,L
       %HH_LINE(10,207,291)   ; X,Y,L
;
       %VV_LINE(10,68,139)      ; X,Y,L
       %V_LINE(35,68,139)      ; X,Y,L
       %V_LINE(59,68,139)      ; X,Y,L
       %V_LINE(83,68,139)      ; X,Y,L
       %V_LINE(107,68,139)      ; X,Y,L
       %V_LINE(131,68,139)      ; X,Y,L
       %V_LINE(155,68,139)      ; X,Y,L
       %V_LINE(179,68,139)      ; X,Y,L
       %V_LINE(203,68,139)      ; X,Y,L
       %V_LINE(227,68,139)      ; X,Y,L
       %V_LINE(251,68,139)      ; X,Y,L
       %V_LINE(275,68,139)      ; X,Y,L
       %VV_LINE(299,68,139)      ; X,Y,L
;
;
        DB      BOX_COMMAND
;
        DB      00      ; OUT_LINE FINISH
;
;
        DB      S_CALL
        DW      PART_NAME_IN_INT
        DW      DSP_PART_NAME
        DW      DSP_METRIX_CHARACTOR_31
        DW      EDIT_FLAG_ON
        DB      0FFH    ; SCREEN CALL FINISH
;
        DB      00      ; SCREEN SERVICE FINISH
;
SCREEN_VALUE_TABLE_31:
        DB      83       ; CHOICE MAX NUMBER -1
        DW      (HSIZE_1*70)+02,2000H ;00
        DW      (HSIZE_1*70)+05,2100H ;01
        DW      (HSIZE_1*70)+08,2200H ;02
        DW      (HSIZE_1*70)+11,2300H ;03
        DW      (HSIZE_1*70)+14,2400H ;04
        DW      (HSIZE_1*70)+17,2500H ;05
        DW      (HSIZE_1*70)+20,2600H ;06
        DW      (HSIZE_1*70)+23,2800H ;07
        DW      (HSIZE_1*70)+26,2900H ;08
        DW      (HSIZE_1*70)+29,2A00H ;09
        DW      (HSIZE_1*70)+32,2C00H ;10
        DW      (HSIZE_1*70)+35,2E00H ;11

        DW      (HSIZE_1*90)+02,3000H ;12
        DW      (HSIZE_1*90)+05,3100H ;13
        DW      (HSIZE_1*90)+08,3200H ;14
        DW      (HSIZE_1*90)+11,3300H ;15
        DW      (HSIZE_1*90)+14,3400H ;16
        DW      (HSIZE_1*90)+17,3500H ;17
        DW      (HSIZE_1*90)+20,3600H ;18
        DW      (HSIZE_1*90)+23,3700H ;19
        DW      (HSIZE_1*90)+26,3800H ;20
        DW      (HSIZE_1*90)+29,3900H ;21
        DW      (HSIZE_1*90)+32,2B00H ;22
        DW      (HSIZE_1*90)+35,2D00H ;23

        DW      (HSIZE_1*110)+02,4100H ;24
        DW      (HSIZE_1*110)+05,4200H ;25
        DW      (HSIZE_1*110)+08,4300H ;26
        DW      (HSIZE_1*110)+11,4400H ;27
        DW      (HSIZE_1*110)+14,4500H ;28
        DW      (HSIZE_1*110)+17,4600H ;29
        DW      (HSIZE_1*110)+20,4700H ;30
        DW      (HSIZE_1*110)+23,4800H ;31
        DW      (HSIZE_1*110)+26,4900H ;32
        DW      (HSIZE_1*110)+29,4A00H ;33
        DW      (HSIZE_1*110)+32,4B00H ;34
        DW      (HSIZE_1*110)+35,4C00H ;35

        DW      (HSIZE_1*130)+02,4D00H ;36
        DW      (HSIZE_1*130)+05,4E00H ;37
        DW      (HSIZE_1*130)+08,4F00H ;38
        DW      (HSIZE_1*130)+11,5000H ;39
        DW      (HSIZE_1*130)+14,5100H ;40
        DW      (HSIZE_1*130)+17,5200H ;41
        DW      (HSIZE_1*130)+20,5300H ;42
        DW      (HSIZE_1*130)+23,5400H ;43
        DW      (HSIZE_1*130)+26,5500H ;44
        DW      (HSIZE_1*130)+29,5600H ;45
        DW      (HSIZE_1*130)+32,5700H ;46
        DW      (HSIZE_1*130)+35,5800H ;47

        DW      (HSIZE_1*150)+02,5900H ;48
        DW      (HSIZE_1*150)+05,5A00H ;49
        DW      (HSIZE_1*150)+08,6100H ;50
        DW      (HSIZE_1*150)+11,6200H ;51
        DW      (HSIZE_1*150)+14,6300H ;52
        DW      (HSIZE_1*150)+17,6400H ;53
        DW      (HSIZE_1*150)+20,6500H ;54
        DW      (HSIZE_1*150)+23,6600H ;55
        DW      (HSIZE_1*150)+26,6700H ;56
        DW      (HSIZE_1*150)+29,6800H ;57
        DW      (HSIZE_1*150)+32,6900H ;58
        DW      (HSIZE_1*150)+35,6A00H ;59

        DW      (HSIZE_1*170)+02,6B00H ;60
        DW      (HSIZE_1*170)+05,6C00H ;61
        DW      (HSIZE_1*170)+08,6D00H ;62
        DW      (HSIZE_1*170)+11,6E00H ;63
        DW      (HSIZE_1*170)+14,6F00H ;64
        DW      (HSIZE_1*170)+17,7000H ;65
        DW      (HSIZE_1*170)+20,7100H ;66
        DW      (HSIZE_1*170)+23,7200H ;67
        DW      (HSIZE_1*170)+26,7300H ;68
        DW      (HSIZE_1*170)+29,7400H ;69
        DW      (HSIZE_1*170)+32,7500H ;70
        DW      (HSIZE_1*170)+35,7600H ;71

        DW      (HSIZE_1*190)+02,7700H ;72
        DW      (HSIZE_1*190)+05,7800H ;73
        DW      (HSIZE_1*190)+08,7900H ;74
        DW      (HSIZE_1*190)+11,7A00H ;75
        DW      (HSIZE_1*190)+14,2F00H ;76
        DW      (HSIZE_1*190)+17,5C00H ;77
        DW      (HSIZE_1*190)+20,5B00H ;78
        DW      (HSIZE_1*190)+23,5D00H ;79
        DW      (HSIZE_1*190)+26,5F00H ;80
        DW      (HSIZE_1*190)+29,2700H ;81
        DW      (HSIZE_1*190)+32,7C00H ;82
        DW      (HSIZE_1*190)+35,7E00H ;83
        DB      0FFH    ; FINISH

SCREEN_MARK_POSITION_31:    ;LEFT,RIGHT,UP,DOWN
        DB      0FFH            ; SPECIAL CODE
;                L  R  U  D
        DB      11,01,72,12 ; 00
        DB      00,02,73,13 ; 01
        DB      01,03,74,14 ; 02
        DB      02,04,75,15 ; 03
        DB      03,05,76,16 ; 04
        DB      04,06,77,17 ; 05
        DB      05,07,78,18 ; 06
        DB      06,08,79,19 ; 07
        DB      07,09,80,20 ; 08
        DB      08,10,81,21 ; 09
        DB      09,11,82,22 ; 10
        DB      10,00,83,23 ; 11
;
        DB      23,13,00,24 ; 12
        DB      12,14,01,25 ; 13
        DB      13,15,02,26 ; 14
        DB      14,16,03,27 ; 15
        DB      15,17,04,28 ; 16
        DB      16,18,05,29 ; 17
        DB      17,19,06,30 ; 18
        DB      18,20,07,31 ; 19
        DB      19,21,08,32 ; 20
        DB      20,22,09,33 ; 21
        DB      21,23,10,34 ; 22
        DB      22,12,11,35 ; 23

        DB      35,25,12,36 ; 24
        DB      24,26,13,37 ; 25
        DB      25,27,14,38 ; 26
        DB      26,28,15,39 ; 27
        DB      27,29,16,40 ; 28
        DB      28,30,17,41 ; 29
        DB      29,31,18,42 ; 30
        DB      30,32,19,43 ; 31
        DB      31,33,20,44 ; 32
        DB      32,34,21,45 ; 33
        DB      33,35,22,46 ; 34
        DB      34,24,23,47 ; 35

        DB      47,37,24,48 ; 36
        DB      36,38,25,49 ; 37
        DB      37,39,26,50 ; 38
        DB      38,40,27,51 ; 39
        DB      39,41,28,52 ; 40
        DB      40,42,29,53 ; 41
        DB      41,43,30,54 ; 42
        DB      42,44,31,55 ; 43
        DB      43,45,32,56 ; 44
        DB      44,46,33,57 ; 45
        DB      45,47,34,58 ; 46
        DB      46,36,35,59 ; 47

        DB      59,49,36,60 ; 48
        DB      48,50,37,61 ; 49
        DB      49,51,38,62 ; 50
        DB      50,52,39,63 ; 51
        DB      51,53,40,64 ; 52
        DB      52,54,41,65 ; 53
        DB      53,55,42,66 ; 54
        DB      54,56,43,67 ; 55
        DB      55,57,44,68 ; 56
        DB      56,58,45,69 ; 57
        DB      57,59,46,70 ; 58
        DB      58,48,47,71 ; 59

        DB      71,61,48,72 ; 60
        DB      60,62,49,73 ; 61
        DB      61,63,50,74 ; 62
        DB      62,64,51,75 ; 63
        DB      63,65,52,76 ; 64
        DB      64,66,53,77 ; 65
        DB      65,67,54,78 ; 66
        DB      66,68,55,79 ; 67
        DB      67,69,56,80 ; 68
        DB      68,70,57,81 ; 69
        DB      69,71,58,82 ; 70
        DB      70,60,59,83 ; 71
;
        DB      83,73,60,00 ; 72
        DB      72,74,61,01 ; 73
        DB      73,75,62,02 ; 74
        DB      74,76,63,03 ; 75
        DB      75,77,64,04 ; 76
        DB      76,78,65,05 ; 77
        DB      77,79,66,06 ; 78
        DB      78,80,67,07 ; 79
        DB      79,81,68,08 ; 80
        DB      80,82,69,09 ; 81
        DB      81,83,70,10 ; 82
        DB      82,72,71,11 ; 83
;
SCREEN_FUNCTION_31:
        DB      0,9,0,11,7
;
;
;=====================================================
;
DSP_HAN_MSG_CODE_TABLE:
        DW      MCH_0,MCH_1,MCH_2,MCH_3,MCH_4
        DW      MCH_5,MCH_6,MCH_7,MCH_8,MCH_9
        DW      MCH_10,MCH_11,MCH_12,MCH_13,MCH_14
        DW      MCH_15,MCH_16,MCH_17,MCH_18,MCH_19
        DW      MCH_20,MCH_21,MCH_22,MCH_23,MCH_24
        DW      MCH_25,MCH_26,MCH_27,MCH_28,MCH_29
        DW      MCH_30,MCH_31,MCH_32,MCH_33,MCH_34
        DW      MCH_35,MCH_36,MCH_37,MCH_38,MCH_39
        DW      MCH_40,MCH_41,MCH_42,MCH_43,MCH_44
        DW      MCH_45,MCH_46,MCH_47,MCH_48,MCH_49
        DW      MCH_50,MCH_51,MCH_52,MCH_53,MCH_54
        DW      MCH_55,MCH_56,MCH_57,MCH_58,MCH_59
        DW      MCH_60,MCH_61,MCH_62,MCH_63,MCH_64
        DW      MCH_65,MCH_66,MCH_67,MCH_68,MCH_69
        DW      MCH_70,MCH_71,MCH_72,MCH_73,MCH_74
        DW      MCH_75,MCH_76,MCH_77,MCH_78,MCH_79
        DW      MCH_80,MCH_81,MCH_82,MCH_83,MCH_84
        DW      MCH_85,MCH_86,MCH_87,MCH_88,MCH_89
        DW      MCH_90,MCH_91,MCH_92,MCH_93,MCH_94
        DW      MCH_95,MCH_96,MCH_97,MCH_98,MCH_99

MCH_0:  DB      ' '
        DW      1100111010010001B,1010010011100101B     ; PART
        DB      0
MCH_1:  DB      ' '
        DW      1011011001110111B,1000101110100000B     ; TARE
        DB      0
MCH_2:  DB      ' '
        DW      1100111010010001B,1010000101110111B     ; NAME
        DB      0
MCH_3:  DB      ' '
        DW      1011010101110111B,1011100011110001B     ; ZERO
        DB      0
MCH_4:  DB      ' '
        DW      1100110101100101B,1100000001100000B     ; OFFSET
        DB      0
MCH_5:  DB      ' '
        DW      1010000101000000B,1001001101000000B     ; MENU
        DB      0
MCH_6:  DB      ' '
        DW      1010111110101001B,1011101010010111B,1001110010110111B
        DB      0
MCH_7:          ; PASS
        DW      1011100011110111B
        DB      ' '
        DW      1001110010110111B
        DB      0
MCH_8:          ; OVER
        DW      1010110001110111B
        DB      ' '
        DW      1101000001100101B
        DB      0
MCH_9:          ; UNDER
        DW      1101000001100000B
        DB      ' '
        DW      1101000001100101B
        DB      0
MCH_10: DB      ' '  ; PRINT
        DW      1011011110100101B,1010110111100000B
        DB      0
MCH_11: DB      ' '
        DW      1100110101110111B,1000101101000101B
        DB      0
MCH_12:
MCH_13:                         ; NEXT
        DB      ' '
        DW      1001010001100000B,1011011101110001B
        DB      0
MCH_14:                         ; PREV
        DB      ' '
        DW      1011011110100000B,1011100011100101B
        DB      0
MCH_15:             ; TOTAL
        DB      ' '
        DW      1011101110110011B,1000100110000000B
        DB      0
MCH_16:             ; CALIBRATION
        DB      ' '
        DW      1011101010010111B,1001110010110111B,1011100110100000B,1011100011110111B
        DB      0
MCH_17:                         ; EDIT
        DB      ' '
        DW      1010111010000000B,1011100011110111B
        DB      0
MCH_18:
        DW      1100111001100000B,1011101010000101B
        DW      1011101010010111B,1001110010110111B
        DB      0
MCH_19:         ;  COUNT
        DW      1010111010000000B,1001110010110111B
        DW      1011101110110011B,1000100110000000B
        DB      0
MCH_20:         ; WEIGHT
        DW      1011101010010111B,1001110010110111B
        DW      1011101110110011B,1000100110000000B
        DB      0
;
MCH_21:                 ; SET ITEM
        DB      ' '
        DW      1100111010010001B,1010000110100010B
        DB      ' '
        DW      1011011110110011B,1001110101100010B
        DB      ' ',0
MCH_22:                 ; DYNAMIC OFFSET
        DW      1001010110110111B,1010010110100000B
        DW      1011100011110111B,1010110001110111B
        DW      1010111010000000B,1000100110000000B
        DW      1010110001100101B
        DB      0
MCH_23:         ; NAME
        DW      1011100101000000B,1100111010010001B
        DW      1010000101110111B,1100001110110111B
        DB      0
;
MCH_24:         ; OVER
        DW      1010110001110111B,1101000001100101B
        DW      1011101010010111B,1001110010110111B
        DB      0
;
MCH_25:         ; UNDER
        DW      1101000001100000B,1101000001100101B
        DW      1011101010010111B,1001110010110111B
        DB      0
;
MCH_26:         ; TARE
        DW      1011011001110111B,1000101110100000B
        DW      1011101010010111B,1001110010110111B
        DB      0
;
MCH_27:         ; CANCEL
        DB      ' '
        DW      1100001011100000B,1010110110100000B
        DB      0
;
MCH_28:         ; FIRST
        DB      ' '
        DW      1100000110100000B,1000101110100000B
        DB      0
;
MCH_29:         ; WEIGHT
        DB      ' '
        DW      1011101010010111B,1001110010110111B
        DB      0
;
MCH_30:         ; DELETE
        DB      ' '
        DW      1010110110100000B,1000100011100000B
        DB      0
;
MCH_31: DB      '-O.L-',0
;
MCH_32: ;       SPEED
        DW      1010110110100010B,1001010110100000B
        DB      0
;
MCH_33:         ; 1. BASIC SCREEN
        DB      '1. '
        DW      1000101110100000B
        DB      ' '
        DW      1010010110100101B
        DB      ' '
        DW      1101000111000000B
        DB      ' '
        DW      1010000101100101B
        DB      0
MCH_34:         ; 2. LEVEL SCREEN
        DB      '2. '
        DW      1001110101000000B
        DB      ' '
        DW      1010010101001001B
        DB      ' '
        DW      1101000111000000B
        DB      ' '
        DW      1010000101100101B
        DB      0
MCH_35:         ; 3. X-BAR SCREEN
        DB      '3. ',7fh,' - '
        DW      1101000111000000B
        DB      ' '
        DW      1010000101100101B
        DB      0
MCH_36:         ; 7. SET OPTION
        DB      '7. '
        DW      1011010110110011B
        DB      ' '
        DW      1010110101100101B
        DB      ' '
        DW      1010110011101001B
        DB      ' '
        DW      1011100011110111B
        DB      0
MCH_37:         ; 5. SET ITEM
        DB      '5. '
        DW      1100111010010001B
        DB      ' '
        DW      1010000110100010B
        DB      ' '
        DW      1010110011101001B
        DB      ' '
        DW      1011100011110111B
        DB      0
MCH_38:         ; 4. HISTOGRAM
        DB      '4. '   ; 6
        DW      1011101110110011B
        DB      ' '
        DW      1000100110000000B
        DB      ' '
        DW      1101000111000000B
        DB      ' '
        DW      1010000101100101B
        DB      0
MCH_39:         ; 6. SET TIME
        DB      '6. '
        DW      1010111110100000B
        DB      ' '
        DW      1000100001100101B
        DB      ' '
        DW      1010110011101001B
        DB      ' '
        DW      1011100011110111B
        DB      0
MCH_40:         ; END
        DB      ' '
        DW      1011010111000101B,1001111001100000B
        DB      0
MCH_41:         ; 1. CALIBRATION
        DB      '1. '
        DW      1011101010010111B
        DB      ' '
        DW      1001110010110111B
        DB      ' '
        DW      1011100110100000B
        DB      ' '
        DW      1011100011110111B
        DB      0
MCH_42:         ; 2. SET UP
        DB      '2. '
        DW      1010111110100000B
        DB      ' '
        DW      1010111101100000B
        DB      ' '
        DW      1100100101010001B
        DB      ' '
        DW      1010110011101001B
        DB      ' '
        DW      1011100011110111B
        DB      0
MCH_43:         ; 3. TEST SYSTEM
        DB      '3. '
        DW      1010111110100000B
        DB      ' '
        DW      1010111101100000B
        DB      ' '
        DW      1100100101010001B
        DB      ' '
        DW      1100100101000000B
        DB      ' '
        DW      1010111101100000B
        DB      ' '
        DW      1100101101100000B
        DB      0
MCH_44:         ; MENU SELECT
        DB      ' '
        DW      1010000101000000B
        DB      ' '
        DW      1001001101000000B
        DB      ' '
        DW      1010110011100101B
        DB      ' '
        DW      1100100010000010B
        DB      ' '
        DB      0
MCH_45:
        DB      'ZERO TRK. SETUP',0
MCH_46:        ; SYSTEM TEST
        DB      ' '
        DW      1010111110100000B
        DB      ' '
        DW      1010111101100000B
        DB      ' '
        DW      1100100101010001B
        DB      ' '
        DW      1000100011110001B
        DB      ' '
        DW      1010110001100000B
        DB      ' '
        DB      0
MCH_47:        ; '3. A/D COUNT TEST'
        DB      '3. A/D '
        DW      1000100011110001B,1010110001100000B
        DB      0
MCH_48:        ;  '1. A/C RUN TEST'
        DB     '1. A/C '
        DW      1001010110110111B,1011100001100010B,1000100011110001B,1010110001100000B
        DB      0
MCH_49:        ;  '4. KEY TEST'
        DB      '4. '
        DW      1011100001100000B,1100110001100101B,1000100011110001B,1010110001100000B
        DB      0
MCH_50:        ; '5. ZERO TRK. TEST'
        DB      '5. '
        DW      1011010101110111B,1011100011110001B,1000100011110001B,1010110001100000B
        DB      0
MCH_51:
        DB     'FEED-BACK',0
;
        DB      ' '
        DW      1000101011000000B,1101000111000101B
        DB      0
MCH_52:
;        DB     'METAL ',0
        DW      1000101101110001B
        DB      ' '
        DW      1010110110100010B
        DB      00
MCH_53:
;        DB     'DOUBLE',0
        DW      1011011110100000B
        DB      ' '
        DW      1011101010010111B
        DB      0
MCH_54:        ; CONTINE N.G.
;        DB     'C-N.G.',0  ; VER 3.20D
        DW      1011010101100101B
        DB      ' '
        DW      1010110110100010B
        DB      0
MCH_55:       ; 'CANCEL
        DB     ' '
        DW      1100001011100000B,1010110110100000B
        DB      0
MCH_56:
;        DB     'F17 END OF WEIGHING PERIOD 2',0
        DB     'F17 '
        DW      1100110001100101B,1011100011110111B
        DW      1010111110100000B,1000100001100101B
        DB      ' 2'
        DB      0
MCH_57:
;        DB     'F18 WEIGHING PERIOD 2',0
        DB     'F18 '
        DW      1100110001100101B,1011100011110111B
        DW      1000101010000000B,1000100001100101B
        DB      ' 2'
        DB      0
MCH_58:        ; MCH_165
;        DB     'F16 ZERO PERIOD',0
        DB      'F16 '
        DW      1011010101110111B,1011100011110001B
        DW      1010111110100000B,1000100001100101B
        DB      0
MCH_59:        ;  SET UP SYSTEM
        DB      ' '
        DW      1010111110100000B
        DB      ' '
        DW      1010111101100000B
        DB      ' '
        DW      1100100101010001B
        DB      ' '
        DW      1010110011101001B
        DB      ' '
        DW      1011100011110111B
        DB      ' '
        DB      0
MCH_60:        ; F01 DECIMAL POINT
        DB      'F01 '
        DW      1010110110100000B,1010111010000000B,1011100011110001B
        DB      0
MCH_61:        ; F02 SET UNIT
        DB      'F02 '
        DW      1001010001100101B,1011011011100000B,1000100110000000B
        DB      0
MCH_62:        ; F11 ADJUST STABLITY
        DB      'F11 '
        DW      1011010001100101B,1011100011110111B
        DW      1000100001110001B,1011101110100000B
        DB      0
MCH_63:        ; F12 Z. SENSIBILITY
        DB      'F12 '
        DW      1011010101110111B,1011100011110001B
        DW      1000100001110001B,1011101110100000B
        DB      0
MCH_64:        ; F13 FORCED Z. RANGE
        DB      'F13 '
        DW      1011010101110111B,1011100011110001B
        DW      1010010110100000B,1011100011110111B
        DB      0
MCH_65:
        DB      'F14 '
        DW      1100111110101001B,1100100011100000B
        DB      0
MCH_66:         ; 'F15 END OF WEIGHING PERIOD 1'
        DB     'F15 '
        DW      1100110001100101B,1011100011110111B
        DW      1010111110100000B,1000100001100101B
        DB      ' 1'
        DB      0
MCH_67:        ; REJECT DELAY
        DW      1010110011100101B,1010010101101001B
        DW      1011101110100000B,1011010101100101B
        DW      1010111110100000B,1000100001100101B
        DB      0
MCH_68:        ; REJECT DURATION
        DW      1010110011100101B,1010010101101001B
        DW      1000101010000000B,1001010110110111B
        DW      1010111110100000B,1000100001100101B
        DB      0
MCH_69:        ; F05 CONTINUOUS N.G
        DB     'F05 '
        DW      1011010101100101B,1010110110100010B
        DW      1010011010001001B,1001110010110111B
        DB      0
MCH_70:        ; F06 DISPLAY HOLD TIME
        DB     'F06 '
        DW      1011101010010111B,1001110010110111B
        DW      1101000110101001B,1001011101100000B
        DW      1010111110100000B,1000100001100101B
        DB     0
MCH_71:        ; F04 ON/OFF WHEN START
        DB     'F04 '
        DW      1011100011100101B,1011011010100101B
        DW      1011011110100101B,1011011110110011B,1010111110100000B
        DW      1000101010000000B,1001010110110111B
        DB      0
MCH_72:        ; 'F16 WEIGHING PERIOD 1'
        DB     'F16 '
        DW      1100110001100101B,1011100011110111B
        DW      1000101010000000B,1000100001100101B
        DB      ' 1'
        DB      0
MCH_73:         ; 'F19 REMOTE CONTROL MODE
        DB     'F19 '
        DW      1011011010100101B,1000100101100010B
        DW      1011100101000001B,1011010011100001B
        DW      1010000110100001B,1001011101100001B
        DB      0
MCH_74:        ; SET DATE/TIME
        DB     ' '
        DW      1001000001101001B,1011110001100000B
        DB      '/'
        DW      1010111110100000B,1000100001100101B
        DB      ' '
        DW      1010010101100101B,1000100101110111B
        DB      ' ',0
MCH_75:        ; CURRENT DATE
        DB     ' '
        DW      1101000101100101B,1011100010000000B,1001000001101001B,1011110001100000B
        DW      ':'
        DB      0
MCH_76:        ; NEW DATE
        DB     ' '
        DW      1010010101100101B,1000100101110111B,1001000001101001B,1011110001100000B
        DW      ':'
        DB      0
MCH_77:        ; NOW TIME
        DB     ' '
        DW      1101000101100101B,1011100010000000B,1010111110100000B,1000100001100101B
        DW      ':'
        DB      0
MCH_78:        ; NEW TIME
        DB     ' '
        DW      1101000101100101B,1011100010000000B,1010111110100000B,1000100001100101B
        DW      ':'
        DB      0
MCH_79:        ; '   YY/MM/DD'
        DB     ' '
        DW      1001000101100101B
        DB      ','
        DW      1011011010101001B
        DB      ','
        DW      1011011110101001B
        DB      0
MCH_80:        ; '   HH/MM/SS'
        DB     ' '
        DW      1010111110100000B
        DB      ','
        DW      1010011010000101B
        DB      ','
        DW      1100000110100000B
        DB      0
MCH_81:        ;MCH_190 SPAN CONSTANTS
        DB     ' '
        DW      1010111101100000B,1100110001100101B,1010110001110111B,1010111010000000B
        DB      0
MCH_82: ;      'F07 ID. NUMBER SET'     VER 3.01
        DB     'F07 '
        DW      1011100001110111B,1010011110100000B
        DW      1010010011100101B,1101000110100000B
        DW      1010110011101001B,1011100011110111B
        DB     0
MCH_83:       ; 'ZERO VALUE'
        DB      ' '
        DW      1011010101110111B,1011100011110001B,1000100001110100B
        DB      0
MCH_84:
;        DB     'STOP OPERATION ',0
        DB     ' '
        DW      1010110011100101B,1100100010000010B,1101000001100000B,1010000101100101B
        DB      ' '
        DW      1011100001100010B,1011010011110011B,1011100011110111B,1011101110100000B
        DB      ' '
        DW      1001011001010011B,1001001110100000B,1001010001100000B
        DB      ' ',0
MCH_85:       ; MCH_194
        DB     ' '
        DW      1010110110100000B,1010111010000000B,1011100011110001B
        DB      0
MCH_86:
;        DB     ' SET OPTION ',0
        DB      ' '
        DW      1011010110110011B
        DW      1010110101100101B
        DW      1010110011101001B
        DW      1011100011110111B
        DB      ' '
        DB      0
MCH_87:
;        DB     '  INPUT NAME  ',0
        DB      ' '
        DW      1011100101000000B,1100111010010001B,1010000101110111B
        DB      ' '
        DW      1011011110110011B,1001110101100010B
        DB      ' ',0
MCH_88:
;        DB     'PART NAME',0
        DW      1011100101000000B,1100111010010001B,1010000101110111B
        DB      0
MCH_89: ; ENGLISH
        DB     ' '
        DW      1011010101110111B,1010001010000101B
        DB      0
MCH_90: ; KOREAN
        DB     ' '
        DW      1101000001100101B,1000101101101001B
        DB      0
MCH_91:
        DB     'F03 KOR/ENG',0
MCH_92: ;DB     'Port 1',0
        DW      1100110110100000B,1100101101100000B
        DB      '1',0
MCH_93: ;DB     'Port 2',0
        DW      1100110110100000B,1100101101100000B
        DB      '2',0
MCH_94:
        DW      1100100110110111B
        DW      1010111110100101B
        DW      1010110110100010B
        DW      1001010110100000B
        DB      0
MCH_95:
;        DB     'PARITY',0
        DW      1100110010000001B
        DW      1001111110100001B
        DW      1100101110100001B
        DB      0
;
MCH_96: ;DB      ' UMJERL',0
        DB      ' '
        DW      1011011101110001B,1011100011101001B
        DB      0
MCH_97: DB      ' RESET',0
MCH_98:
MCH_99:
        DB      0
;
;
DSP_ENGLISH_MSG_CODE_TABLE:
        DW      MCE_0,MCE_1,MCE_2,MCE_3,MCE_4
        DW      MCE_5,MCE_6,MCE_7,MCE_8,MCE_9
        DW      MCE_10,MCE_11,MCE_12,MCE_13,MCE_14
        DW      MCE_15,MCE_16,MCE_17,MCE_18,MCE_19
        DW      MCE_20,MCE_21,MCE_22,MCE_23,MCE_24
        DW      MCE_25,MCE_26,MCE_27,MCE_28,MCE_29
        DW      MCE_30,MCE_31,MCE_32,MCE_33,MCE_34
        DW      MCE_35,MCE_36,MCE_37,MCE_38,MCE_39
        DW      MCE_40,MCE_41,MCE_42,MCE_43,MCE_44
        DW      MCE_45,MCE_46,MCE_47,MCE_48,MCE_49
        DW      MCE_50,MCE_51,MCE_52,MCE_53,MCE_54
        DW      MCE_55,MCE_56,MCE_57,MCE_58,MCE_59
        DW      MCE_60,MCE_61,MCE_62,MCE_63,MCE_64
        DW      MCE_65,MCE_66,MCE_67,MCE_68,MCE_69
        DW      MCE_70,MCE_71,MCE_72,MCE_73,MCE_74
        DW      MCE_75,MCE_76,MCE_77,MCE_78,MCE_79
        DW      MCE_80,MCE_81,MCE_82,MCE_83,MCE_84
        DW      MCE_85,MCE_86,MCE_87,MCE_88,MCE_89
        DW      MCE_90,MCE_91,MCE_92,MCE_93,MCE_94
        DW      MCE_95,MCE_96,MCE_97,MCE_98,MCE_99
;
MCE_0:  DB      ' NO.',0        ; '0' IS END CODE
MCE_1:  DB      ' TARE ',0
MCE_2:  DB      ' NAME',0
MCE_3:  DB      '  ZERO ',0
MCE_4:  DB      ' OFFSET',0
MCE_5:  DB      '  MENU ',0
MCE_6:  DB      ' NET',0
MCE_7:  DB      ' PASS ',0
MCE_8:  DB      ' OVER ',0
MCE_9:  DB      'UNDER',0
MCE_10: DB      ' PRINT',0
MCE_11: DB      ' AVG.',0
MCE_12: ;DB      ' RATIO',0
MCE_13: DB      '  NEXT',0
MCE_14: DB      '  PREV',0
MCE_15: DB      ' TOTAL',0
MCE_16: DB      ' CALIBRATION',0
MCE_17: DB      '  EDIT',0
MCE_18: DB      ' PASS',0
MCE_19: DB      ' COUNT',0
MCE_20: DB      ' WEIGHT',0
MCE_21: DB      '  SET ITEM  ',0
MCE_22: DB      ' DYNAMIC OFFSET',0     ; VER 3.05
MCE_23: DB      ' NAME',0
MCE_24: DB      ' OVER ',0
MCE_25: DB      ' UNDER',0
MCE_26: DB      ' TARE ',0
MCE_27: DB      ' CANCEL',0
MCE_28: DB      ' FIRST',0
MCE_29: DB      ' WEIGHT',0
MCE_30: DB      ' DELETE',0
MCE_31: DB      ' -O.L-',0
MCE_32: DB      'SPEED',0
MCE_33: DB      '1. BASIC SCREEN',0
MCE_34: DB      '2. LEVEL SCREEN',0
MCE_35: DB      '3. X-BAR SCREEN',0
MCE_36: DB      '7. SET OPTION',0
MCE_37: DB      '5. SET ITEM',0
MCE_38: DB      '4. HISTOGRAM',0
MCE_39: DB      '6. SET TIME',0
MCE_40: DB      '  END',0
MCE_41: DB      '1. CALIBRATION',0
MCE_42: DB      '2. SET UP',0
MCE_43: DB      '3. TEST SYSTEM',0
MCE_44: DB      '  MENU SELECT  ',0
MCE_45: DB      'ZERO TRK. SETUP',0
MCE_46: DB     '  SYSTEM TEST  ',0
MCE_47: DB     '3. A/D COUNT TEST',0
MCE_48: DB     '1. A/C RUN TEST',0
MCE_49: DB     '4. KEY TEST',0
MCE_50: DB     '5. ZERO TRK. TEST',0   ; VER 3.00
MCE_51: DB     'FEED-BACK',0
MCE_52: DB     'METAL ',0
MCE_53: DB     'DOUBLE',0
MCE_54: DB     'C-N.G.',0  ; VER 3.20D
MCE_55: DB     'CANCEL',0
MCE_56: DB     'F17 END OF WEIGHING PERIOD 2',0
MCE_57: DB     'F18 WEIGHING PERIOD 2',0
MCE_58: DB     'F16 ZERO PERIOD',0
MCE_59: DB     '   SET UP SYSTEM   ',0
MCE_60: DB     'F01 DECIMAL POINT',0
MCE_61: DB     'F02 SET UNIT',0
MCE_62: DB     'F11 DISPLAY STABLITY',0
MCE_63: DB     'F12 Z. SENSIBILITY',0  ; VER 2.20
MCE_64: DB     'F13 FORCED Z. RANGE',0 ; VER 2.20
MCE_65: DB     'F14 NOISE FILTER',0
MCE_66: DB     'F15 END OF WEIGHING PERIOD 1',0
MCE_67: DB     'REJECT DELAY',0
MCE_68: DB     'REJECT DURATION',0
MCE_69: DB     'F05 CONTINUOUS N.G',0
MCE_70: DB     'F06 DISPLAY HOLD TIME',0  ; VER 2.20
MCE_71: DB     'F04 ON/OFF WHEN START',0
MCE_72: DB     'F16 WEIGHING PERIOD 1',0
MCE_73: DB     'F19 REMOTE CONTROL MODE',0
MCE_74: DB     '  SET DATE/TIME  ',0
MCE_75: DB     'CURRENT DATE',0
MCE_76: DB     'NEW DATE',0
MCE_77: DB     'NOW TIME',0
MCE_78: DB     'NEW TIME',0
MCE_79: DB     '   YY/MM/DD',0
MCE_80: DB     '   HH/MM/SS',0
MCE_81: DB     'SPAN CONSTANTS',0
MCE_82: DB     'F07 ID.NUMBER SET',0   ;  VER 3.01
MCE_83: DB     'ZERO VALUE',0
MCE_84: DB     'STOP OPERATION ',0
MCE_85: DB     'PRIME POINT',0
MCE_86: DB     '  SET OPTION  ',0
MCE_87: DB     ' INPUT NAME ',0
MCE_88: DB     'PART NAME',0
MCE_89: DB     'ENGLISH',0
;
MCE_90: DB     ' KOREAN',0  ; VER 3.00
;       DB     ' CHINESE',0
;
MCE_91: DB     'F03 KOR/ENG',0
MCE_92: DB     'Port 1',0     ; 'NO 1',0
MCE_93: DB     'Port 2',0     ; 'NO 2',0
MCE_94: DB     'BAUD RATE',0
MCE_95: DB     'PARITY',0
;
MCE_96:  ;DB      ' UMJERL',0
        DB      'SYLLABLE'
        DB      0
MCE_97:  DB      ' RESET',0
MCE_98:
MCE_99:
        DB      0
;
;
;=====================================================
DSP_HAN_MSG_HELP_TABLE:
        DW      MHH_0,MHH_1,MHH_2
        DW      MHH_3,MHH_4,MHH_5,MHH_6
        DW      MHH_7,MHH_8,MHH_9,MHH_10
        DW      MHH_11,MHH_12,MHH_13,MHH_14
        DW      MHH_15,MHH_16,MHH_17,MHH_18
        DW      MHH_19,MHH_20
        DW      MHH_21,MHH_22
;
MHH_0:
MHH_1:  DB      2       ; SIZE
        DW      1010111010000000B,1011100011110111B
        DW      1011011101100101B
        DB      ' ENTER '
        DW      1001111101101001B
        DB      ' '
        DW      1001001010000000B,1001111101100000B
        DW      1010110101000000B,1011011001100000B
        DB      0
MHH_2:  DB      2       ; SIZE
        DW      1010111010010101B,1011100001100000B
        DB      ' '
        DW      1011011110110011B,1001110101100010B
        DW      1101001010000000B
        DB      ' '
        DB      'ENTER'
        DW      1001111101101001B
        DB      ' '
        DW      1001001010000000B,1001111101100000B
        DW      1010110101000000B,1011011001100000B
        DB      0
MHH_3:  DB      1       ; SIZE
        DB      '  0:0  1:0.0  2:0.00  3:0.000  ',0
MHH_4:  DB      1       ; SIZE
        DB      ' 0:g  1:kg  2:oz  3:lb ',0
MHH_5:  DB      2       ; SIZE
        DB      ' 0:'
        DW      1011100011100010B,1011011101110001B
        DB      ' 1:'
        DW      1010010110100000B,1100100110110111B
        DB      ' 2:'
        DW      1100011101110001B
        DB      ' ',0
MHH_6:  DB      2       ; SIZE
        DB      ' '
        DW      1000100001110111B,1011100101000000B
        DB      ' '
        DW      1011010101110111B,1011100011110001B
        DW      1000100001110100B
        DB      ' '
        DW      1011011110110011B,1001110101100010B
        DB      ' ',0
MHH_7:  DB      1       ; SIZE
        DB      ' 1 Count=1/120sec ' ; VER 3.01
        DB      ' ',0
MHH_8:
        DB      1       ; SIZE
        DB      ' 1 Count=0.1sec '  ; VER 3.00
        DB      ' ',0
MHH_9:
        DB      2       ; SIZE
        DB      ' 0: '
        DW      1011100011110111B,1011101110100000B
        DB      '  1: '
        DW      1000101010000000B,1001010110110111B
        DB      ' ',0
MHH_10:
        DB      1       ; SIZE
        DB      ' 0:9600 1:4800 2:2400 3:1200 4:600'
        DB      ' ',0
;
MHH_11:         ; SETUP RANGE ERROR
        DB      2       ; SIZE
        DW      1011101010000000B,1011011110000000B
        DB      ')'
        DW      1011011110110011B,1001110101100010B
        DB      ' '
        DW      1101000011100000B,1011011001110111B
        DB      ' '
        DW      1010010011110001B,1011011011100000B,1000100001100000B
        DB      ' '
        DW      1011010001100000B,1001001110110011B
        DW      1001001110100000B,1001010001100000B
        DB      ' ',0
;
MHH_12:
        DB      2
        DB      20H,27H,'C',27H,20H
        DW      1011011110110011B,1001110101100010B,1101001010000000B
        DB      ' ENTER '
        DB      0
;
MHH_13:
        DB      2       ; SIZE
        DB      '1:'
        DW      1011010011110100B,1011011101110001B
        DB      ' 2:'
        DW      1011100011100010B,1011011101110001B
        DB      ' 3:'
        DW      1010010110100000B,1100100110110111B
        DB      ' 4:'
        DW      1100011101110001B
        DB      0
;
MHH_14:
        DB      2
        DW      1101000001110111B,1010000110100010B
        DB      ' '
        DW      1010110011100101B,1100100010000010B
        DW      1101001010000000B
        DB      ' '
        DB      'ENTER'
        DW      1001111101101001B
        DB      ' '
        DW      1001001010000000B,1001111101100000B
        DW      1010110101000000B,1011011001100000B
        DB      0
;
MHH_15:
        DB      2
        DB      ' 0 - 4 '
        DB      0
;
MHH_16:         ; VER 3.00
        DB      1       ; SIZE
        DB      ' 0: KOREAN'
        DB      ' 1: ENGLISH '
        DB      0
MHH_17:
        DB      1       ; SIZE
        DB      ' 0: NONE'
        DB      ' 1: ODD'
        DB      ' 2: EVEN '
        DB      0
MHH_18:
        DB      1
        DB      ' 0: LEVEL  1:TOGGLE '
        DB      0
MHH_19:
        DB      2
        DB      ' 0 - 99 '
        DB      0
MHH_20:
        DB      2
        DB      ' 1 - 32 '
        DB      0
MHH_21:         ; VER 3.00
        DB      2       ; SIZE
        DB      ' 1 Count=0.1sec'       ; VER 3.20D
        DB      ' ',0
;
MHH_22:         ; VER 3.00
        DB      2       ; SPEED 1 = LOW, 2 = HIGH
        DB      ' 1 = '
        DW      1011100011100000B,1010110110100010B
        DB      ', 2 = '
        DW      1000100110100000B,1010110110100010B
        DB      ' ',0
;
DSP_ENGLISH_MSG_HELP_TABLE:
        DW      MHE_0, MHE_1, MHE_2
        DW      MHE_3, MHE_4, MHE_5, MHE_6
        DW      MHE_7, MHE_8, MHE_9, MHE_10
        DW      MHE_11,MHE_12,MHE_13,MHE_14
        DW      MHE_15,MHE_16,MHE_17,MHE_18
        DW      MHE_19,MHE_20
        DW      MHE_21,MHE_22
MHE_0:
MHE_1:  DB      1       ; SIZE
        DB      ' PRESS ENTER AND INPUT NAME '
        DB      0
MHE_2:  DB      1       ; SIZE
        DB      ' EDIT THE VALUE, PRESS ENTER '
        DB      0
MHE_3:  DB      1       ; SIZE
        DB      '  0:0  1:0.0  2:0.00  3:0.000  ',0
MHE_4:  DB      1       ; SIZE
        DB      ' 0:g  1:kg  2:oz  3:lb ',0
MHE_5:  DB      1       ; SIZE
        DB      ' 0: SMALL'
        DB      ' 1: MIDIUM'
        DB      ' 2: LARGE '
        DB      0
MHE_6:  DB      1       ; SIZE
        DB      ' FORCED ZERO RANGE SET '
        DB      0
MHE_7:  DB      1       ; SIZE
        DB      ' 1 Count=1/120sec ' ; VER 3.01
        DB      ' ',0
MHE_8:
        DB      1       ; SIZE
        DB      ' 1 Count=0.1sec '  ; VER 3.20D
        DB      ' ',0
MHE_9:
        DB      1       ; SIZE
        DB      ' 0: OFF'
        DB      ' 1: ON '
        DB      ' ',0
MHE_10:
        DB      1       ; SIZE
        DB      ' 0:9600 1:4800 2:2400 3:1200 4:600 '
        DB      ' ',0
;
MHE_11:         ; SETUP RANGE ERROR
        DB      1       ; SIZE
        DB      ' SORRY, THE VALUE IS OUT OF RANGE  ',0
;
MHE_12:
        DB      1
        DB      ' PRESS C, AND THEN ENTER '
        DB      0
;
MHE_13:
        DB      1       ; SIZE
        DB      ' 1: NONE'
        DB      ' 2: SMALL'
        DB      ' 3: MEDIUM'
        DB      ' 4: LARGE '
        DB      0
;
MHE_14:
        DB      1
        DB      ' SELECT THE ITEM, PRESS ENTER '
        DB      0
;
MHE_15:
        DB      2
        DB      ' 0 - 4 '
        DB      0
;
MHE_16:         ; VER 3.00
        DB      1       ; SIZE
        DB      ' 0: KOREAN'
        DB      ' 1: ENGLISH '
        DB      0
MHE_17:
        DB      1       ; SIZE
        DB      ' 0: NONE'
        DB      ' 1: ODD'
        DB      ' 2: EVEN '
        DB      0
MHE_18:
        DB      1
        DB      ' 0: LEVEL  1:TOGGLE '
        DB      0
MHE_19:
        DB      1
        DB      ' 0 - 99 '
        DB      0
MHE_20:
        DB      1
        DB      ' 1 - 32 '
        DB      0
MHE_21:         ; VER 3.00
        DB      2       ; SIZE
        DB      ' 1 Count=0.1sec'       ; VER 3.20d
        DB      ' ',0
MHE_22:
        DB      1
        DB      ' 1 = LOW SPEED, 2 = HIGH SPEED '
        DB      0
;=====================================================
DISPLAY_SCREEN_ERROR:
        MOV     A,#01H          ; BASIC SCREEN NUMBER
        MOV     R0,#SCREEN_MODE_BUF
        MOV     @R0,A
        MOVX    @R0,A
;
DISPLAY_SCREEN:
        CALL    LCD_CLEAR_1     ; LCD SCREEN ALL CLEAR
        CALL    LCD_CLEAR_3
;
DISPLAY_SCREEN_NC:      ; VER 110_2
;        CLR     ENGLISH_FLAG
;        MOV     DPTR, #HAN_ENG_VALUE
;        MOVX    A,@DPTR
;        JZ      DISPLAY_SCREEN_NC_TEMP
        SETB    ENGLISH_FLAG
DISPLAY_SCREEN_NC_TEMP:
        CALL    LCD_CLEAR_2
        CLR     CLEAR_FLAG
        MOV     HOLD_TIMER,#00H
        CLR     HOLD_ON
;
        MOV     A,SCREEN_MODE_BUF
        CJNE    A,#MAX_SCREEN,$+3
        JNC     DISPLAY_SCREEN_ERROR
        JZ      DISPLAY_SCREEN_ERROR
;
        MOV     DPH,#HIGH POSITION_BACK_UP_BUF
        MOV     A,SCREEN_MODE_BUF
        MOV     DPL,A
        MOVX    A,@DPTR
        MOV     POSITION_BUF,A
        MOV     DPTR,#SCREEN_VALUE_TABLE
        MOV     A,SCREEN_MODE_BUF
        DEC     A
        CALL    TABLE_TO_DPTR_LOAD
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,POSITION_BUF,$+5
        JZ      DISPLAY_SCREEN_INI
        JNC     DISPLAY_SCREEN_INI
        MOV     POSITION_BUF,#00H
DISPLAY_SCREEN_INI:
        CLR     EDIT_FLAG
;
        MOV     A,SCREEN_MODE_BUF
        CJNE    A,#4,$+3
        JC      DISPLAY_SCREEN_00
        CJNE    A,#06,$+3
        JC      DISPLAY_SCREEN_0
        CJNE    A,#09,$+3
        JNC     DISPLAY_SCREEN_0
;
DISPLAY_SCREEN_00:
        MOV     R0,#SCREEN_MODE_BUF
        MOVX    @R0,A
;
DISPLAY_SCREEN_0:
        DEC     A
        ADD     A,ACC
        MOV     B,A
        MOV     DPTR,#DISPLAY_SCREEN_TABLE
;
        MOVC    A,@A+DPTR
        XCH     A,B
        INC     A
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,B
;
DISPLAY_SCREEN_LOOP:
        CLR     A
        MOVC    A,@A+DPTR
        JNZ     $+3
        RET
;
        CALL    DISPLAY_SCREEN_BRANCH
;
        INC     DPTR
        JMP     DISPLAY_SCREEN_LOOP
;
;
DISPLAY_SCREEN_BRANCH:
        INC     DPTR
       %PUSH_DPTR
;
        DEC     A
        ANL     A,#07H
        CALL    BRANCH_JMP      ; VER 3.10
;
        LJMP    SCREEN_LINE     ; 1 = OUT LINE DWG.
        LJMP    SCREEN_ASCII_2  ; 2 = SIZE 2  ASCII CODE CHR. DISPLAY
        LJMP    SCREEN_ASCII_1  ; 3 = SIZE 1  ASCII CODE CHR. DISPLAY
        LJMP    SCREEN_MSG_2    ; 4 = SIZE 2   MSG. CODE CHR. DISPLAY
        LJMP    SCREEN_MSG_1    ; 5 = SIZE 1   MSG. CODE CHR. DISPLAY
        LJMP    SCREEN_MARK     ; 6 = REVESE BLOCK SET.    SCREEN 2
        LJMP    SCREEN_CALL     ; 7 = SERVICE ROUTINE CALL
        LJMP    DISPLAY_SCREEN_BRANCH_RET
;
DISPLAY_SCREEN_BRANCH_RET:
       %POP_DPTR
        RET
;
SCREEN_LINE:
       %POP_DPTR
        MOV     LV_OFFSET_H,#HIGH CURSOR_START_1        ; 3
        JMP     LINE_TABLE
;
;
SCREEN_ASCII_2:
       %POP_DPTR
        JMP     DSP_ASCII
;
;
SCREEN_ASCII_1:
       %POP_DPTR
        JMP     DSP_ASCII1
;
;
SCREEN_MSG_2:
       %POP_DPTR
        JB      ENGLISH_FLAG, SCREEN_MSG_ENGLISH
        JMP     DSP_MSG_CODE_2
SCREEN_MSG_ENGLISH:
        JMP     DSP_MSG_CODE_1
;
;
SCREEN_MSG_1:
       %POP_DPTR
        JMP     DSP_MSG_CODE_1
;
;
SCREEN_MARK:
       %POP_DPTR
SCREEN_MARK_0:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,SCREEN_MARK_2
        RET
;
SCREEN_MARK_2:
        CALL    SCREEN_BLOCK_MARK
;
        JMP     SCREEN_MARK_0
;
SCREEN_BLOCK_CLEAR:
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        ADD     A,#HIGH CURSOR_START_2
        MOV     R3,A            ; POSITION LOAD
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
        INC     DPTR            ; SIZE LOAD
        CLR     A
        MOVC    A,@A+DPTR       ; X SIZE (BYTE)
        MOV     R15,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        MOV     R16,A
;
        INC     DPTR
       %PUSH_DPTR
;
        MOV     B,#00
        CALL    GRA_DP_DUMMY
       %POP_DPTR
        RET
;
;
SCREEN_BLOCK_MARK:
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        ADD     A,#HIGH CURSOR_START_2
        MOV     R3,A            ; POSITION LOAD
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
        INC     DPTR            ; SIZE LOAD
        CLR     A
        MOVC    A,@A+DPTR       ; X SIZE (BYTE)
        MOV     R15,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        MOV     R16,A
;
        INC     DPTR
       %PUSH_DPTR
;
        MOV     B,#0FFH
        CALL    GRA_DP_DUMMY
       %POP_DPTR
        RET
;
;
SCREEN_BLOCK_CLEAR_216:
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        ADD     A,#HIGH CURSOR_START_2
        MOV     R3,A            ; POSITION LOAD
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
       %SET_R15_R16(02,16)
        MOV     B,#00
        JMP     GRA_DP_DUMMY
;
;
SCREEN_BLOCK_MARK_216:
        CLR     A
        MOVC    A,@A+DPTR       ; Y SIZE (LINE)
        ADD     A,#HIGH CURSOR_START_2
        MOV     R3,A            ; POSITION LOAD
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
;
       %SET_R15_R16(02,16)
        MOV     B,#0FFH
        JMP     GRA_DP_DUMMY
;
;
SCREEN_CALL:
       %POP_DPTR
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,SCREEN_CALL_2
        RET
;
SCREEN_CALL_2:
        MOV     B,A                     ; CALL SERVICE ADDRESS LOAD
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
;
        INC     DPTR                    ; TABLE ADDRESS SAVE TO STACK
       %PUSH_DPTR
;
        MOV     DPTR,#SCREEN_CALL       ; RETURN ADDRESS SAVE TO STACK
       %PUSH_DPTR
;
        PUSH    ACC
        PUSH    B                       ; CALL ADDRESS SAVE TO STACK
        RET
;
;

;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
DSP_ICON_ALL:
        CALL    DSP_ICON_OPR
        CALL    DSP_ICON_HOLD
        CALL    DSP_ICON_METAL
        CALL    DSP_ICON_PRT
        CALL    DSP_ICON_TX
        CALL    DSP_ICON_RX
        CALL    DSP_ICON_ZERO
        CALL    DSP_ICON_STABLE
        CALL    DSP_ICON_GROSS
        JMP     DSP_ICON_NET
;
DSP_ICON_ENABLE_CK:
        MOV     DPTR,#DSP_ICON_TABLE
        JMP     DSP_ENABLE_CK
;
DSP_ICON_TABLE:
        DB      01,02,03,06,07,08    ; SCREEN NUMBER
        DB      20              ; VER 2.20
        DB      0FFH            ; END CODE
;
DSP_ICON_OPR:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*10
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     OPERATE_FLAG,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_OPR
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_HOLD:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*30
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     HOLD_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_HOLD
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_METAL:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*130       ;50
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     METAL_DETECT_FLAG,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_METAL
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_PRT:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*150       ;70
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     PRT_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_PRT
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_CLEAR:
        MOV     DPTR,#IMAGE_ICON_CLEAR
;
DSP_ICON_OUT:
;
       %SET_R15_R16(02,16)
        JMP     GRA_DP
;
;
DSP_ICON_TX:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*90
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     COMM_TX_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_TX
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_RX:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*110
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     COMM_RX_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_RX
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_ZERO:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*50        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     ZERO_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_ZERO
        JMP     DSP_ICON_OUT
;
DSP_ICON_STABLE:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*70        ;150
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     STEADY_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_STABLE
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_GROSS:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*170
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     GROSS_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_GROSS
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_NET:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*190
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JNB     NET_ON,DSP_ICON_CLEAR
        MOV     DPTR,#IMAGE_ICON_NET
        JMP     DSP_ICON_OUT
;
;
DSP_ICON_ZTRK_C:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*190        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        MOV     DPTR,#IMAGE_ICON_ZTRK_C
        JMP     DSP_ICON_OUT
;
DSP_ICON_ZTRK_P:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*190        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        MOV     DPTR,#IMAGE_ICON_ZTRK_P
        JMP     DSP_ICON_OUT
;
DSP_ICON_ZTRK_M:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*190        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        MOV     DPTR,#IMAGE_ICON_ZTRK_M
        JMP     DSP_ICON_OUT
;
DSP_ICON_ZTRK_OFF:
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*190        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
;
        JMP     DSP_ICON_CLEAR
;
DSP_ICON_ZERO_ON:       ; VER 1.04
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*50        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
        MOV     DPTR,#IMAGE_ICON_ZERO
        JMP     DSP_ICON_OUT
;
DSP_ICON_ZERO_OFF:       ; VER 1.04
        CALL    DSP_ICON_ENABLE_CK
        MOV     DPTR,#HSIZE_1*50        ;130
        MOV     R3,DPH          ; HIGH POSITION
        MOV     R4,DPL          ; LOW POSITION
        JMP     DSP_ICON_CLEAR
;
IMAGE_ICON_OPR:
        DB      00000111B;11100000B
        DB      00011000B;01111000B
        DB      00100000B;00111100B
        DB      01110000B;00111010B
        DB      01111000B;01110010B
        DB      11111100B;01100001B
        DB      11001110B;01000001B
        DB      10000001B;10000001B
        DB      10000001B;10000001B
        DB      10000010B;01110011B
        DB      10000110B;00111111B
        DB      01001110B;00011110B
        DB      01011100B;00001110B
        DB      00111100B;00000100B
        DB      00011110B;00011000B
        DB      00000111B;11100000B
;
        DB      11100000B
        DB      01111000B
        DB      00111100B
        DB      00111010B
        DB      01110010B
        DB      01100001B
        DB      01000001B
        DB      10000001B
        DB      10000001B
        DB      01110011B
        DB      00111111B
        DB      00011110B
        DB      00001110B
        DB      00000100B
        DB      00011000B
        DB      11100000B
;
;
IMAGE_ICON_HOLD:
        DB      00000000B
        DB      01111000B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      00111111B
        DB      00111111B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      00110000B
        DB      01111000B
        DB      00000000B
;
        DB      00000000B
        DB      00011110B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      11111100B
        DB      11111100B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      00001100B
        DB      00011110B
        DB      00000000B
;
IMAGE_ICON_METAL:
        DB      00000000B
        DB      00001000B
        DB      00011000B
        DB      00111000B
        DB      01111100B
        DB      00001110B
        DB      00000111B
        DB      00000011B
        DB      00000001B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      10000000B
        DB      11000000B
        DB      11100000B
        DB      01110000B
        DB      00111000B
        DB      00011100B
        DB      00001100B
        DB      00000010B
        DB      00000000B
;
IMAGE_ICON_PRT:
        DB      00000000B
        DB      11111111B
        DB      10000000B
        DB      10101010B
        DB      10100000B
        DB      11100000B
        DB      00101100B
        DB      00100000B
        DB      00101111B
        DB      00100000B
        DB      00101100B
        DB      00100000B
        DB      00100100B
        DB      00010000B
        DB      00001111B
        DB      00000000B
;
        DB      00000000B
        DB      11111111B
        DB      00000001B
        DB      10101001B
        DB      00000101B
        DB      00000111B
        DB      11100100B
        DB      00000100B
        DB      00100100B
        DB      00000100B
        DB      11100100B
        DB      00000100B
        DB      11100100B
        DB      00000100B
        DB      11111100B
        DB      00000000B
;
IMAGE_ICON_TX:
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000001B
        DB      00000011B
        DB      00000111B
        DB      00001101B
        DB      00011001B
        DB      00110001B
        DB      01100000B
        DB      01000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00001111B
        DB      00000111B
        DB      00001111B
        DB      00011001B
        DB      00110000B
        DB      01100000B
        DB      11000000B
        DB      10000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
IMAGE_ICON_RX:
        DB      00000000B
        DB      00000000B
        DB      01000000B
        DB      01100000B
        DB      00110001B
        DB      00011001B
        DB      00001101B
        DB      00000111B
        DB      00000011B
        DB      00000001B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      10000000B
        DB      11000000B
        DB      01100000B
        DB      00110000B
        DB      00011001B
        DB      00001111B
        DB      00000111B
        DB      00001111B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
IMAGE_ICON_ZERO:
        DB      00000111B
        DB      00011000B
        DB      00100000B
        DB      01000000B
        DB      01001111B
        DB      10000000B
        DB      10000000B
        DB      10000000B
        DB      10000011B
        DB      10000110B
        DB      10001100B
        DB      01011111B
        DB      01000000B
        DB      00100000B
        DB      00011000B
        DB      00000111B
;
        DB      11100000B
        DB      00011000B
        DB      00000100B
        DB      00000010B
        DB      11111010B
        DB      00110001B
        DB      01100001B
        DB      11000001B
        DB      10000001B
        DB      00000001B
        DB      00000001B
        DB      11110010B
        DB      00000010B
        DB      00000100B
        DB      00011000B
        DB      11100000B
;
IMAGE_ICON_ZTRK_C:
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      11000000B
        DB      11000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
IMAGE_ICON_ZTRK_P:
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000011B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      10000000B
        DB      10000000B
        DB      11100000B
        DB      10000000B
        DB      10000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
IMAGE_ICON_ZTRK_M:
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000011B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      11100000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
        DB      00000000B
;
IMAGE_ICON_STABLE:
        DB      00000111B  ;  0000001110000000B
        DB      00011000B  ;  0000010001000000B
        DB      00100000B  ;  0000100000100000B
        DB      01000000B  ;  0001001010010000B
        DB      01000011B  ;  0001000000010000B
        DB      10000100B  ;  0001000100010000B
        DB      10000100B  ;  0000100000100000B
        DB      10000011B  ;  0000010001000000B
        DB      10000000B  ;  0000100000100000B
        DB      10000000B  ;  0001000000010000B
        DB      10000100B  ;  0010000000001000B
        DB      01000011B  ;  0010000000001000B
        DB      01000000B  ;  0010000100001000B
        DB      00100000B  ;  0001000000010000B
        DB      00011000B  ;  0000100000100000B
        DB      00000111B  ;  0000011111000000B
;
        DB      11100000B  ;  0000001110000000B
        DB      00011000B  ;  0000010001000000B
        DB      00000100B  ;  0000100000100000B
        DB      00000010B  ;  0001001010010000B
        DB      11100010B  ;  0001000000010000B
        DB      00010001B  ;  0001000100010000B
        DB      00000001B  ;  0000100000100000B
        DB      10000001B  ;  0000010001000000B
        DB      01100001B  ;  0000100000100000B
        DB      00010001B  ;  0001000000010000B
        DB      00110001B  ;  0010000000001000B
        DB      11100010B  ;  0010000000001000B
        DB      00000010B  ;  0010000100001000B
        DB      00000100B  ;  0001000000010000B
        DB      00011000B  ;  0000100000100000B
        DB      11100000B  ;  0000011111000000B
;
IMAGE_ICON_GROSS:
        DB      00000000B
        DB      00000000B
        DB      00000001B
        DB      11000011B
        DB      11001110B
        DB      11110101B
        DB      11001010B
        DB      11010101B
        DB      11001010B
        DB      11010101B
        DB      11001010B
        DB      11010101B
        DB      11001010B
        DB      01100000B
        DB      00111111B
        DB      00011111B
;
        DB      00000000B
        DB      00000000B
        DB      10000000B
        DB      11000011B
        DB      10110011B
        DB      01011111B
        DB      10101011B
        DB      01010011B
        DB      10101011B
        DB      01010011B
        DB      10101011B
        DB      01010011B
        DB      10101011B
        DB      00000110B
        DB      11111100B
        DB      11111000B
;
IMAGE_ICON_NET:
        DB      00011111B
        DB      00111111B
        DB      01100000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000000B
        DB      11000001B
        DB      00000011B
        DB      00000111B
        DB      00011111B
        DB      01111111B
;
        DB      11111000B
        DB      11111100B
        DB      00000110B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      00000011B
        DB      10000011B
        DB      11000000B
        DB      11100000B
        DB      11111000B
        DB      11111110B
;
IMAGE_ICON_CLEAR:
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
        DW      0000000000000000B
;
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_DF_WEIGHT_TABLE1:   ; SCREEN NUMBER
        DB      06,07,08
        DB      04,05,10,11,24
        DB      0FFH    ; END CODE
;
DSP_DF_WEIGHT_TABLE2:
;
        DB      08                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*53)+4
;
        DB      04
        DW      (HSIZE_1*45)+10
;
        DB      04
        DW      (HSIZE_1*50)+10
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
;
DSP_DF_WEIGHT:
        MOV     DPTR,#DSP_DF_WEIGHT_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_DF_WEIGHT_TABLE2
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     R1,#DF_WEIGHT   ; DISPLAY VALUE BUFFER ADDRESS
        JMP     DISPLAY_VALUE
;
;
;
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_WEIGHT_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,10,11,24,09
        DB      20      ; VER 2.20
        DB      0FFH    ; END CODE
;
DSP_WEIGHT_TABLE2:
        DB      08                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*53)+4
;
        DB      04
        DW      (HSIZE_1*45)+10
;
        DB      04
        DW      (HSIZE_1*50)+10
;
        DB      08                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*53)+4
;
        DB      04
        DW      (HSIZE_1*45)+10
;
        DB      04
        DW      (HSIZE_1*50)+10
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
        DB      00
        DW      (HSIZE_1*5)+25
;
DSP_WEIGHT:
        JB      OPERATE_FLAG,DSP_WEIGHT_RET
DSP_WEIGHT_2:
        JB      AC_FLAG.7,DSP_WEIGHT_RET
        JB      AC_FLAG.6,DSP_WEIGHT_RET
        JB      AC_FLAG.2,DSP_WEIGHT_RET
;
        JB      HOLD_ON,DSP_WEIGHT_RET
;
DSP_WEIGHT_AC:
        MOV     DPTR,#DSP_WEIGHT_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
DSP_WEIGHT_H:
        MOV     R1,#WEITBUF     ; DISPLAY VALUE BUFFER ADDRESS
        MOV     DPTR,#DSP_WEIGHT_TABLE2
;
        JMP     DISPLAY_VALUE
;
DSP_WEIGHT_RET:
        RET
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_ZERO_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,10,11,24
        DB      0FFH    ; END CODE
;
DSP_ZERO_TABLE2:
        DB      00                             ; CHRACTOR FORM CODE
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
        DB      00
        DW      (HSIZE_1*05)+25
;
DSP_ZERO_TABLE3:
        DB      00                             ; CHRACTOR FORM CODE
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
        DB      00
        DW      (HSIZE_1*25)+25
;
;
DSP_ZERO:
;
        MOV     DPTR,#DSP_ZERO_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R0,#TMP_BUF2
        MOV     DPTR,#ZERO_TRK_REF
        CALL    EX_LOAD_DPTR
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     R1,#TMP_BUF2
        MOV     DPTR,#DSP_ZERO_TABLE2
        CALL    DISPLAY_VALUE
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     R1,#DSP_ZERO_REF_BUF
        MOV     DPTR,#DSP_ZERO_TABLE3
;
        JMP     DISPLAY_VALUE
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_WEIGHT_M_TABLE1:                ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,10,11,24
        DB      0FFH    ; END CODE
;
DSP_WEIGHT_M_TABLE2:
        DB      09                             ; CHRACTOR FORM CODE
        DW      (HSIZE_1*53)+4
;
        DB      07
        DW      (HSIZE_1*45)+10
;
        DB      07
        DW      (HSIZE_1*50)+10
;
        DB      09                             ; CHRACTOR FORM CODE
        DW      (HSIZE_1*53)+4
;
        DB      07
        DW      (HSIZE_1*45)+10
;
        DB      07
        DW      (HSIZE_1*50)+10
;
        DB      06
        DW      (HSIZE_1*5)+25
;
        DB      06
        DW      (HSIZE_1*5)+25
;
        DB      06
        DW      (HSIZE_1*5)+25
;
        DB      06
        DW      (HSIZE_1*5)+25
;
        DB      06
        DW      (HSIZE_1*5)+25
;
;
DSP_WEIGHT_MINUS:
        JB      OPERATE_FLAG,DSP_WEIGHT_M_RET
        JB      AC_FLAG.7,DSP_WEIGHT_M_RET
        JB      AC_FLAG.6,DSP_WEIGHT_M_RET
        JB      AC_FLAG.2,DSP_WEIGHT_M_RET
;
        JB      HOLD_ON,DSP_WEIGHT_M_RET
;
DSP_WEIGHT_MINUS_AC:
        MOV     DPTR,#DSP_WEIGHT_M_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_WEIGHT_M_TABLE2
;
        JMP     DISPLAY_VALUE
;
DSP_WEIGHT_M_RET:
        RET
;
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_COUNT_UNDER_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_UNDER_TABLE2:
        DB      4,5,7,4,5,7
        DB      4
;
;
DSP_COUNT_UNDER:
        MOV     DPTR,#DSP_COUNT_UNDER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_COUNT_UNDER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_COUNT_PASS_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_PASS_TABLE2:
        DB      05,06,06,05,06,06
        DB      03
;
DSP_COUNT_PASS:
        MOV     DPTR,#DSP_COUNT_PASS_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_COUNT_PASS_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_COUNT_OVER_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_OVER_TABLE2:
        DB      06,07,05,06,07,05
        DB      02
;
DSP_COUNT_OVER:
        MOV     DPTR,#DSP_COUNT_OVER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_COUNT_OVER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_COUNT_NG_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_NG_TABLE2:
        DB      8       ; VER METAL
;
DSP_COUNT_NG:
        MOV     DPTR,#DSP_COUNT_NG_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_COUNT_NG_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_COUNT_NG_RATIO_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_NG_RATIO_TABLE2:
        DB      9       ; VER METAL
;
DSP_COUNT_NG_RATIO:
        MOV     DPTR,#DSP_COUNT_NG_RATIO_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DP_VALUE,#02
        MOV     DPTR,#DSP_COUNT_NG_RATIO_TABLE2
;
        CALL    DISPLAY_VALUE_T
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;       VER METAL
DSP_COUNT_METAL_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_COUNT_METAL_TABLE2:
        DB      5
;
DSP_COUNT_METAL:
        MOV     DPTR,#DSP_COUNT_METAL_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_COUNT_METAL_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SET_UNDER_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03        ;,6,7,8
        DB      05
        DB      0FFH    ; END CODE
;
DSP_SET_UNDER_TABLE2:
        DB      1,2,2           ;,2,2,2
        DB      4
;
DSP_SET_UNDER:
        MOV     DPTR,#DSP_SET_UNDER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SET_UNDER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SET_D_UNDER_TABLE1:   ; SCREEN NUMBER
        DB      05,6,7,8
        DB      0FFH    ; END CODE
;
DSP_SET_D_UNDER_TABLE2:
        DB      6,1,2,4
;
DSP_SET_D_UNDER:
        MOV     DPTR,#DSP_SET_D_UNDER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SET_D_UNDER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SET_PASS_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05
        DB      0FFH    ; END CODE
;
DSP_SET_PASS_TABLE2:
        DB      02,03,03,02,03,03
        DB      01,02
;
DSP_SET_PASS:
        MOV     DPTR,#DSP_SET_PASS_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SET_PASS_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SET_OVER_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03        ;,6,7,8
        DB      05
        DB      0FFH    ; END CODE
;
DSP_SET_OVER_TABLE2:
        DB      3,4,4           ;,4,4,4
        DB      3
;
DSP_SET_OVER:
        MOV     DPTR,#DSP_SET_OVER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SET_OVER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SET_D_OVER_TABLE1:   ; SCREEN NUMBER
        DB      05,6,7,8
        DB      0FFH    ; END CODE
;
DSP_SET_D_OVER_TABLE2:
        DB      5,3,4,2
;
DSP_SET_D_OVER:
        MOV     DPTR,#DSP_SET_D_OVER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SET_D_OVER_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DSP_RATIO_ALL:
        MOV     DPTR,#DSP_RATIO_PASS_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        CALL    RATIO_CALC
        CALL    DSP_RATIO_PASS
        CALL    DSP_RATIO_OVER
        CALL    DSP_RATIO_UNDER
        JMP     DSP_RATIO_METAL ; VER METAL
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_RATIO_PASS_TABLE1:   ; SCREEN NUMBER
        DB      03,8
        DB      04
        DB      0FFH    ; END CODE
;
DSP_RATIO_PASS_TABLE2:
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*159)+34      ; DISPLAY POSITION
;
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*159)+34      ; DISPLAY POSITION
;
        DB      01
        DW      (HSIZE_1*84)+34 ; VER METAL
;
;
;
DSP_RATIO_PASS:
        MOV     DPTR,#DSP_RATIO_PASS_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     DP_VALUE,#02
        MOV     R1,#P_R_BUF     ; DISPLAY VALUE BUFFER ADDRESS
        MOV     DPTR,#DSP_RATIO_PASS_TABLE2
;
        CALL    DISPLAY_VALUE
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_TOTAL_PASS_WEIGHT_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_TOTAL_PASS_WEIGHT_TABLE2:
        DB      10      ; VER METAL             ; CHRACTOR FORM CODE
;
;
;       VER 3.01A
DSP_TOTAL_PASS_WEIGHT:
        MOV     DPTR,#DSP_TOTAL_PASS_WEIGHT_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R0,#HAPSAN_BUF
        MOV     A,@R0
        JNZ     DSP_TOTAL_PASS_WEIGHT_2
        MOV     R0,#HAPSAN_BUF
        MOV     R1,#HAPSAN_BUF+1
        MOV     R7,#04
        CALL    BLOCKX
        MOV     DPTR,#DSP_TOTAL_PASS_WEIGHT_TABLE2
        JMP     DISPLAY_VALUE_T
;
DSP_TOTAL_PASS_WEIGHT_2:
        MOV     DPTR,#DSP_TOTAL_PASS_WEIGHT_TABLE3
        MOV     A,DP_VALUE
        MOVC    A,@A+DPTR
        MOV     DP_VALUE,A
        MOV     DPTR,#DSP_TOTAL_PASS_WEIGHT_TABLE2
        CALL    DISPLAY_VALUE_T
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
DSP_TOTAL_PASS_WEIGHT_TABLE3:
        DB      0       ; 0
        DB      0       ; 1
        DB      0       ; 2
        DB      1       ; 3
;
;
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_RATIO_PASS_WEIGHT_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_RATIO_PASS_WEIGHT_TABLE2:
        DB      11      ; VER METAL
;
;
DSP_RATIO_PASS_WEIGHT:
        MOV     DPTR,#DSP_RATIO_PASS_WEIGHT_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DP_VALUE,#02
        MOV     DPTR,#DSP_RATIO_PASS_WEIGHT_TABLE2
;
        CALL    DISPLAY_VALUE_T
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_RATIO_OVER_TABLE1:   ; SCREEN NUMBER
        DB      03,8
        DB      04
        DB      0FFH    ; END CODE
;
DSP_RATIO_OVER_TABLE2:
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*128)+34      ; DISPLAY POSITION
;
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*128)+34      ; DISPLAY POSITION
;
        DB      01
        DW      (HSIZE_1*71)+34 ; VER METAL
;
;
DSP_RATIO_OVER:
        MOV     DPTR,#DSP_RATIO_OVER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     DP_VALUE,#02
        MOV     R1,#H_R_BUF     ; DISPLAY VALUE BUFFER ADDRESS
        MOV     DPTR,#DSP_RATIO_OVER_TABLE2
;
        CALL    DISPLAY_VALUE
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_RATIO_UNDER_TABLE1:   ; SCREEN NUMBER
        DB      03,8
        DB      04
        DB      0FFH    ; END CODE
        DB      0FFH    ; END CODE
;
DSP_RATIO_UNDER_TABLE2:
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*191)+34      ; DISPLAY POSITION
;
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*191)+34      ; DISPLAY POSITION
;
        DB      01
        DW      (HSIZE_1*97)+34 ; VER METAL
;
;
DSP_RATIO_UNDER:
        MOV     DPTR,#DSP_RATIO_UNDER_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     DP_VALUE,#02
        MOV     R1,#L_R_BUF     ; DISPLAY VALUE BUFFER ADDRESS
        MOV     DPTR,#DSP_RATIO_UNDER_TABLE2
;
        CALL    DISPLAY_VALUE
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;       VER METAL
DSP_RATIO_METAL_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_RATIO_METAL_TABLE2:
        DB      01                              ; CHRACTOR FORM CODE
        DW      (HSIZE_1*110)+34      ; DISPLAY POSITION
        DW      (HSIZE_1*110)+34      ; DISPLAY POSITION
;
;
;
DSP_RATIO_METAL:
        MOV     DPTR,#DSP_RATIO_METAL_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R5,#05          ; DISPLAY DIGIT NUMBER
        MOV     DP_VALUE,#02
        MOV     R1,#M_R_BUF     ; DISPLAY VALUE BUFFER ADDRESS
        MOV     DPTR,#DSP_RATIO_METAL_TABLE2
;
        CALL    DISPLAY_VALUE
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_AVG_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_AVG_TABLE2:
        DB      12      ; VER METAL
;
;
DSP_AVG:
        MOV     DPTR,#DSP_AVG_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_AVG_TABLE2
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SD_TABLE1:   ; SCREEN NUMBER
        DB      04
        DB      0FFH    ; END CODE
;
DSP_SD_TABLE2:
        DB      13      ; VER METAL
;
;
DSP_SD:
        MOV     DPTR,#DSP_SD_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
;-------------------------------
;       VER CALC BUG
        MOV     A,DP_VALUE
        ADD     A,#02
        MOV     DP_VALUE,A
;-------------------------------
        MOV     DPTR,#DSP_SD_TABLE2
;
        CALL    DISPLAY_VALUE_T
;
        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_PART_NUM_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,10,11,24,09
        DB      0FFH    ; END CODE
;
DSP_PART_NUM_TABLE2:   ; offset for screen number
        DB      00,00,00,00,00,00
        DB      00,00,part_pos_10,part_pos_11,part_pos_24,part_pos_9
;
DSP_PART_NUM:
        MOV     DPTR,#DSP_PART_NUM_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_PART_NUM_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_PART_NAME_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,30,31
        DB      0FFH    ; END CODE
;
DSP_PART_NAME_TABLE2:
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*5)+17
;
        DW      (HSIZE_1*28)+11
;
        DW      (HSIZE_1*70)+16
;
        DW      (HSIZE_1*40)+14
;
        DW      (HSIZE_1*40)+14

DSP_PART_NAME:
        MOV     DPTR,#DSP_PART_NAME_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_PART_NAME_TABLE2
;
        MOV     B,R2            ; TABLE POSITION CALC.
        MOV     A,#02
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
        MOV     R1,#PART_NAME_BUF
;
;
DSP_ASCII_N:
;
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R3,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
DSP_ASCII_N_LP:
        MOV     A,@R1
        INC     R1
        JNZ     $+3
        RET
;
        JNB     ACC.7,DSP_ASCII_E
        CALL    DSP_HANGUL_LP
        JMP     DSP_ASCII_N_LP
;
DSP_ASCII_E:
        CALL    DSP_ASCII_OUT_2
        JMP     DSP_ASCII_N_LP
;
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_TARE_TABLE1:   ; SCREEN NUMBER
        DB      02,03,06,07,08
        DB      05
        DB      0FFH    ; END CODE
;
DSP_TARE_TABLE2:
        DB      01,01,01,01,01
        DB      7
;
DSP_TARE:
        MOV     DPTR,#DSP_TARE_1
       %PUSH_DPTR
        MOV     DPTR,#DSP_TARE_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
       %POP_DPTR
;
        MOV     DPTR,#DSP_TARE_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
DSP_TARE_TABLE3:   ; SCREEN NUMBER
        DB      01
        DB      0FFH    ; END CODE
;
DSP_TARE_TABLE4:
        DB      01
;
DSP_TARE_1:
        MOV     DPTR,#DSP_TARE_TABLE3
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R7,#03H
        MOV     R0,#TARE_BUF
        CALL    EMPTY_CK_LP
        JNZ     $+3
        RET
;
        MOV     DPTR,#DSP_TARE_TABLE4
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_SPEED_TABLE1:   ; SCREEN NUMBER
        DB      05
        DB      0FFH    ; END CODE
;
DSP_SPEED_TABLE2:
        DB      8
;
DSP_SPEED:
        MOV     DPTR,#DSP_SPEED_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_SPEED_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_DYNAMIC_TABLE1:   ; SCREEN NUMBER
        DB      05
        DB      0FFH    ; END CODE
;
DSP_DYNAMIC_TABLE2:
        DB      9
;
DSP_DYNAMIC:
        MOV     DPTR,#DSP_DYNAMIC_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_DYNAMIC_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_TIME_TABLE1:   ; SCREEN NUMBER
        DB      24
        DB      0FFH    ; END CODE
;
DSP_TIME_TABLE2:
        DB      2       ; 2 BYTE IMAGE
        DW      (HSIZE_1*150)+20
;
DSP_TIME:
        MOV     DPTR,#DSP_TIME_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R0,#TIME_SET_BUF+2
        CALL    TIME_LOAD
        MOV     R5,#06          ; DISPLAY DIGIT NUMBER
        MOV     R1,#TIME_SET_BUF
        MOV     DPTR,#DSP_TIME_TABLE2
;
        JMP     DISPLAY_VALUE
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_DATE_TABLE1:   ; SCREEN NUMBER
        DB      24
        DB      0FFH    ; END CODE
;
DSP_DATE_TABLE2:
        DB      2       ; 2 BYTE IMAGE
        DW      (HSIZE_1*85)+20
;
DSP_DATE:
        MOV     DPTR,#DSP_TIME_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R0,#DATE_SET_BUF+2
        CALL    DATE_LOAD
        MOV     R5,#06          ; DISPLAY DIGIT NUMBER
        MOV     R1,#DATE_SET_BUF
        MOV     DPTR,#DSP_DATE_TABLE2
;
        JMP     DISPLAY_VALUE
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DSP_XBAR_TABLE1:
        DB      03,8
        DB      0FFH
;
DSP_XBAR:
        MOV     DPTR,#DSP_XBAR_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     R0,#XR_WEIGHT_BUF
        INC     R0
        INC     R0
        INC     R0
        MOV     R1,#WEITBUF+2
        CALL    R1ADR0R0
        MOV     A,@R0
        ADD     A,#00H
        DA      A
        MOV     @R0,A
;
        MOV     R0,#XR_AVG_BUF
        MOV     A,@R0
        INC     R0
        ORL     A,@R0
        JZ      DSP_XBAR_2
;
        MOV     WORKBUF,#00
        MOV     WORKBUF+1,#01
        MOV     R1,#XR_AVG_BUF
        INC     R1
        MOV     R0,#WORKBUF+1
        MOV     R7,#02
        CALL    R1SBR0R1_LP
;
        MOV     R0,#XR_AVG_BUF
        MOV     A,@R0
        INC     R0
        ORL     A,@R0
        JNZ     DSP_XBAR_RET
;
DSP_XBAR_2:
        MOVX    A,@R0
        MOV     @R0,A
        DEC     R0
        MOVX    A,@R0
        MOV     @R0,A
        INC     R0
        ORL     A,@R0
;
        CJNE    A,#02,$+3
        JC      DSP_XBAR_3
;
        CALL    WORKBUF_CLR
        MOV     R0,#WORKBUF+1
        MOV     R1,#XR_WEIGHT_BUF
        CALL    X4BYTES
        MOV     R0,#WORKBUF+8
        MOV     R1,#XR_AVG_BUF
        MOV     R7,#02
        CALL    EXMOV_LP
        CALL    NANUGI
        MOV     R0,#WEITBUF
        MOV     R1,#WORKBUF+11+2
        CALL    X3BYTES
DSP_XBAR_3:
        CALL    XBAR_GRAPHIC_X
;
        MOV     R0,#WEITBUF
        MOV     R1,#CHECK_WEIGHT_BACKUP
        CALL    EXMOV
        CALL    XR_INIT
DSP_XBAR_RET:
        JMP     DSP_XR
;
;
DSP_XR_TABLE1:
        DB      03,8
        DB      0FFH
;
DSP_XR_TABLE2:
        DB      8,8
DSP_XR:
        MOV     DPTR,#DSP_XR_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_XR_TABLE2
;
        JMP     DISPLAY_VALUE_T
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DSP_LEVEL_TABLE1:
        DB      02,7
        DB      0FFH
;
DSP_LEVEL:
        MOV     DPTR,#DSP_LEVEL_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
        JMP     LEVEL_GRAPHIC
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_UNIT_TABLE1:   ; SCREEN NUMBER
        DB      01,02,03,06,07,08
        DB      04,05,10,11,24,09
        DB      20      ; VER 2.20
        DB      0FFH    ; END CODE
;
DSP_UNIT_TABLE2:
        DB      1       ; 2 BYTE IMAGE
        DW      (HSIZE_1*110)+38
;
        DB      0       ; 5 BYTE IMAGE
        DW      (HSIZE_1*65)+35
;
        DB      0
        DW      (HSIZE_1*70)+35
;
        DB      1       ; 2 BYTE IMAGE
        DW      (HSIZE_1*110)+38
;
        DB      0       ; 5 BYTE IMAGE
        DW      (HSIZE_1*65)+35
;
        DB      0
        DW      (HSIZE_1*70)+35
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
        DB      1
        DW      (HSIZE_1*5)+37
;
DSP_UNIT:
        MOV     DPTR,#DSP_UNIT_TABLE1
        CALL    DSP_ENABLE_CK   ; DISPLAY ENABLE CHECK
;
        MOV     DPTR,#DSP_UNIT_TABLE2
;
        MOV     B,R2            ; TABLE POSITION CALC.
        MOV     A,#03
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
;
        CLR     A               ; DISPLAY FORMAT CODE LOAD
        MOVC    A,@A+DPTR
        ANL     A,#03H          ; CODE LIMIT
        MOV     B,A
;
        INC     DPTR            ; DISPLAY POSITION LOAD
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R3,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
;
        MOV     A,B
        ANL     A,#03H          ; CODE LIMIT
        CALL    BRANCH_JMP      ; VER 3.10
;
        LJMP    DSP_UNIT_5
        LJMP    DSP_UNIT_2
        LJMP    DSP_UNIT_0
        LJMP    DSP_UNIT_0
;
;
DSP_UNIT_5:
        MOV     DPTR,#UNIT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DPTR,#FT_UNIT_5
        MOV     B,#5*35
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
       %SET_R15_R16(05,35)
        JMP     GRA_DP
;
;
DSP_UNIT_2:
        MOV     DPTR,#UNIT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DPTR,#FT_UNIT_2
        MOV     B,#2*16
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
       %SET_R15_R16(02,16)
        JMP     GRA_DP
;
DSP_UNIT_0:
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++
DSP_OVER_LOAD_MARK:

        MOV     DPTR,#DSP_OVER_LOAD_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#OVER_LOAD_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    DSP_LP_0
        CLR     REVERSE_FLAG
        RET
;
OVER_LOAD_MARK_TABLE:
        DW      OVER_LOAD_MARK_TABLE_0
        DW      OVER_LOAD_MARK_TABLE_2
        DW      OVER_LOAD_MARK_TABLE_1
        DW      OVER_LOAD_MARK_TABLE_0
        DW      OVER_LOAD_MARK_TABLE_2
        DW      OVER_LOAD_MARK_TABLE_1
;
;
OVER_LOAD_MARK_TABLE_0:
        DW      1111H,(HSIZE_1*53)+4,(256*6)+72,FT_S672_P
        DW      1111H,(HSIZE_1*53)+11,(256*6)+72,FT_S672_P
        DW      1111H,(HSIZE_1*53)+18,(256*6)+72,FT_S672_P
        DW      1111H,(HSIZE_1*53)+25,(256*6)+72,FT_S672_P
        DW      1111H,(HSIZE_1*53)+32,(256*6)+72,FT_S672_P
        DW      0FFFFH
;
OVER_LOAD_MARK_TABLE_1:
        DW      1111H,(HSIZE_1*50)+10,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*50)+15,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*50)+20,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*50)+25,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*50)+30,(256*5)+48,FT_S548_P
        DW      0FFFFH
;
OVER_LOAD_MARK_TABLE_2:
        DW      1111H,(HSIZE_1*45)+10,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*45)+15,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*45)+20,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*45)+25,(256*5)+48,FT_S548_P
        DW      1111H,(HSIZE_1*45)+30,(256*5)+48,FT_S548_P
        DW      0FFFFH
;
OVER_LOAD_MAG_TABLE:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+26
        DB      31      ; MSG CODE part
        DB      0FFH
;
DSP_OVER_LOAD_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#OVER_LOAD_MAG_TABLE
        CALL    DSP_MSG_CODE_2
        CLR     REVERSE_FLAG
        RET

;+++++++++++++++++++++++++++++++++++++++++++++++
;
MARK_ENABLE_TABLE:
        DB      01,02,03,6,7,8
        DB      0FFH
;
MARK_ENABLE_TABLE_0:
        DB      02,03,7,8
        DB      0FFH
;
DECISION_MARK_TABLE:
        DW       DECISION_MARK_TABLE_0
        DW       DECISION_MARK_TABLE_2
        DW       DECISION_MARK_TABLE_3
        DW       DECISION_MARK_TABLE_0
        DW       DECISION_MARK_TABLE_2
        DW       DECISION_MARK_TABLE_3
;
;
DECISION_MARK_TABLE_0:
        DW      (HSIZE_1*138)+4
        DB      10,20
        DW      (HSIZE_1*138)+16
        DB      12,20
        DW      (HSIZE_1*138)+30
        DB      10,20
        DW      (HSIZE_1*23)+12
        DB      6,20
;
DECISION_MARK_TABLE_1:
        DW      (HSIZE_1*128)+4
        DB      10,20
        DW      (HSIZE_1*128)+16
        DB      12,20
        DW      (HSIZE_1*128)+30
        DB      10,20
        DW      (HSIZE_1*23)+12
        DB      6,20
;
DECISION_MARK_TABLE_2:
        DW      (HSIZE_1*108)+4
        DB      10,20
        DW      (HSIZE_1*108)+16
        DB      12,20
        DW      (HSIZE_1*108)+30
        DB      10,20
        DW      (HSIZE_1*70)+4
        DB      6,20
;
DECISION_MARK_TABLE_3:
        DW      (HSIZE_1*193)+32
        DB      8,13
        DW      (HSIZE_1*161)+32
        DB      8,13
        DW      (HSIZE_1*130)+32
        DB      8,13
        DW      (HSIZE_1*70)+4
        DB      6,20
;
DSP_PASS_MARK:
        MOV     DPTR,#DSP_PASS_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_MARK
        CALL    SCREEN_BLOCK_CLEAR
        JMP     SCREEN_BLOCK_CLEAR
;
;
DSP_UNDER_MARK:
        MOV     DPTR,#DSP_UNDER_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_MARK
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
        JMP     SCREEN_BLOCK_CLEAR
;
;
DSP_OVER_MARK:
        MOV     DPTR,#DSP_OVER_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_MARK
        JMP     SCREEN_BLOCK_CLEAR
;
;
DSP_DOUBLE_MARK:
        MOV     DPTR,#DSP_DOUBLE_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
;
        MOV     DPTR,#DSP_DOUBLE_MARK_0
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE_0
        CALL    DSP_ENABLE_CK
;
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_DOUBLE_1
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_METAL_MARK:
        MOV     DPTR,#DSP_METAL_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
;
        MOV     DPTR,#DSP_METAL_MARK_0
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE_0
        CALL    DSP_ENABLE_CK
;
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_METAL_1
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_MARK_COMMON:
        CALL    DSP_MSG_CODE_2
        CLR     REVERSE_FLAG
        RET
;
DSP_CONTINUE_MARK:   ; VER 3.20D
        MOV     DPTR,#DSP_CONTINUE_MARK_2
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE
        CALL    DSP_ENABLE_CK
       %POP_DPTR
        MOV     DPTR,#DECISION_MARK_TABLE
        MOV     A,R2
        CALL    TABLE_TO_DPTR_LOAD
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
        CALL    SCREEN_BLOCK_CLEAR
;
        MOV     DPTR,#DSP_CONTINUE_MARK_0
       %PUSH_DPTR
        MOV     DPTR,#MARK_ENABLE_TABLE_0
        CALL    DSP_ENABLE_CK
       %POP_DPTR
;
        MOV     DPTR,#DECISION_MARK_CONTINUE_1
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_PASS_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_PASS
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_UNDER_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_UNDER
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_OVER_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_OVER
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_DOUBLE_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_DOUBLE
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_METAL_MARK_2:
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_METAL
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_CONTINUE_MARK_2:   ; VER 3.20D
        MOV     DPTR,#MARK_ENABLE_TABLE_2
        CALL    DSP_ENABLE_CK
        MOV     DPTR,#DECISION_MARK_CONTINUE
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_MARK_COMMON_0:
        CALL    DSP_MSG_CODE_2
        CLR     REVERSE_FLAG
        RET
;
;
DSP_DOUBLE_MARK_0:
        MOV     DPTR,#DECISION_MARK_DOUBLE_0
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_METAL_MARK_0:
        MOV     DPTR,#DECISION_MARK_METAL_0
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
DSP_CONTINUE_MARK_0:
        MOV     DPTR,#DECISION_MARK_CONTINUE_0
        JNB     ENGLISH_FLAG,DSP_MARK_COMMON_0
        CALL    DSP_MSG_CODE_1
        CLR     REVERSE_FLAG
        RET
;
;
MARK_ENABLE_TABLE_2:
        DB      4,5,10,11,24
        DB      20      ; VER 2.20
        DB      0FFH
;
DECISION_MARK_PASS:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      7       ; MSG CODE PASS
        DB      0FFH
;
DECISION_MARK_UNDER:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      9       ; MSG CODE UNDER
        DB      0FFH
;
DECISION_MARK_OVER:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      8       ; MSG CODE OVER
        DB      0FFH
;
;
DECISION_MARK_METAL:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      52      ; MSG CODE METAL
        DB      0FFH
DECISION_MARK_METAL_1:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*72)+4+CURSOR_START_2
        DB      52      ; MSG CODE
        DB      0FFH
DECISION_MARK_METAL_0:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*25)+12+CURSOR_START_2
        DB      52      ; MSG CODE
        DB      0FFH
;
;
DECISION_MARK_CONTINUE: ; VER 3.20D
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      54      ; MSG CODE METAL
        DB      0FFH
DECISION_MARK_CONTINUE_1:  ; VER 3.20D
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*72)+4+CURSOR_START_2
        DB      54      ; MSG CODE
        DB      0FFH
DECISION_MARK_CONTINUE_0:  ; VER 3.20D
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*25)+12+CURSOR_START_2
        DB      54      ; MSG CODE
        DB      0FFH
;
;
DECISION_MARK_DOUBLE:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*5)+18
        DB      53      ; MSG CODE DOUBLE
        DB      0FFH
DECISION_MARK_DOUBLE_1:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*72)+4+CURSOR_START_2
        DB      53      ; MSG CODE
        DB      0FFH
DECISION_MARK_DOUBLE_0:
        DB      01H     ; NOT REVERSE
        DW      (HSIZE_1*25)+12+CURSOR_START_2
        DB      53      ; MSG CODE
        DB      0FFH

;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DSP_METRIX_CHARACTOR_30:
        MOV     DPTR,#SCREEN_VALUE_TABLE_30+1
        JMP     DSP_METRIX_CHARACTOR_LP
;
DSP_METRIX_CHARACTOR_31:
        MOV     DPTR,#SCREEN_VALUE_TABLE_31+1
;
DSP_METRIX_CHARACTOR_LP:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_METRIX_CHARACTOR_LP_0
        RET
;
DSP_METRIX_CHARACTOR_LP_0:
        MOV     R3,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R4,A
        INC     DPTR
       %PUSH_DPTR
        CLR     A
        MOVC    A,@A+DPTR
        INC     DPTR
;
        JNB     ACC.7,DSP_METRIX_CHARACTOR_LP_1
        CALL    DSP_HANGUL
       %POP_DPTR
        INC     DPTR
        INC     DPTR
        JMP     DSP_METRIX_CHARACTOR_LP
;
DSP_METRIX_CHARACTOR_LP_1:
        CALL    DSP_ASCII_OUT_2
       %POP_DPTR
        INC     DPTR
        INC     DPTR
        JMP     DSP_METRIX_CHARACTOR_LP
;
PART_NAME_COUNT_INT:
        MOV     PART_NAME_COUNTER,#00
        RET
;
PART_NAME_IN_INT:
        MOV     A,PART_NAME_COUNTER
        JZ      $+3
        RET
;
        MOV     R0,#PART_NAME_BUF
        MOV     A,#80H
        MOV     @R0,A
        INC     R0
        MOV     R7,#15
        MOV     A,#00H
PART_NAME_IN_INT_LP:
        MOV     @R0,A
        INC     R0
        DJNZ    R7,PART_NAME_IN_INT_LP
        CLR     A
        MOV     @R0,A
        MOV     PART_NAME_POINTER,#PART_NAME_BUF
        RET
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DSP_SET_UP_COMM:
        MOV     DPTR,#SCREEN_VALUE_TABLE_9+1
        JMP     DSP_SET_UP_LP
DSP_SET_UP_1:
        MOV     DPTR,#SCREEN_VALUE_TABLE_22+1
        JMP     DSP_SET_UP_LP
;
DSP_ZTRK_SETUP: ; VER 2.20
        MOV     DPTR,#SCREEN_VALUE_TABLE_20+1
        JMP     DSP_SET_UP_LP
;
DSP_SET_UP_2:
        MOV     DPTR,#SCREEN_VALUE_TABLE_23+1
;
DSP_SET_UP_LP:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_SET_UP_LP_0
        RET
;
DSP_SET_UP_LP_0:
       %PUSH_DPTR
        INC     DPTR
        INC     DPTR
       %PUSH_DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,#01
        MOVX    A,@DPTR
        MOV     WORKBUF,A
        MOV     R1,#WORKBUF
       %POP_DPTR
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R5,A
        INC     DPTR
        CALL    DISPLAY_VALUE_0
       %POP_DPTR
        MOV     A,#11
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,#0
        ADDC    A,DPH
        MOV     DPH,A
        JMP     DSP_SET_UP_LP
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
;
DISPLAY_VALUE_T:
        MOV     A,DPL
        ADD     A,R2
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,#0
        MOV     DPH,A
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R2,A
;
        CALL    SCREEN_VALUE_LOAD_0
;
        INC     DPTR
        INC     DPTR
        INC     DPTR
        MOV     A,R2
        MOV     B,#SCREEN_VALUE_TABLE_SIZE    ; VALUE TABLE SIZE
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
;
DISPLAY_VALUE_B:
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R1,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R5,A
        INC     DPTR
        JMP     DISPLAY_VALUE_0

;
DISPLAY_VALUE:
        MOV     B,R2            ; TABLE POSITION CALC.
        MOV     A,#03
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,DPH
        ADDC    A,B
        MOV     DPH,A
;
DISPLAY_VALUE_0:
        CLR     A               ; DISPLAY FORMAT CODE LOAD
        MOVC    A,@A+DPTR
;        ANL     A,#03H          ; CODE LIMIT
        MOV     B,A
;
        INC     DPTR            ; DISPLAY POSITION LOAD
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R2,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
;
        MOV     DPL,A
        MOV     DPH,R2
       %PUSH_DPTR
;
        MOV     A,B
        CJNE    A,#10,$+3
        JC      DISPLAY_VALUE_00
       %POP_DPTR
        RET
;
DISPLAY_VALUE_00:
        CALL    BRANCH_JMP      ; VER 3.10
;
; DISPLAY FORM CODE NUMBER
        LJMP    DSP_S216_DP     ; 0
        LJMP    DSP_S107_DP     ; 1
        LJMP    DSP_S216        ; 2
        LJMP    DSP_S107        ; 3
        LJMP    DSP_S548        ; 4
        LJMP    DSP_CHRACTOR    ; 5
        LJMP    DSP_SIGN_2      ; 6
        LJMP    DSP_SIGN_5      ; 7
        LJMP    DSP_S672        ; 8
        LJMP    DSP_SIGN_6      ; 9
;
;
DSP_S216_DP:
        CALL    DISPLAY_DIGIT_CALC_DP   ; DECIMAL POINT CALC. TO R5
       %POP_DPTR
        MOV     A,DP_VALUE
        JZ      DSP_S216_NP
        CALL    DSP_CONV_2P
        MOV     R5,#00H
        MOV     R6,DP_VALUE
        JMP     DSP_CONV_2_DP
;
;
DSP_S216_NP:
        INC     DPTR
        JMP     DSP_CONV_2P
;
;
DSP_S107_DP:
        CALL    DISPLAY_DIGIT_CALC_DP   ; DECIMAL POINT CALC. TO R5
       %POP_DPTR
        MOV     A,DP_VALUE
        JZ      DSP_S107_NP
        CALL    DSP_CONV_1P
        MOV     R5,#00H
        MOV     R6,DP_VALUE
        JMP     DSP_CONV_1_DP
;
;
DSP_S107_NP:
        INC     DPTR
        JMP     DSP_CONV_1P
;
;
DSP_S216:
       %POP_DPTR
        JMP     DSP_CONV_2
;
;
DSP_S107:
       %POP_DPTR
        JMP     DSP_CONV_1
;
;
DSP_S548:
        CALL    DISPLAY_DIGIT_CALC   ; DECIMAL POINT CALC. TO R5
       %POP_DPTR
        CALL    DSP_CONV_5
        JMP     DECIMAL_POINT_1
;
;
DSP_S672:
        CALL    DISPLAY_DIGIT_CALC   ; DECIMAL POINT CALC. TO R5
       %POP_DPTR
        CALL    DSP_CONV_7
        JMP     DECIMAL_POINT_1
;
;
DSP_CHRACTOR:
       %POP_DPTR
        MOV     R3,DPH
        MOV     R4,DPL
        JMP     DSP_ASCII_N_LP
;
DSP_SIGN_2:      ; 6
        MOV     DPTR,#DECIMAL_POINT_VALUE ; VER 1.05
        MOVX    A,@DPTR
       %POP_DPTR
        JNZ     DSP_SIGN_2_1    ; { VER 1.05
        INC     DPTR
DSP_SIGN_2_1:                   ; }
        MOV     R3,DPH
        MOV     R4,DPL
       %SET_R15_R16(02,16)
        MOV     DPTR,#FT_S216_M
        JMP     GRA_DP
;
DSP_SIGN_5:      ; 7
       %POP_DPTR
        MOV     R3,DPH
        MOV     R4,DPL
       %SET_R15_R16(05,48)
        MOV     DPTR,#FT_S548_M
        JMP     GRA_DP
;
DSP_SIGN_6:      ; 7
       %POP_DPTR
        MOV     R3,DPH
        MOV     R4,DPL
       %SET_R15_R16(06,72)
        MOV     DPTR,#FT_S672_M
        JMP     GRA_DP
;
;+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
;
DSP_ENABLE_CK:
        MOV     R2,#00-1
DSP_ENABLE_CK_LP:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_ENABLE_CK_2
        POP     ACC     ; REMOVE STACK POINTER
        POP     ACC
        RET
;
DSP_ENABLE_CK_2:
        INC     DPTR
        INC     R2
        CJNE    A,SCREEN_MODE_BUF,DSP_ENABLE_CK_LP
        RET
;
;
;
;---------------------------------
;       VER CALC BUG
;
DISPLAY_DIGIT_CALC:
        MOV     A,R5
        DEC     A
        MOV     B,#06   ; 05H
        MUL     AB
        ADD     A,DP_VALUE
        MOV     DPTR,#DISPLAY_CONV_TABLE
        MOVC    A,@A+DPTR
        MOV     R5,A
        RET
;
DISPLAY_DIGIT_CALC_DP:
        MOV     A,R5
        DEC     A
        MOV     B,#06   ; 05H
        MUL     AB
        ADD     A,DP_VALUE
        MOV     DPTR,#DISPLAY_CONV_TABLE_DP
        MOVC    A,@A+DPTR
        MOV     R5,A
        RET
;
;
DISPLAY_CONV_TABLE:
;                       ; DISPLAY 1 DIGIT
        DB      01H
        DB      01H
        DB      01H
        DB      01H
        DB      01H
        DB      01H
;                       ; DISPLAY 2 DIGIT
        DB      11H
        DB      02H
        DB      02H
        DB      02H
        DB      02H
        DB      02H
;                       ; DISPLAY 3 DIGIT
        DB      21H
        DB      12H
        DB      03H
        DB      03H
        DB      03H
        DB      03H
;                       ; DISPLAY 4 DIGIT
        DB      31H
        DB      22H
        DB      13H
        DB      04H
        DB      04H
        DB      04H
;                       ; DISPLAY 5 DIGIT
        DB      41H
        DB      32H
        DB      23H
        DB      14H
        DB      05H
        DB      05H
;                       ; DISPLAY 6 DIGIT
        DB      51H
        DB      42H
        DB      33H
        DB      24H
        DB      15H
        DB      06H
;
        DB      61H
        DB      52H
        DB      43H
        DB      34H
        DB      25H
        DB      16H
;
        DB      71H
        DB      62H
        DB      53H
        DB      44H
        DB      35H
        DB      26H
;
DISPLAY_CONV_TABLE_DP:
;                       ; DISPLAY 1 DIGIT
        DB      01H
        DB      01H
        DB      01H
        DB      01H
        DB      01H
        DB      01H
;                       ; DISPLAY 2 DIGIT
        DB      11H
        DB      02H
        DB      02H
        DB      02H
        DB      02H
        DB      02H
;                       ; DISPLAY 3 DIGIT
        DB      21H
        DB      11H     ; 12
        DB      01H
        DB      00H
        DB      03H
        DB      03H
;                       ; DISPLAY 4 DIGIT
        DB      31H
        DB      21H
        DB      11H
        DB      01H
        DB      01H
        DB      01H
;                       ; DISPLAY 5 DIGIT
        DB      41H
        DB      31H
        DB      21H
        DB      11H
        DB      01H
        DB      01H
;                       ; DISPLAY 6 DIGIT
        DB      51H
        DB      41H
        DB      31H
        DB      21H
        DB      11H
        DB      01H
;
        DB      61H
        DB      51H
        DB      41H
        DB      31H
        DB      21H
        DB      11H
;
        DB      71H
        DB      61H
        DB      51H
        DB      41H
        DB      31H
        DB      21H
;
;
DSP_CONV_2P:
        MOV     R0,#DSP_TEMP_BUF
        CALL    X4BYTES
        MOV     A,R5
        ANL     A,#0FH
        MOV     R6,A
        MOV     A,R5
        SWAP    A
        ANL     A,#0FH
        MOV     R5,A
        ADD     A,R6
        ADD     A,DP_VALUE
        JNB     ACC.0,DSP_CONV_2P_LP
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
DSP_CONV_2P_LP:
        MOV     A,R5
        JZ      DSP_CONV_2P_LP_0
ZERO_BLANK_2P:
        MOV     A,DSP_TEMP_BUF
        ANL     A,#0F0H
        JNZ     ZERO_BLANK_2P_RET
       %PUSH_DPTR
        CALL    DSP_FT_S216_FAST
       %POP_DPTR
        INC     DPTR
        INC     DPTR
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
        DJNZ    R5,ZERO_BLANK_2P
ZERO_BLANK_2P_RET:
        MOV     A,R5
        JZ      DSP_CONV_2P_LP_0
        ADD     A,R6
        MOV     R6,A
DSP_CONV_2P_LP_0:
       %PUSH_DPTR
        MOV     A,DSP_TEMP_BUF
        SWAP    A
        ANL     A,#0FH
        CJNE    A,#0AH,$+3
        JC      DSP_CONV_2_ALP
        ADD     A,#07H
DSP_CONV_2_ALP:
        CALL    DSP_FT_S216
       %POP_DPTR
        INC     DPTR
        INC     DPTR
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
        DJNZ    R6,DSP_CONV_2P_LP_0
        RET
;
DSP_FT_S216_FAST:
        MOV     R15,#02
;
        MOV     R1,SP
        DEC     R1
        DEC     R1
        MOV     A,@R1
        MOV     R3,A
        DEC     R1
        MOV     A,@R1
        MOV     R4,A
        JMP     GRA_DP_FAST_16
;
;
;
DSP_FT_S216:
        MOV     B,#16*2
        MUL     AB
        MOV     DPTR,#FT_S216_0
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
;
DSP_FT_S216_SP:
       %SET_R15_R16(02,16)
;
        MOV     R1,SP
        DEC     R1
        DEC     R1
        MOV     A,@R1
        MOV     R3,A
        DEC     R1
        MOV     A,@R1
        MOV     R4,A
        JMP     GRA_DP
;
DSP_CONV_2_DP:
       %PUSH_DPTR
        MOV     DPTR,#FT_S216_F46
        CALL    DSP_FT_S216_SP
       %POP_DPTR
        INC     DPTR
        JMP     DSP_CONV_2P_LP_0
;
DSP_CONV_2:
        MOV     R0,#DSP_TEMP_BUF
        CALL    X4BYTES
        MOV     A,R5
        ANL     A,#0FH
        MOV     R6,A
        MOV     A,R5
        SWAP    A
        ANL     A,#0FH
        MOV     R5,A
        ADD     A,R6
        JNB     ACC.0,DSP_CONV_2_LP
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
DSP_CONV_2_LP:
        JMP     DSP_CONV_2P_LP
;
;
;--------------------------------------
;
DSP_CONV_1P:
        MOV     R0,#DSP_TEMP_BUF
        CALL    X4BYTES
        MOV     A,R5
        ANL     A,#0FH
        MOV     R6,A
        MOV     A,R5
        SWAP    A
        ANL     A,#0FH
        MOV     R5,A
        ADD     A,R6
        ADD     A,DP_VALUE
        JNB     ACC.0,DSP_CONV_1P_LP
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
DSP_CONV_1P_LP:
        MOV     A,R5
        JZ      DSP_CONV_1P_LP_0
ZERO_BLANK_1P:
        MOV     A,DSP_TEMP_BUF
        ANL     A,#0F0H
        JNZ     ZERO_BLANK_1P_RET
       %PUSH_DPTR
        CALL    DSP_FT_S7111_FAST
       %POP_DPTR
        INC     DPTR
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
        DJNZ    R5,ZERO_BLANK_1P
ZERO_BLANK_1P_RET:
        MOV     A,R5
        JZ      DSP_CONV_1P_LP_0
        ADD     A,R6
        MOV     R6,A
DSP_CONV_1P_LP_0:
        MOV     A,R6
        JNZ     $+3
        RET
;
       %PUSH_DPTR
        MOV     A,DSP_TEMP_BUF
        SWAP    A
        ANL     A,#0FH
        CALL    DSP_FT_S7111
       %POP_DPTR
        INC     DPTR
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
        DJNZ    R6,DSP_CONV_1P_LP_0
        RET
;
;
DSP_FT_S7111_FAST:
        MOV     R15,#01
;
        MOV     R1,SP
        DEC     R1
        DEC     R1
        MOV     A,@R1
        MOV     R3,A
        DEC     R1
        MOV     A,@R1
        MOV     R4,A
        JMP     GRA_DP_FAST_16
;
;
DSP_FT_S7111:
        MOV     B,#16*1
        MUL     AB
        MOV     DPTR,#FT_S7111_0
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
;
DSP_FT_S7111_SP:
       %SET_R15_R16(01,16)
;
        MOV     R1,SP
        DEC     R1
        DEC     R1
        MOV     A,@R1
        MOV     R3,A
        DEC     R1
        MOV     A,@R1
        MOV     R4,A
        JMP     GRA_DP
;
;
;
DSP_CONV_1_DP:
       %PUSH_DPTR
        MOV     DPTR,#FT_S7111_F46
        CALL    DSP_FT_S7111_SP
       %POP_DPTR
        INC     DPTR
        JMP     DSP_CONV_1P_LP_0
;
;
DSP_CONV_1:
        MOV     R0,#DSP_TEMP_BUF
        CALL    X4BYTES
        MOV     A,R5
        ANL     A,#0FH
        MOV     R6,A
        MOV     A,R5
        SWAP    A
        ANL     A,#0FH
        MOV     R5,A
        ADD     A,R6
        JNB     ACC.0,DSP_CONV_1_LP
        MOV     R1,#DSP_TEMP_BUF
        CALL    NIB4LSFT
DSP_CONV_1_LP:
        JMP     DSP_CONV_1P_LP
;
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
;
;
DSP_ASCII:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_ASCII_2
        RET
;
DSP_ASCII_2:
        CLR     REVERSE_FLAG
        JZ      DSP_ASCII_3
        SETB    REVERSE_FLAG
DSP_ASCII_3:
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     R3,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     R4,A
        INC     DPTR
DSP_ASCII_4:
        CLR     A
        MOVC    A,@A+DPTR
        INC     DPTR
        JZ      DSP_ASCII
;
        JNB     ACC.7,DSP_ASCII_5
        CALL    DSP_HANGUL
        JMP     DSP_ASCII_4
;
DSP_ASCII_5:
        CALL    DSP_ASCII_OUT_2
        JMP     DSP_ASCII_4
;
;
;
;
DSP_ASCII_OUT_2:
        PUSH    R04
        PUSH    R03
       %PUSH_DPTR
        CLR     C
        SUBB    A,#20H
        MOV     DPTR,#FT_S216_F32       ;FT_S7111_F32
DSP_ASCII_OUT_2_HAN:
        MOV     B,#32           ; 09
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
;
       %SET_R15_R16(02,16)
        CALL    GRA_DP
       %POP_DPTR
        POP     R03
        POP     R04
        MOV     A,R4
        ADD     A,#02H          ; #01H
        MOV     R4,A
        MOV     A,#00
        ADDC    A,R3
        MOV     R3,A
        RET
;
;
DSP_ASCII1:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_ASCII1_2
        RET
;
DSP_ASCII1_2:
        CLR     REVERSE_FLAG
        JZ      DSP_ASCII1_3
        SETB    REVERSE_FLAG
DSP_ASCII1_3:
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     R3,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     R4,A
        INC     DPTR
DSP_ASCII1_4:
        CLR     A
        MOVC    A,@A+DPTR
        INC     DPTR
        JZ      DSP_ASCII1
;
        CALL    DSP_ASCII_OUT_1
        JMP     DSP_ASCII1_4
;
;
DSP_ASCII_OUT_1:
        PUSH    R04
        PUSH    R03
       %PUSH_DPTR
        CLR     C
        SUBB    A,#20H
        MOV     DPTR,#FT_S7111_F32       ;FT_S7111_F32
        MOV     B,#16
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
;
       %SET_R15_R16(01,16)
        CALL    GRA_DP
       %POP_DPTR
        POP     R03
        POP     R04
        MOV     A,R4
        ADD     A,#01H          ; #01H
        MOV     R4,A
        MOV     A,#00
        ADDC    A,R3
        MOV     R3,A
        RET
;
;
;
DSP_MSG_CODE_2:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_MSG_CODE2_2
        RET
;
;
DSP_MSG_CODE2_2:
        CLR     REVERSE_FLAG
        JZ      DSP_MSG_CODE2_3
        SETB    REVERSE_FLAG
;
DSP_MSG_CODE2_3:
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R3,A            ; HIGH CHR. POSITION
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; LOW CHR. POSITION
        MOV     R4,A
;
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; ACC IS MSG. CODE
;
        INC     DPTR
       %PUSH_DPTR
;
        MOV     DPTR,#DSP_HAN_MSG_CODE_TABLE
        JNB     ENGLISH_FLAG,DSP_MSG_CODE2_4
        MOV     DPTR,#DSP_ENGLISH_MSG_CODE_TABLE
;
DSP_MSG_CODE2_4:
        CALL    TABLE_TO_DPTR_LOAD
;
DSP_MSG_CODE2_5:
        CLR     A
        MOVC    A,@A+DPTR
        INC     DPTR
        JZ      DSP_MSG_CODE2_8
        JNB     ACC.7,DSP_MSG_CODE2_6
        CALL    DSP_HANGUL
        JMP     DSP_MSG_CODE2_5
;
;
DSP_MSG_CODE2_6:
;        CALL    DSP_ASCII_OUT_1         ; VER _KA
        CALL    DSP_ASCII_OUT_2
        JMP     DSP_MSG_CODE2_5
;
;
DSP_MSG_CODE2_8:
       %POP_DPTR
        JMP     DSP_MSG_CODE_2
;
;
;

;
;
DSP_MSG_CODE_1:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,#0FFH,DSP_MSG_CODE1_2
        RET
;
;
DSP_MSG_CODE1_2:
        CLR     REVERSE_FLAG
        JZ      DSP_MSG_CODE1_3
        SETB    REVERSE_FLAG
;
DSP_MSG_CODE1_3:
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     R3,A            ; HIGH CHR. POSITION
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; LOW CHR. POSITION
        MOV     R4,A
;
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR       ; ACC IS MSG. CODE
;
        INC     DPTR
       %PUSH_DPTR
;
        MOV     DPTR,#DSP_HAN_MSG_CODE_TABLE
        JNB     ENGLISH_FLAG,DSP_MSG_CODE1_4
        MOV     DPTR,#DSP_ENGLISH_MSG_CODE_TABLE
;
DSP_MSG_CODE1_4:
        CALL    TABLE_TO_DPTR_LOAD
;
DSP_MSG_CODE1_5:
        CLR     A
        MOVC    A,@A+DPTR
        INC     DPTR
        JZ      DSP_MSG_CODE1_8
;
DSP_MSG_CODE1_6:
        CALL    DSP_ASCII_OUT_1
        JMP     DSP_MSG_CODE1_5
;
;
DSP_MSG_CODE1_8:
       %POP_DPTR
        JMP     DSP_MSG_CODE_1
;
;
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
;
DEFLECTION_FLAG_ON:
        SETB    DEFLECTION_FLAG
        RET

;
;&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
;
;
LINE_TABLE:
        CLR     A
        MOVC    A,@A+DPTR
        JNZ     $+3
        RET
;
        DEC     A
        CJNE    A,#05,$+3
        JC      $+3
        RET
;
       %PUSH_DPTR
        CALL    BRANCH_JMP      ; VER 3.10
;
        LJMP    H_LINE_TABLE    ; 1
        LJMP    V_LINE_D_TABLE  ; 2
        LJMP    V_LINE_U_TABLE  ; 3
        LJMP    S_LINE_TABLE    ; 4
        LJMP    BOX_COMMAND_DWG ; 5
;
BOX_COMMAND_TABLE:
;                       ; COMMAND BOX
       %HH_LINE(0,218,320)         ; X,Y,L
       %HH_LINE(0,238,320)         ; X,Y,L
       %V_LINE(0,220,19)        ; X,Y,L
       %VV_LINE(63,220,19)        ; X,Y,L
       %VV_LINE(127,220,19)        ; X,Y,L
       %VV_LINE(191,220,19)        ; X,Y,L
       %VV_LINE(255,220,19)        ; X,Y,L
       %V_LINE(319,220,19)        ; X,Y,L
        DB      00      ; OUT_LINE FINISH
;
BOX_COMMAND_DWG:
        %POP_DPTR               ; LV_BUF_1 : HIGH START X POSITION
       %PUSH_DPTR
       MOV      DPTR,#BOX_COMMAND_TABLE
       CALL     LINE_TABLE
        %POP_DPTR
        INC     DPTR
        JMP     LINE_TABLE

;
;
H_LINE_TABLE:                   ; LV_BUF_0 :      START Y POSITION
        %POP_DPTR               ; LV_BUF_1 : HIGH START X POSITION
                                ; LV_BUF_2 : LOW  START X POSITION
        MOV     R0,#LV_BUF_0    ; LV_BUF_3 : HIGH LINE LENGTH
        INC     DPTR            ; LV_BUF_4 : LOW  LINE LENGTH
        MOV     R7,#05          ; LV_BUF_5 : TEMP. BUFFER
        CALL    LINE_TABLE_LOAD
       %PUSH_DPTR
        CALL    H_LINE
       %POP_DPTR
        JMP     LINE_TABLE
;
;
H_LINE:
        MOV     A,LV_BUF_2
        MOV     B,#08
        DIV     AB
        XCH     A,B
        CPL     A
        INC     A
        ANL     A,#07H
        MOV     LV_BUF_5,A
        MOV     A,LV_BUF_1
        CJNE    A,#01H,H_LINE_LP_0
        MOV     A,B
        ADD     A,#32
        MOV     B,A
H_LINE_LP_0:
        MOV     A,B
        MOV     LV_BUF_2,A
        MOV     LV_BUF_1,#00H
;
        MOV     A,LV_BUF_0
        MOV     B,#40
        MUL     AB
        ADD     A,LV_BUF_2
        MOV     LV_BUF_2,A
        MOV     A,B
        ADDC    A,LV_BUF_1
        MOV     LV_BUF_1,A
;
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_R
        MOVX    @DPTR,A
;
        CLR     C
        MOV     A,LV_BUF_4
        SUBB    A,LV_BUF_5
        MOV     LV_BUF_4,A
        MOV     A,LV_BUF_3
        SUBB    A,#00H
        MOV     LV_BUF_3,A
        JC      H_LINE_START_1
;

        MOV     A,LV_BUF_4
        MOV     B,#08
        DIV     AB
        XCH     A,B
        XCH     A,LV_BUF_3
        CJNE    A,#01H,H_LINE_LP_1
        MOV     A,B
        ADD     A,#32
        MOV     B,A
H_LINE_LP_1:
        MOV     A,B
        MOV     LV_BUF_4,A
;
        MOV     A,LV_BUF_5
        JZ      H_LINE_LP_2
        CALL    H_LINE_START_2
H_LINE_LP_2:
        MOV     A,LV_BUF_4
        JZ      H_LINE_LP_4
;
H_LINE_LP_3:
        MOV     A,#0FFH
        CALL    H_LINE_START_3
        DJNZ    LV_BUF_4,H_LINE_LP_3
;
H_LINE_LP_4:
        MOV     A,LV_BUF_3
        JNZ     $+3
        RET
;
        MOV     DPTR,#H_LINE_TABLE_2
        MOVC    A,@A+DPTR
        JMP     H_LINE_START_3
;
;
H_LINE_START_1:
        MOV     A,LV_BUF_4
        CPL     A
        INC     A
        MOV     B,A
        MOV     A,LV_BUF_5
        MOV     DPTR,#H_LINE_TABLE_1
        MOVC    A,@A+DPTR
        XCH     A,B
        MOVC    A,@A+DPTR
        XRL     A,B
;
;
H_LINE_START_3:
        MOV     B,A
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
        ORL     A,B
        MOV     B,A
;
        MOV     A,#CSRDIR_L
        MOVX    @DPTR,A
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;
        MOV     A,#CSRDIR_R
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
        MOV     A,B
        MOVX    @DPTR,A
        RET
;
;
H_LINE_START_2:
        MOV     DPTR,#H_LINE_TABLE_1
        MOV     A,LV_BUF_5
        MOVC    A,@A+DPTR
        JMP     H_LINE_START_3
;
;++++++++++++++++++++++++++++++++++++++++++++++++
;
H_LINE_TABLE_1:
        DB      00000000B       ; 0
        DB      00000001B       ; 1
        DB      00000011B       ; 2
        DB      00000111B       ; 3
        DB      00001111B       ; 4
        DB      00011111B       ; 5
        DB      00111111B       ; 6
        DB      01111111B       ; 7
;
H_LINE_TABLE_2:
        DB      00000000B       ; 0
        DB      10000000B       ; 1
        DB      11000000B       ; 2
        DB      11100000B       ; 3
        DB      11110000B       ; 4
        DB      11111000B       ; 5
        DB      11111100B       ; 6
        DB      11111110B       ; 7
;
;
;++++++++++++++++++++++++++++++++++++++++++++++++
;
;
;
V_LINE_D_TABLE:
;                               ; LV_BUF_0   START Y POSITION
       %POP_DPTR                ; LV_BUF_1 : HIGH START X POSITION
                                ; LV_BUF_2 : LOW  START X POSITION
        MOV     R0,#LV_BUF_0    ; LV_BUF_3 : HIGH LINE LENGTH
        INC     DPTR            ; LV_BUF_4 : LOW  LINE LENGTH
        MOV     R7,#05          ; LV_BUF_5 : TEMP. BUFFER
        CALL    LINE_TABLE_LOAD
       %PUSH_DPTR
        CALL    V_LINE_D
       %POP_DPTR
        JMP     LINE_TABLE
;
;
V_LINE_D:
        MOV     A,LV_BUF_2
        MOV     B,#08
        DIV     AB
        XCH     A,B
        MOV     LV_BUF_5,A
        MOV     A,LV_BUF_1
        CJNE    A,#01H,V_LINE_D_LP_0
        MOV     A,B
        ADD     A,#32
        MOV     B,A
V_LINE_D_LP_0:
        MOV     A,B
        MOV     LV_BUF_2,A
        MOV     LV_BUF_1,#00H
;
        MOV     A,LV_BUF_0
        MOV     B,#40
        MUL     AB
        ADD     A,LV_BUF_2
        MOV     LV_BUF_2,A
        MOV     A,B
        ADDC    A,LV_BUF_1
        MOV     LV_BUF_1,A
;
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     DPTR,#V_LINE_TABLE_1
        MOV     A,LV_BUF_5
        MOVC    A,@A+DPTR
;
V_LINE_D_LP_1:
        PUSH    ACC
        MOV     B,A
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;        CPL     A
        ORL     A,B
;        CPL     A
        MOV     B,A
;
        MOV     A,#CSRDIR_U
        MOVX    @DPTR,A
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
        MOV     A,B
;        CPL     A
        MOVX    @DPTR,A
;
        POP     ACC
        DJNZ    LV_BUF_4,V_LINE_D_LP_1
        RET
;++++++++++++++++++++++++++++++++++++++++++++++++
;
V_LINE_CLR:
        MOV     A,LV_BUF_2
        MOV     B,#08
        DIV     AB
        XCH     A,B
        MOV     LV_BUF_5,A
        MOV     A,LV_BUF_1
        CJNE    A,#01H,V_LINE_CLR_LP_0
        MOV     A,B
        ADD     A,#32
        MOV     B,A
V_LINE_CLR_LP_0:
        MOV     A,B
        MOV     LV_BUF_2,A
        MOV     LV_BUF_1,#00H
;
        MOV     A,LV_BUF_0
        MOV     B,#40
        MUL     AB
        ADD     A,LV_BUF_2
        MOV     LV_BUF_2,A
        MOV     A,B
        ADDC    A,LV_BUF_1
        MOV     LV_BUF_1,A
;
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     DPTR,#V_LINE_TABLE_1
        MOV     A,LV_BUF_5
        MOVC    A,@A+DPTR
        CPL     A
;
V_LINE_CLR_LP_1:
        PUSH    ACC
        MOV     B,A
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
        ANL     A,B
        MOV     B,A
;
        MOV     A,#CSRDIR_U
        MOVX    @DPTR,A
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
        MOV     A,B
        MOVX    @DPTR,A
;
        POP     ACC
        DJNZ    LV_BUF_4,V_LINE_CLR_LP_1
        RET
;++++++++++++++++++++++++++++++++++++++++++++++++
;
;
;
V_LINE_U_TABLE:
;                               ; LV_BUF_0   START Y POSITION
       %POP_DPTR                ; LV_BUF_1 : HIGH START X POSITION
                                ; LV_BUF_2 : LOW  START X POSITION
        MOV     R0,#LV_BUF_0    ; LV_BUF_3 : HIGH LINE LENGTH
        INC     DPTR            ; LV_BUF_4 : LOW  LINE LENGTH
        MOV     R7,#05          ; LV_BUF_5 : TEMP. BUFFER
        CALL    LINE_TABLE_LOAD
       %PUSH_DPTR
        CALL    V_LINE_U
       %POP_DPTR
        JMP     LINE_TABLE
;
;
V_LINE_U:
        MOV     A,LV_BUF_2
        MOV     B,#08
        DIV     AB
        XCH     A,B
        MOV     LV_BUF_5,A
        MOV     A,LV_BUF_1
        CJNE    A,#01H,V_LINE_U_LP_0
        MOV     A,B
        ADD     A,#32
        MOV     B,A
V_LINE_U_LP_0:
        MOV     A,B
        MOV     LV_BUF_2,A
        MOV     LV_BUF_1,#00H
;
        MOV     A,LV_BUF_0
        MOV     B,#40
        MUL     AB
        ADD     A,LV_BUF_2
        MOV     LV_BUF_2,A
        MOV     A,B
        ADDC    A,LV_BUF_1
        MOV     LV_BUF_1,A
;
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_U
        MOVX    @DPTR,A
;
        MOV     DPTR,#V_LINE_TABLE_1
        MOV     A,LV_BUF_5
        MOVC    A,@A+DPTR
;
V_LINE_U_LP_1:
        PUSH    ACC
        MOV     B,A
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;        CPL     A
        ORL     A,B
;        CPL     A
        MOV     B,A
;
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
        MOV     A,#MREAD
        MOVX    @DPTR,A
        MOVX    A,@DPTR
;
        MOV     A,#CSRDIR_U
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
        MOV     A,B
;        CPL     A
        MOVX    @DPTR,A
;
        POP     ACC
        DJNZ    LV_BUF_4,V_LINE_U_LP_1
        RET
;
V_LINE_TABLE_1:
        DB      10000000B       ; 0
        DB      01000000B       ; 1
        DB      00100000B       ; 2
        DB      00010000B       ; 3
        DB      00001000B       ; 4
        DB      00000100B       ; 5
        DB      00000010B       ; 6
        DB      00000001B       ; 7
;
;++++++++++++++++++++++++++++++++++++++++++++++++
S_LINE_TABLE:
       %POP_DPTR                ; LV_BUF_0 : START Y1 POSITION
                                ; LV_BUF_1 :  END  Y2 POSITION
        MOV     R0,#LV_BUF_0    ; LV_BUF_2 : HIGH START X1 POSITION
        INC     DPTR
        MOV     R7,#06          ; LV_BUF_3 : LOW  START X1 POSITION
        CALL    LINE_TABLE_LOAD ; LV_BUF_4 : HIGH  END  X2 POSITION
        %PUSH_DPTR              ; LV_BUF_5 : LOW   END  X2 POSITION
                                ; LV_BUF_6 : TEMP. BUFFER
        CALL    S_LINE          ; LV_BUF_7 : TEMP. BUFFER
       %POP_DPTR
        JMP     LINE_TABLE
;
;
S_LINE:
        MOV     LV_BUF_8,#00H
        MOV     A,LV_BUF_0
        CJNE    A,LV_BUF_1,S_LINE_2
;                                ; Y1 = Y2 IS H-LINE
       %COMPARE(LV_BUF_4,LV_BUF_2,2)     ; R1,R0,LP
        JNC     S_H_LINE
;
        MOV     A,LV_BUF_2      ; EXCHANGE START END POINTER
        XCH     A,LV_BUF_4
        MOV     LV_BUF_2,A
        MOV     A,LV_BUF_3
        XCH     A,LV_BUF_5
        MOV     LV_BUF_3,A
;
S_H_LINE:                       ; H_LINE FORMAT ADJUST
        MOV     R0,#LV_BUF_5
        MOV     R1,#LV_BUF_3
        MOV     R7,#02
        CALL    HEX_SUB_STR_LP
        MOV     A,LV_BUF_5
        ADD     A,#01H
        MOV     LV_BUF_5,A
        MOV     A,LV_BUF_4
        ADDC    A,#00H
        MOV     LV_BUF_4,A
        MOV     R0,#LV_BUF_1
        MOV     R1,#LV_BUF_2
        MOV     R7,#04H
        CALL    BLOCKX
        JMP     H_LINE
;
;
S_LINE_2:
        CLR     LINE_FLAG
        JC      S_LINE_3
        SETB    LINE_FLAG
;
S_LINE_3:
       %COMPARE(LV_BUF_2,LV_BUF_4,2)     ; R1,R0,LP
        JNZ     S_LINE_4
;
S_V_LINE:                       ; X1 = X2 IS V-LINE
        JB      LINE_FLAG,S_V_LINE_2
        MOV     A,#01H          ; Y2 - Y1 IS V-LENGTH
        ADD     A,LV_BUF_1
        SUBB    A,LV_BUF_0
        MOV     LV_BUF_4,A      ; V_LINE FORMAT ADJUST
        MOV     LV_BUF_1,LV_BUF_2
        MOV     LV_BUF_2,LV_BUF_3
        JMP     V_LINE_D
;
S_V_LINE_2:
        MOV     A,#01H          ; Y1 - Y2 IS V-LENGTH
        ADD     A,LV_BUF_0
        SUBB    A,LV_BUF_1
        MOV     LV_BUF_4,A      ; V_LINE FORMAT ADJUST
        MOV     LV_BUF_1,LV_BUF_2
        MOV     LV_BUF_2,LV_BUF_3
        JMP     V_LINE_U
;
;
S_LINE_4:
        JC      S_LINE_5        ; IF SO X1 < X2
                                ; X1 > X2
        MOV     A,LV_BUF_2      ; EXCHANGE X1,X2
        XCH     A,LV_BUF_4
        MOV     LV_BUF_2,A
        MOV     A,LV_BUF_3
        XCH     A,LV_BUF_5
        MOV     LV_BUF_3,A
;
        MOV     A,LV_BUF_0      ; EXCHANGE Y1,Y2
        XCH     A,LV_BUF_1
        MOV     LV_BUF_0,A
;
        CPL     LINE_FLAG       ; EXCHANGE FLAG
;
S_LINE_5:
        JNB      LINE_FLAG,$+6
        LJMP    S_LINE_6
;
        CALL    LV_BUF_SAVE
;
        MOV     R0,#LV_BUF_5    ; CALC. X LENGTH
        MOV     R1,#LV_BUF_3
        MOV     R7,#02
        CALL    HEX_SUB_STR_LP
        MOV     LV_BUF_7,LV_BUF_5
        INC     LV_BUF_7        ; X LENGTH SAVE
;
        MOV     A,#01H          ; CALC. Y LENGTH
        ADD     A,LV_BUF_1
        SUBB    A,LV_BUF_0
        MOV     LV_BUF_6,A      ; Y LENGTH SAVE
;
        CJNE    A,LV_BUF_7,$+3
        JC      S_RY_LINE       ; IF SO Y REF.
;
;
        MOV     B,LV_BUF_7      ; X REF.
        DIV     AB              ; CALC. Y LENGTH
        MOV     LV_BUF_6,A
        MOV     LV_BUF_10,B
        MOV     LV_BUF_8,#00H
        MOV     LV_BUF_9,#00H
;
S_RX_LINE_LP:
        CALL    LV_BUF_SAVE_4
        MOV     LV_BUF_4,LV_BUF_6
        MOV     A,LV_BUF_10
        ADD     A,LV_BUF_9
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        ADDC    A,#0H
        MOV     LV_BUF_8,A
        JB      ACC.1,S_RX_LINE_1
        JB      ACC.0,S_RX_LINE_0
        MOV     A,LV_BUF_7
        CLR     C
        RRC     A
        CJNE    A,LV_BUF_9,$+3
        JZ      S_RX_LINE_0
        JNC     S_RX_LINE_1
S_RX_LINE_0:
        CLR     C
        MOV     A,LV_BUF_9
        SUBB    A,LV_BUF_7
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        SUBB    A,#00H
        MOV     LV_BUF_8,A
        INC     LV_BUF_4
;
S_RX_LINE_1:
        PUSH    LV_BUF_4
;
        MOV     LV_BUF_1,LV_BUF_2 ; V_LINE FORMAT ADJUST
        MOV     LV_BUF_2,LV_BUF_3
        CALL    V_LINE_D
;
        POP     B
        CALL    LV_BUF_LOAD_4
;
        MOV     A,#01H          ; X1 POSITION INC.
        ADD     A,LV_BUF_3
        MOV     LV_BUF_3,A
        CLR     A
        ADDC    A,LV_BUF_2
        MOV     LV_BUF_2,A
;
        MOV     A,LV_BUF_0      ; Y1 POSITION ADJUST
        ADD     A,B
        MOV     LV_BUF_0,A
;
        CJNE    A,LV_BUF_1,$+3
        JC      S_RX_LINE_LP    ; IF SO Y1 < Y2
        RET                     ; Y1 => Y2 IS FINISH
;
;
S_RY_LINE:                      ; Y REF. H_LINE
;
        MOV     A,LV_BUF_7      ; CALC. X LENGTH
        MOV     B,LV_BUF_6      ; Y REF.
        DIV     AB
        MOV     LV_BUF_7,A
        MOV     LV_BUF_10,B
        MOV     LV_BUF_8,#00H
        MOV     LV_BUF_9,#00H
;
S_RY_LINE_LP:
        CALL    LV_BUF_SAVE_4
        MOV     LV_BUF_4,LV_BUF_7
        MOV     A,LV_BUF_10
        ADD     A,LV_BUF_9
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        ADDC    A,#00H
        MOV     LV_BUF_8,A
        JB      ACC.1,S_RY_LINE_1
        JB      ACC.0,S_RY_LINE_0
        MOV     A,LV_BUF_6
        CLR     C
        RRC     A
        CJNE    A,LV_BUF_9,$+3
        JZ      S_RY_LINE_0
        JNC     S_RY_LINE_1
S_RY_LINE_0:
        CLR     C
        MOV     A,LV_BUF_9
        SUBB    A,LV_BUF_6
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        SUBB    A,#00H
        MOV     LV_BUF_8,A
        INC     LV_BUF_4
;
S_RY_LINE_1:
        PUSH    LV_BUF_4
                                  ; H_LINE FORMAT ADJUST
        MOV     LV_BUF_1,LV_BUF_2
        MOV     LV_BUF_2,LV_BUF_3
        MOV     LV_BUF_3,#00H
        CALL    H_LINE
;
        POP     B
        CALL    LV_BUF_LOAD_4
        INC     LV_BUF_0        ; Y POSITION INC.
;
        MOV     A,B             ; X POSITION ADJUST
        ADD     A,LV_BUF_3
        MOV     LV_BUF_3,A
        CLR     A
        ADDC    A,LV_BUF_2
        MOV     LV_BUF_2,A
;
        MOV     A,LV_BUF_1
        CJNE    A,LV_BUF_0,$+3
        JNC     S_RY_LINE_LP
        RET
;
;
S_LINE_6:
        CALL    LV_BUF_SAVE     ; CALC. X LENGTH
        MOV     R0,#LV_BUF_5
        MOV     R1,#LV_BUF_3
        MOV     R7,#02
        CALL    HEX_SUB_STR_LP
        MOV     LV_BUF_7,LV_BUF_5
        INC     LV_BUF_7        ; X LENGTH SAVE
        MOV     A,#01H          ; CALC. Y LENGTH
        ADD     A,LV_BUF_0
        SUBB    A,LV_BUF_1
        MOV     LV_BUF_6,A      ; Y LENGTH SAVE
        CJNE    A,LV_BUF_7,$+3
        JC      SN_RY_LINE      ; IF SO Y REF.
;
        MOV     B,LV_BUF_7      ; X REF.
        DIV     AB
        MOV     LV_BUF_6,A
        MOV     LV_BUF_10,B
        MOV     LV_BUF_8,#00H
        MOV     LV_BUF_9,#00H
;
SN_RX_LINE_LP:
        CALL    LV_BUF_SAVE_4
        MOV     LV_BUF_4,LV_BUF_6
        MOV     A,LV_BUF_10
        ADD     A,LV_BUF_9
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        ADDC    A,#00H
        MOV     LV_BUF_8,A
        JB      ACC.1,SN_RX_LINE_1
        JB      ACC.0,SN_RX_LINE_0
        MOV     A,LV_BUF_7
        CLR     C
        RRC     A
        CJNE    A,LV_BUF_9,$+3
        JZ      SN_RX_LINE_0
        JNC     SN_RX_LINE_1
SN_RX_LINE_0:
        CLR     C
        MOV     A,LV_BUF_9
        SUBB    A,LV_BUF_7
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        SUBB    A,#00H
        MOV     LV_BUF_8,A
        INC     LV_BUF_4
SN_RX_LINE_1:
        PUSH    LV_BUF_4
        MOV     LV_BUF_1,LV_BUF_2 ; V_LINE FORMAT ADJUST
        MOV     LV_BUF_2,LV_BUF_3
        CALL    V_LINE_U
;
        POP     B
        CALL    LV_BUF_LOAD_4
        CLR     C               ; Y1 POSITION ADJUST
        MOV     A,LV_BUF_0
        SUBB    A,B
        MOV     LV_BUF_0,A
;
        MOV     A,#01H          ; X1 POSITION INC.
        ADD     A,LV_BUF_3
        MOV     LV_BUF_3,A
        CLR     A
        ADDC    A,LV_BUF_2
        MOV     LV_BUF_2,A
;
        MOV     A,LV_BUF_1
        CJNE    A,LV_BUF_0,$+3
        JC      SN_RX_LINE_LP
        RET
;
SN_RY_LINE:
;
        MOV     A,LV_BUF_7      ; CALC. X LENGTH
        MOV     B,LV_BUF_6
        DIV     AB
        MOV     LV_BUF_7,A
        MOV     LV_BUF_10,B
        MOV     LV_BUF_8,#00H
        MOV     LV_BUF_9,#00H
;
SN_RY_LINE_LP:
        CALL    LV_BUF_SAVE_4
        MOV     LV_BUF_4,LV_BUF_7
        MOV     A,LV_BUF_10
        ADD     A,LV_BUF_9
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        ADDC    A,#00H
        MOV     LV_BUF_8,A
        JB      ACC.1,SN_RY_LINE_1
        JB      ACC.0,SN_RY_LINE_0
        MOV     A,LV_BUF_6
        CLR     C
        RRC     A
        CJNE    A,LV_BUF_9,$+3
        JZ      SN_RY_LINE_0
        JNC     SN_RY_LINE_1
SN_RY_LINE_0:
        CLR     C
        MOV     A,LV_BUF_9
        SUBB    A,LV_BUF_6
        MOV     LV_BUF_9,A
        MOV     A,LV_BUF_8
        SUBB    A,#00H
        MOV     LV_BUF_8,A
        INC     LV_BUF_4
;
SN_RY_LINE_1:
        PUSH    LV_BUF_4
        MOV     LV_BUF_1,LV_BUF_2  ; H_LINE FORMAT ADJUST
        MOV     LV_BUF_2,LV_BUF_3
        MOV     LV_BUF_3,#00H
        CALL    H_LINE
;
        POP     B
        CALL    LV_BUF_LOAD_4
        DEC     LV_BUF_0        ; Y POSITION INC.
;
        MOV     A,B             ; X POSITION ADJUST
        ADD     A,LV_BUF_3
        MOV     LV_BUF_3,A
        CLR     A
        ADDC    A,LV_BUF_2
        MOV     LV_BUF_2,A
;
        MOV     A,LV_BUF_0
        CJNE    A,LV_BUF_1,$+3
        JNC     SN_RY_LINE_LP
        RET
;

;
;
;
LV_BUF_SAVE:
        MOV     R1,#LV_BUF_0
        MOV     R7,#6
        JMP     EX_SAVE_LP
;
LV_BUF_LOAD:
        MOV     R1,#LV_BUF_0
        MOV     R7,#06
        JMP     EX_LOAD_LP
;
;
LV_BUF_SAVE_4:
        MOV     R1,#LV_BUF_0
        MOV     R7,#6
        JMP     EX_SAVE_LP
;
LV_BUF_LOAD_4:
        MOV     R1,#LV_BUF_0
        MOV     R7,#06
        JMP     EX_LOAD_LP
;
;++++++++++++++++++++++++++++++++++++++++++++++++
CURSOR_POSITION_SET:
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRW         ; SET CURSOR ADDR.
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
        MOV     A,LV_BUF_2
        MOVX    @DPTR,A
        MOV     A,LV_BUF_1
        ADD     A,LV_OFFSET_H
        MOVX    @DPTR,A
;
        RET
;
;
;
;++++++++++++++++++++++++++++++++++++++++++++++++
;
;
LINE_TABLE_LOAD:
        CLR     A
        MOVC    A,@A+DPTR
        MOV     @R0,A
        INC     DPTR
        INC     R0
        DJNZ    R7,LINE_TABLE_LOAD
        RET
;
;
;++++++++++++++++++++++++++++++++++++++++++++++++
;
GRADE_BAR:
        MOV     A,WORKBUF+11+2
        JNZ     GRADE_BAR_1     ; IF SO 100 FERCENT
;
        MOV     A,WORKBUF+11+3
        CJNE    A,#44H,$+3      ; MAX 44 FERCENT
        JC      GRADE_BAR_2
GRADE_BAR_1:
        MOV     A,#44H
GRADE_BAR_2:
        JNZ     GRADE_BAR_22
        MOV     A,WORKBUF+11+4
        JNZ     $+3
        RET
;
        MOV     A,#04
        PUSH    ACC
        MOV     R7,#00H
        JMP     GRADE_BAR_23
;
GRADE_BAR_22:
        MOV     R7,A
        ANL     07,#0FH
        SWAP    A
        ANL     A,#0FH
        MOV     B,#10
        MUL     AB
        ADD     A,R7
        MOV     R7,A
        ANL     A,#03H
        PUSH    ACC
        MOV     A,R7
        RR      A
        RR      A
        ANL     A,#3FH
        MOV     R7,A
;
GRADE_BAR_23:
        MOV     DPTR,#GRADE_BAR_TABLE
        MOV     A,R17
        DEC     A
        MOV     B,#02
        MUL     AB
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
        CLR     A
        MOVC    A,@A+DPTR
        MOV     B,A
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,B
        MOV     A,R7
        JZ      GRADE_BAR_33
GRADE_BAR_3:
       %PUSH_DPTR
        MOV     LV_BUF_2,DPL
        MOV     LV_BUF_1,DPH
;
        MOV     LV_OFFSET_H,#HIGH CURSOR_START_2
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
;
        MOV     R6,#10  ;11
        MOV     A,#00FFH
        MOVX    @DPTR,A
        DJNZ    R6,$-3
;
       %POP_DPTR
        INC     DPTR
        DJNZ    R7,GRADE_BAR_3
;
GRADE_BAR_33:
        POP     ACC
        PUSH    DPH
        PUSH    DPL
;
        MOV     LV_BUF_2,DPL
        MOV     LV_BUF_1,DPH
;
        ANL     A,#07H
        MOV     DPTR,#GRADE_BAR_TABLE_1
        MOVC    A,@A+DPTR
        MOV     B,A
;
        MOV     LV_OFFSET_H,#HIGH CURSOR_START_2
        CALL    CURSOR_POSITION_SET
;
        MOV     DPH,#HIGH LCD_INST_ADDR
        MOV     A,#CSRDIR_D
        MOVX    @DPTR,A
;
        MOV     A,#MWRITE
        MOVX    @DPTR,A
        DEC     DPH             ; LCD DATA ADDR.
;
        MOV     R6,#10  ;11
        MOV     A,B
        MOVX    @DPTR,A
        DJNZ    R6,$-3
;
GRADE_BAR_4:
        MOV     DPTR,#0-120
        POP     ACC
        ADD     A,DPL
        MOV     DPL,A
        POP     ACC
        ADDC    A,DPH
        MOV     DPH,A
;        POP     DPL
;        POP     DPH
;        INC     DPTR
        MOV     R1,#WORKBUF+11+2
        MOV     DP_VALUE,#02
        MOV     R5,#21H
        CALL    DSP_CONV_1P
        MOV     R5,#00
        MOV     R6,#02
        CALL    DSP_CONV_1_DP

        MOV     DPTR,#DECIMAL_POINT_VALUE
        MOVX    A,@DPTR
        ANL     A,#03H
        MOV     DP_VALUE,A
        RET
;
;
GRADE_BAR_TABLE_1:
        DB      00000000B
        DB      11000000B
        DB      11110000B
        DB      11111100B
        DB      10000000B
        DB      10000000B
        DB      10000000B
        DB      10000000B
;
GRADE_BAR_TABLE:
        DW      (HSIZE_1*200)+5
        DW      (HSIZE_1*187)+5
        DW      (HSIZE_1*174)+5
        DW      (HSIZE_1*161)+5
        DW      (HSIZE_1*148)+5
        DW      (HSIZE_1*135)+5
        DW      (HSIZE_1*122)+5
        DW      (HSIZE_1*109)+5
        DW      (HSIZE_1*96)+5
        DW      (HSIZE_1*83)+5
        DW      (HSIZE_1*70)+5
;
;
GRADE_SET_LINE:
        MOV     A,CAPACITY      ; DIGIT 1,2,5
        SWAP    A
        ANL     A,#03H
        MOV     B,#2  ; GH1,GL1,INC1,GH2,GL2,INC2,GH3,GL3,INC3,GH4,GL4,INC4
        MUL     AB
        MOV     DPTR,#GRADE_SET_TABLE
        ADD     A,DPL
        MOV     DPL,A
        MOV     A,B
        ADDC    A,DPH
        MOV     DPH,A
        CLR     A
        MOVC    A,@A+DPTR
        MOV     B,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,B
;
        MOV     R0,#GRADE_INC_BUF_2
        MOV     A,@R0
        MOV     B,A
        MOV     R7,#04
GRADE_SET_LINE_1:
        CLR     A
        MOVC    A,@A+DPTR
        CJNE    A,B,GRADE_SET_LINE_2
        JMP     GRADE_SET_LINE_3
;
GRADE_SET_LINE_2:
        INC     DPTR
        INC     DPTR
        INC     DPTR
        DJNZ    R7,GRADE_SET_LINE_1
        RET
;
GRADE_SET_LINE_3:
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        MOV     B,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     DPL,A
        MOV     DPH,B
       %PUSH_DPTR
;
        MOV     WORKBUF,#00H
GRADE_HIGH_CK:
        CLR     A
        MOVC    A,@A+DPTR
        MOV     WORKBUF+1,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     WORKBUF+2,A
       %COMPARE(DH_W_BUF,WORKBUF,3)     ; R1,R0,LP
        JC      GRADE_HIGH_SET
        MOV     A,WORKBUF+1
        CPL     A
        JZ      GRADE_HIGH_SET
        INC     DPTR
        INC     DPTR
        JMP     GRADE_HIGH_CK
;
GRADE_HIGH_SET:
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        CPL     A
        INC     A
        ADD     A,#140  ; 139
;
        MOV     LV_BUF_0,A     ; LV_BUF_0 :      START Y POSITION
        MOV     LV_BUF_1,#00   ; LV_BUF_1 : HIGH START X POSITION
        MOV     LV_BUF_2,#34   ; LV_BUF_2 : LOW  START X POSITION
        MOV     LV_BUF_3,#00   ; LV_BUF_3 : HIGH LINE LENGTH
        MOV     LV_BUF_4,#146  ; LV_BUF_4 : LOW  LINE LENGTH
        MOV     LV_OFFSET_H,#HIGH CURSOR_START_1
        CALL    H_LINE
;
       %POP_DPTR
        MOV     WORKBUF,#00H
GRADE_LOW_CK:
        CLR     A
        MOVC    A,@A+DPTR
        MOV     WORKBUF+1,A
        CLR     A
        INC     DPTR
        MOVC    A,@A+DPTR
        MOV     WORKBUF+2,A
       %COMPARE(DL_W_BUF,WORKBUF,3)     ; R1,R0,LP
        JC      GRADE_LOW_SET
        MOV     A,WORKBUF+1
        CPL     A
        JZ      GRADE_LOW_SET
        INC     DPTR
        INC     DPTR
        JMP     GRADE_LOW_CK
;
GRADE_LOW_SET:
        INC     DPTR
        CLR     A
        MOVC    A,@A+DPTR
        ADD     A,#139
;
        MOV     LV_BUF_0,A     ; LV_BUF_0 :      START Y POSITION
        MOV     LV_BUF_1,#00   ; LV_BUF_1 : HIGH START X POSITION
        MOV     LV_BUF_2,#34   ; LV_BUF_2 : LOW  START X POSITION
        MOV     LV_BUF_3,#00   ; LV_BUF_3 : HIGH LINE LENGTH
        MOV     LV_BUF_4,#146  ; LV_BUF_4 : LOW  LINE LENGTH
        MOV     LV_OFFSET_H,#HIGH CURSOR_START_1
        JMP     H_LINE
;
;
GRADE_SET_TABLE:
        DW      GRADE_SET_TABLE_1D
        DW      GRADE_SET_TABLE_1D
        DW      GRADE_SET_TABLE_2D
        DW      GRADE_SET_TABLE_5D
;
GRADE_SET_TABLE_1D:
        DB      01
        DW      GRADE_SET_TABLE_1_1
        DB      03
        DW      GRADE_SET_TABLE_1_3
        DB      05
        DW      GRADE_SET_TABLE_1_5
        DB      07
        DW      GRADE_SET_TABLE_1_7
;
GRADE_SET_TABLE_2D:
        DB      02
        DW      GRADE_SET_TABLE_2_1
        DB      06
        DW      GRADE_SET_TABLE_2_3
        DB      10H
        DW      GRADE_SET_TABLE_2_5
        DB      14H
        DW      GRADE_SET_TABLE_2_7
;
GRADE_SET_TABLE_5D:
        DB      05H
        DW      GRADE_SET_TABLE_5_1
        DB      15H
        DW      GRADE_SET_TABLE_5_3
        DB      25H
        DW      GRADE_SET_TABLE_5_5
        DB      35H
        DW      GRADE_SET_TABLE_5_7
;
GRADE_SET_TABLE_1_1:
        DB      0H,1H,7
        DB      0H,2H,20
        DB      0H,3H,33
        DB      0H,4H,46
        DB      0FFH,0FFH,59
;

GRADE_SET_TABLE_1_3:
        DB      0H,1H,3
        DB      0H,2H,7
        DB      0H,4H,14
        DB      0H,5H,20
        DB      0H,7H,27
        DB      0H,8H,33
        DB      0H,10H,40
        DB      0H,11H,46
        DB      0H,13H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_1_5:
        DB      0H,2H,3
        DB      0H,3H,7
        DB      0H,7H,14
        DB      0H,8H,20
        DB      0H,12H,27
        DB      0H,13H,33
        DB      0H,17H,40
        DB      0H,18H,46
        DB      0H,22H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_1_7:
        DB      0H,3H,3
        DB      0H,4H,7
        DB      0H,10H,14
        DB      0H,11H,20
        DB      0H,17H,27
        DB      0H,18H,33
        DB      0H,24H,40
        DB      0H,25H,46
        DB      0H,31H,53
        DB      0FFH,0FFH,59
;
;
GRADE_SET_TABLE_2_1:
        DB      0H,2H,7
        DB      0H,4H,20
        DB      0H,6H,33
        DB      0H,8H,46
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_2_3:
        DB      0H,2H,3
        DB      0H,4H,7
        DB      0H,8H,14
        DB      0H,10H,20
        DB      0H,14H,27
        DB      0H,16H,33
        DB      0H,20H,40
        DB      0H,22H,46
        DB      0H,26H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_2_5:
        DB      0H,4H,3
        DB      0H,6H,7
        DB      0H,14H,14
        DB      0H,16H,20
        DB      0H,24H,27
        DB      0H,26H,33
        DB      0H,34H,40
        DB      0H,36H,46
        DB      0H,44H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_2_7:
        DB      0H,6H,3
        DB      0H,8H,7
        DB      0H,20H,14
        DB      0H,22H,20
        DB      0H,34H,27
        DB      0H,36H,33
        DB      0H,48H,40
        DB      0H,50H,46
        DB      0H,62H,53
        DB      0FFH,0FFH,59
;
;
GRADE_SET_TABLE_5_1:
        DB      0H,5H,7
        DB      0H,10H,20
        DB      0H,15H,33
        DB      0H,20H,46
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_5_3:
        DB      0H,5H,3
        DB      0H,10H,7
        DB      0H,20H,14
        DB      0H,25H,20
        DB      0H,35H,27
        DB      0H,40H,33
        DB      0H,50H,40
        DB      0H,55H,46
        DB      0H,65H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_5_5:
        DB      0H,10H,3
        DB      0H,15H,7
        DB      0H,35H,14
        DB      0H,40H,20
        DB      0H,60H,27
        DB      0H,65H,33
        DB      0H,85H,40
        DB      0H,90H,46
        DB      1H,10H,53
        DB      0FFH,0FFH,59
;
GRADE_SET_TABLE_5_7:
        DB      0H,15H,3
        DB      0H,20H,7
        DB      0H,50H,14
        DB      0H,55H,20
        DB      0H,85H,27
        DB      0H,90H,33
        DB      1H,20H,40
        DB      1H,25H,46
        DB      1H,55H,53
        DB      0FFH,0FFH,59
;
;--------------------------------------
;               VER 3.21
PASSWORD_1:
        MOV     R0,#KEY_BUF
        CALL    STRCLR
        JB      PASSWORD_FLAG,PASS_DIRECT
        MOV     NUMKTIM,#00
        MOV     R3,#HIGH ((HSIZE_1*150)+14)
        MOV     R4,#LOW ((HSIZE_1*150)+14)
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     R3,#HIGH ((HSIZE_1*150)+16)
        MOV     R4,#LOW ((HSIZE_1*150)+16)
PASSWORD_1_1:
        PUSH    R04
        PUSH    R03
        CALL    KEY_IN_PASS
        POP     R03
        POP     R04
        MOV     A,R6
        CJNE    A,#0AH,PASSWORD_1_4 ; check CLEAR key
        CALL    BEEP
        JMP     PASSWORD_1
;
PASSWORD_1_4:
        ANL     A,#0F0H
        JZ      PASSWORD_1_2
        CALL    BEEP
        MOV     A,R6
        CJNE    A,#20H,PASSWORD_1_1
;
        MOV     WORKBUF,#00
        MOV     WORKBUF+1,#50H  ; VER 1.19_3
        MOV     WORKBUF+2,#51H
       %COMPARE(KEY_BUF,WORKBUF,3)     ; R1,R0,LP
        JNZ     PASSWORD_1_NG
        SETB    PASSWORD_FLAG
PASS_DIRECT:
        MOV     SCREEN_MODE_BUF,#16
        MOV     DPH,#HIGH POSITION_BACK_UP_BUF
        MOV     A,SCREEN_MODE_BUF
        MOV     DPL,A
        MOVX    A,@DPTR
;////////////////////////
;       VER BUG
;        CLR     A
;        MOVX    @DPTR,A
;////////////////////////
        MOV     POSITION_BUF,A
        RET
;
PASSWORD_1_2:
        CALL    NUMBER_KEY
        MOV     A,#LOW ((HSIZE_1*150)+16+10)
        CJNE    A,R04,PASSWORD_1_3
        JMP     PASSWORD_1_1
PASSWORD_1_3:
        MOV     A,#'*'
        CALL    DSP_ASCII_OUT_2
        JMP     PASSWORD_1_1
;
PASSWORD_1_NG:
        MOV     SCREEN_MODE_BUF,#11
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        JMP     DISPLAY_SCREEN
;
;--------------------------------------
PASSWORD_2:        ; VER password
        MOV     R0,#KEY_BUF
        CALL    STRCLR
        MOV     NUMKTIM,#00
        JB      PASSWORD_FLAG,PASS_DIRECT_2
        JB      PASSWORD_FLAG_2,PASS_DIRECT_2
        MOV     R3,#HIGH ((HSIZE_1*150)+14)
        MOV     R4,#LOW ((HSIZE_1*150)+14)
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     R3,#HIGH ((HSIZE_1*150)+16)
        MOV     R4,#LOW ((HSIZE_1*150)+16)
PASSWORD_2_1:
        PUSH    R04
        PUSH    R03
        CALL    KEY_IN_PASS
        POP     R03
        POP     R04
        MOV     A,R6
        CJNE    A,#0AH,PASSWORD_2_4 ; check CLEAR key
        CALL    BEEP
        JMP     PASSWORD_2
;
PASSWORD_2_4:
        ANL     A,#0F0H
        JZ      PASSWORD_2_2
        CALL    BEEP
        MOV     A,R6
        CJNE    A,#20H,PASSWORD_2_1
;
        MOV     WORKBUF,#00
        MOV     WORKBUF+1,#50H  ; VER 1.19_3
        MOV     WORKBUF+2,#51H
       %COMPARE(KEY_BUF,WORKBUF,3)     ; R1,R0,LP
        JNZ     PASSWORD_2_NG
        SETB    PASSWORD_FLAG_2
PASS_DIRECT_2:
        MOV     SCREEN_MODE_BUF,#25
        RET
;
PASSWORD_2_2:
        CALL    NUMBER_KEY
        MOV     A,#LOW ((HSIZE_1*150)+16+10)
        CJNE    A,R04,PASSWORD_2_3
        JMP     PASSWORD_2_1
PASSWORD_2_3:
        MOV     A,#'*'
        CALL    DSP_ASCII_OUT_2
        JMP     PASSWORD_2_1
;
PASSWORD_2_NG:
        MOV     SCREEN_MODE_BUF,#11
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        JMP     DISPLAY_SCREEN
;
;--------------------------------------
PASSWORD_3:       ; VER password
        MOV     R0,#KEY_BUF
        CALL    STRCLR
        MOV     NUMKTIM,#00
        JB      PASSWORD_FLAG,PASS_DIRECT_3
        JB      PASSWORD_FLAG_2,PASS_DIRECT_3
        MOV     R3,#HIGH ((HSIZE_1*150)+14)
        MOV     R4,#LOW ((HSIZE_1*150)+14)
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#'?'
        CALL    DSP_ASCII_OUT_2
        MOV     A,#' '
        CALL    DSP_ASCII_OUT_2
        MOV     R3,#HIGH ((HSIZE_1*150)+16)
        MOV     R4,#LOW ((HSIZE_1*150)+16)
PASSWORD_3_1:
        PUSH    R04
        PUSH    R03
        CALL    KEY_IN_PASS
        POP     R03
        POP     R04
        MOV     A,R6
        CJNE    A,#0AH,PASSWORD_3_4 ; check CLEAR key
        CALL    BEEP
        JMP     PASSWORD_3
;
PASSWORD_3_4:
        ANL     A,#0F0H
        JZ      PASSWORD_3_2
        CALL    BEEP
        MOV     A,R6
        CJNE    A,#20H,PASSWORD_3_1
;
        MOV     WORKBUF,#00
        MOV     WORKBUF+1,#50H  ; VER 1.19_3
        MOV     WORKBUF+2,#51H
       %COMPARE(KEY_BUF,WORKBUF,3)     ; R1,R0,LP
        JNZ     PASSWORD_3_NG
        SETB    PASSWORD_FLAG_2
PASS_DIRECT_3:
        MOV     SCREEN_MODE_BUF,#5
        MOV     DPH,#HIGH POSITION_BACK_UP_BUF
        MOV     A,SCREEN_MODE_BUF
        MOV     DPL,A
        MOVX    A,@DPTR
        MOV     POSITION_BUF,A
        RET
;
PASSWORD_3_2:
        CALL    NUMBER_KEY
        MOV     A,#LOW ((HSIZE_1*150)+16+10)
        CJNE    A,R04,PASSWORD_3_3
        JMP     PASSWORD_3_1
PASSWORD_3_3:
        MOV     A,#'*'
        CALL    DSP_ASCII_OUT_2
        JMP     PASSWORD_3_1
;
PASSWORD_3_NG:
        MOV     SCREEN_MODE_BUF,#10
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        POP     ACC
        JMP     DISPLAY_SCREEN
;
;--------------------------------------
;
REMOTE_IN_PUT_CHECK:
        MOV     DPTR,#REMOTE_VALUE
        MOVX    A,@DPTR
        JZ      REMOTE_IN_PUT_CHECK_LEVEL
;
        MOV     DPTR,#PORT_PHOTO_IN1
        MOVX    A,@DPTR
        JNB     ACC.0,REMOTE_IN_TOGGLE
        JB      REMOTE_OPERATE_FLAG,REMOTE_OFF_TOGGLE
REMOTE_IN_PUT_CHECK_RET:
        RET
;
REMOTE_IN_TOGGLE:
        JB      REMOTE_OPERATE_FLAG,REMOTE_IN_PUT_CHECK_RET
        MOV     R7,#00
        DJNZ    R7,$
        MOVX    A,@DPTR
        JB      ACC.0,REMOTE_IN_PUT_CHECK_RET
        SETB    REMOTE_OPERATE_FLAG
        JMP     OPERATE
;
REMOTE_OFF_TOGGLE:
        MOV     R7,#00
        DJNZ    R7,$
        MOVX    A,@DPTR
        JNB     ACC.0,REMOTE_IN_PUT_CHECK_RET
        CLR     REMOTE_OPERATE_FLAG
        RET
;
REMOTE_IN_PUT_CHECK_LEVEL:                ; VER 2.04
        MOV     DPTR,#PORT_PHOTO_IN1
        MOVX    A,@DPTR
        JB      ACC.0,REMOTE_IN_LEVEL
        JB      REMOTE_OPERATE_FLAG,REMOTE_OFF_LEVEL
        RET
;
REMOTE_IN_LEVEL:
        JB      REMOTE_OPERATE_FLAG,REMOTE_IN_PUT_CHECK_RET
        MOV     R7,#00
        DJNZ    R7,$
        MOVX    A,@DPTR
        JNB     ACC.0,REMOTE_IN_PUT_CHECK_RET
        SETB    REMOTE_OPERATE_FLAG
        SETB    OPERATE_FLAG
        JMP     MOTOR_ON
;
REMOTE_OFF_LEVEL:
        MOV     R7,#00
        DJNZ    R7,$
        MOVX    A,@DPTR
        JB      ACC.0,REMOTE_IN_PUT_CHECK_RET
        CLR     REMOTE_OPERATE_FLAG
        CLR     OPERATE_FLAG
        JMP     MOTOR_OFF
;
       END
