TYPE DUT_MotorData :
STRUCT
    // ============================================================
    // DUT_MotorData - 馬達資料結構
    // ============================================================
    sName       : STRING(32);   // 馬達名稱
    bRunning    : BOOL;         // 運行狀態
    bFault      : BOOL;         // 故障狀態
    rSpeed      : REAL;         // 目前速度 (%)
    rCurrent    : REAL;         // 電流 (A)
    nRunHours   : UDINT;        // 累計運行時數
    nStartCount : UDINT;        // 累計啟動次數
    nStatus     : INT;          // 狀態碼
END_STRUCT
END_TYPE
