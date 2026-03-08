FUNCTION FC_ScaleAnalog : REAL
VAR_INPUT
    nRawValue   : INT;      // 原始 ADC 值
    nRawMin     : INT;      // 原始最小值 (例如 0)
    nRawMax     : INT;      // 原始最大值 (例如 27648)
    rEngMin     : REAL;     // 工程單位最小值
    rEngMax     : REAL;     // 工程單位最大值
END_VAR

// ============================================================
// FC_ScaleAnalog - 類比訊號縮放函式
// 將原始 ADC 值轉換為工程單位值
// ============================================================

IF nRawMax <> nRawMin THEN
    FC_ScaleAnalog := rEngMin +
        (INT_TO_REAL(nRawValue - nRawMin) / INT_TO_REAL(nRawMax - nRawMin)) *
        (rEngMax - rEngMin);
ELSE
    FC_ScaleAnalog := rEngMin;
END_IF

// 範圍限制
IF FC_ScaleAnalog < rEngMin THEN
    FC_ScaleAnalog := rEngMin;
ELSIF FC_ScaleAnalog > rEngMax THEN
    FC_ScaleAnalog := rEngMax;
END_IF
