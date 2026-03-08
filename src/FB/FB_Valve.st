FUNCTION_BLOCK FB_Valve
VAR_INPUT
    bOpen       : BOOL;     // 開啟命令
    bClose      : BOOL;     // 關閉命令
    bFbkOpen    : BOOL;     // 開啟位置回饋
    bFbkClose   : BOOL;     // 關閉位置回饋
    tTimeout    : TIME := T#10S;  // 動作超時時間
END_VAR

VAR_OUTPUT
    bIsOpen     : BOOL;     // 閥門已開啟
    bIsClosed   : BOOL;     // 閥門已關閉
    bMoving     : BOOL;     // 閥門動作中
    bFault      : BOOL;     // 故障
    nStatus     : INT;      // 狀態碼
END_VAR

VAR
    tonTimeout  : TON;      // 超時計時器
    bCmdOpen    : BOOL;     // 內部開啟命令
END_VAR

// ============================================================
// FB_Valve - 閥門控制功能塊
// ============================================================

// 更新位置狀態
bIsOpen := bFbkOpen AND NOT bFbkClose;
bIsClosed := bFbkClose AND NOT bFbkOpen;

// 命令處理 (開優先)
IF bOpen AND NOT bClose THEN
    bCmdOpen := TRUE;
ELSIF bClose AND NOT bOpen THEN
    bCmdOpen := FALSE;
END_IF

// 動作中判斷
bMoving := (bCmdOpen AND NOT bIsOpen) OR (NOT bCmdOpen AND NOT bIsClosed);

// 超時檢測
tonTimeout(IN := bMoving, PT := tTimeout);
IF tonTimeout.Q THEN
    bFault := TRUE;
    nStatus := 99;
END_IF

// 狀態輸出
IF bFault THEN
    nStatus := 99;
ELSIF bIsOpen THEN
    nStatus := 2;
ELSIF bIsClosed THEN
    nStatus := 0;
ELSIF bMoving THEN
    nStatus := 1;
END_IF
