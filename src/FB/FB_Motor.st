FUNCTION_BLOCK FB_Motor
VAR_INPUT
    bStart      : BOOL;     // 啟動命令
    bStop       : BOOL;     // 停止命令
    bReset      : BOOL;     // 重置故障
    rSpeedRef   : REAL;     // 速度設定值 (0.0 ~ 100.0 %)
END_VAR

VAR_OUTPUT
    bRunning    : BOOL;     // 馬達運行中
    bFault      : BOOL;     // 故障狀態
    rActSpeed   : REAL;     // 實際速度
    nStatus     : INT;      // 狀態碼: 0=停止, 1=啟動中, 2=運行, 3=停止中, 99=故障
END_VAR

VAR
    tonStartup  : TON;      // 啟動延時
    tonShutdown : TON;      // 停止延時
    rTargetSpd  : REAL;     // 目標速度
END_VAR

// ============================================================
// FB_Motor - 馬達控制功能塊
// ============================================================

// 故障重置
IF bReset AND bFault THEN
    bFault := FALSE;
    nStatus := 0;
END_IF

// 故障時不允許操作
IF bFault THEN
    nStatus := 99;
    bRunning := FALSE;
    rActSpeed := 0.0;
    RETURN;
END_IF

// 速度限制
IF rSpeedRef < 0.0 THEN
    rTargetSpd := 0.0;
ELSIF rSpeedRef > 100.0 THEN
    rTargetSpd := 100.0;
ELSE
    rTargetSpd := rSpeedRef;
END_IF

// 狀態控制
CASE nStatus OF
    0: // 停止狀態
        bRunning := FALSE;
        rActSpeed := 0.0;
        tonStartup(IN := FALSE);

        IF bStart AND NOT bStop THEN
            nStatus := 1;
        END_IF

    1: // 啟動中
        tonStartup(IN := TRUE, PT := T#3S);
        // 速度漸增
        rActSpeed := rTargetSpd * (tonStartup.ET / T#3S);

        IF tonStartup.Q THEN
            tonStartup(IN := FALSE);
            nStatus := 2;
        END_IF

        IF bStop THEN
            nStatus := 3;
        END_IF

    2: // 運行中
        bRunning := TRUE;
        rActSpeed := rTargetSpd;

        IF bStop THEN
            nStatus := 3;
        END_IF

    3: // 停止中
        tonShutdown(IN := TRUE, PT := T#2S);
        rActSpeed := rTargetSpd * (1.0 - (tonShutdown.ET / T#2S));

        IF tonShutdown.Q THEN
            tonShutdown(IN := FALSE);
            nStatus := 0;
        END_IF

ELSE
    nStatus := 0;
END_CASE
