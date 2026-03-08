PROGRAM MAIN
VAR
    // 系統狀態
    bSystemReady    : BOOL := FALSE;
    bStartCommand   : BOOL := FALSE;
    bStopCommand    : BOOL := FALSE;
    bEmergencyStop  : BOOL := FALSE;

    // 運行狀態
    nState          : INT := 0;
    nCycleCount     : UDINT := 0;

    // 計時器
    tonStartDelay   : TON;
    tonCycleTimer   : TON;
END_VAR

// ============================================================
// MAIN 程式 - 主控制邏輯
// ============================================================

// 緊急停止優先處理
IF bEmergencyStop THEN
    nState := 0;
    bSystemReady := FALSE;
    RETURN;
END_IF

// 狀態機
CASE nState OF
    0: // 初始化狀態
        bSystemReady := FALSE;
        tonStartDelay(IN := TRUE, PT := T#2S);
        IF tonStartDelay.Q THEN
            tonStartDelay(IN := FALSE);
            nState := 10;
        END_IF

    10: // 待機狀態
        bSystemReady := TRUE;
        IF bStartCommand THEN
            bStartCommand := FALSE;
            nState := 20;
        END_IF

    20: // 運行狀態
        nCycleCount := nCycleCount + 1;

        tonCycleTimer(IN := TRUE, PT := T#1S);
        IF tonCycleTimer.Q THEN
            tonCycleTimer(IN := FALSE);
        END_IF

        IF bStopCommand THEN
            bStopCommand := FALSE;
            nState := 30;
        END_IF

    30: // 停止狀態
        nState := 10;

ELSE
    // 未知狀態，回到初始化
    nState := 0;
END_CASE
