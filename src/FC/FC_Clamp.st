FUNCTION FC_Clamp : REAL
VAR_INPUT
    rValue  : REAL;     // 輸入值
    rMin    : REAL;     // 最小限制值
    rMax    : REAL;     // 最大限制值
END_VAR

// ============================================================
// FC_Clamp - 數值限幅函式
// 將輸入值限制在 [rMin, rMax] 範圍內
// ============================================================

IF rValue < rMin THEN
    FC_Clamp := rMin;
ELSIF rValue > rMax THEN
    FC_Clamp := rMax;
ELSE
    FC_Clamp := rValue;
END_IF
