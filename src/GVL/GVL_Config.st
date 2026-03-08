VAR_GLOBAL CONSTANT
    // ============================================================
    // GVL_Config - 系統設定常數
    // ============================================================

    // --- 類比訊號範圍 ---
    c_nADC_MIN          : INT := 0;         // ADC 最小值
    c_nADC_MAX          : INT := 27648;     // ADC 最大值 (S7 標準)

    // --- 溫度範圍 ---
    c_rTEMP_MIN         : REAL := 0.0;      // 溫度最小值 (°C)
    c_rTEMP_MAX         : REAL := 200.0;    // 溫度最大值 (°C)
    c_rTEMP_ALARM_HIGH  : REAL := 180.0;    // 溫度高警報值 (°C)
    c_rTEMP_ALARM_LOW   : REAL := 5.0;      // 溫度低警報值 (°C)

    // --- 壓力範圍 ---
    c_rPRESS_MIN        : REAL := 0.0;      // 壓力最小值 (bar)
    c_rPRESS_MAX        : REAL := 10.0;     // 壓力最大值 (bar)
    c_rPRESS_ALARM_HIGH : REAL := 8.5;      // 壓力高警報值 (bar)

    // --- 流量範圍 ---
    c_rFLOW_MIN         : REAL := 0.0;      // 流量最小值 (L/min)
    c_rFLOW_MAX         : REAL := 500.0;    // 流量最大值 (L/min)

    // --- 計時器預設 ---
    c_tSTART_DELAY      : TIME := T#2S;     // 啟動延時
    c_tSTOP_DELAY       : TIME := T#1S;     // 停止延時
    c_tALARM_DELAY      : TIME := T#5S;     // 警報延時
END_VAR
