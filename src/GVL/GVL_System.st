VAR_GLOBAL
    // ============================================================
    // GVL_System - 系統全域變數
    // ============================================================

    // --- 系統狀態 ---
    g_bSystemRunning    : BOOL := FALSE;    // 系統運行中
    g_bAlarmActive      : BOOL := FALSE;    // 警報啟動
    g_nOperationMode    : INT := 0;         // 操作模式: 0=手動, 1=自動, 2=維護

    // --- 數位輸入 (DI) ---
    g_bDI_StartButton   : BOOL;             // 啟動按鈕
    g_bDI_StopButton    : BOOL;             // 停止按鈕
    g_bDI_EStop         : BOOL;             // 緊急停止
    g_bDI_DoorSwitch    : BOOL;             // 門開關

    // --- 數位輸出 (DO) ---
    g_bDO_RunLamp       : BOOL;             // 運行指示燈
    g_bDO_AlarmLamp     : BOOL;             // 警報指示燈
    g_bDO_Buzzer        : BOOL;             // 蜂鳴器

    // --- 類比輸入 (AI) ---
    g_nAI_Temperature   : INT;              // 溫度感測器原始值
    g_nAI_Pressure      : INT;              // 壓力感測器原始值
    g_nAI_FlowRate      : INT;              // 流量感測器原始值

    // --- 類比輸出 (AO) ---
    g_nAO_SpeedRef      : INT;              // 速度參考輸出
    g_nAO_ValvePos      : INT;              // 閥門位置輸出

    // --- 工程單位值 ---
    g_rTemperature      : REAL;             // 溫度 (°C)
    g_rPressure         : REAL;             // 壓力 (bar)
    g_rFlowRate         : REAL;             // 流量 (L/min)
END_VAR
