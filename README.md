# PLC-ST-Project

PLC 結構化文字 (Structured Text) 專案

## 專案結構

```
PLC-ST-Project/
├── src/
│   ├── PRG/            # 程式 (Programs)
│   │   └── MAIN.st     # 主程式 - 狀態機控制邏輯
│   ├── FB/             # 功能塊 (Function Blocks)
│   │   ├── FB_Motor.st # 馬達控制功能塊
│   │   └── FB_Valve.st # 閥門控制功能塊
│   ├── FC/             # 函式 (Functions)
│   │   ├── FC_ScaleAnalog.st  # 類比訊號縮放
│   │   └── FC_Clamp.st       # 數值限幅
│   ├── GVL/            # 全域變數清單 (Global Variable Lists)
│   │   ├── GVL_System.st     # 系統全域變數 (I/O、狀態)
│   │   └── GVL_Config.st     # 系統設定常數
│   └── DUT/            # 資料型態 (Data Unit Types)
│       └── DUT_MotorData.st  # 馬達資料結構
├── docs/               # 文件資料
├── tests/              # 測試檔案
└── README.md
```

## 模組說明

| 模組 | 類型 | 說明 |
|------|------|------|
| MAIN | PRG | 主控制程式，包含狀態機邏輯 |
| FB_Motor | FB | 馬達控制：啟動/停止/故障處理/速度控制 |
| FB_Valve | FB | 閥門控制：開/關/超時偵測 |
| FC_ScaleAnalog | FC | 類比訊號 ADC 原始值轉工程單位 |
| FC_Clamp | FC | 數值限幅函式 |
| GVL_System | GVL | 系統 I/O 及狀態變數 |
| GVL_Config | GVL | 系統參數常數設定 |
| DUT_MotorData | DUT | 馬達資料結構定義 |

## 命名規範

- **程式 (PRG)**: `MAIN`, `PRG_xxx`
- **功能塊 (FB)**: `FB_` 前綴，如 `FB_Motor`
- **函式 (FC)**: `FC_` 前綴，如 `FC_ScaleAnalog`
- **全域變數 (GVL)**: `GVL_` 前綴，變數名稱使用 `g_` 前綴
- **資料型態 (DUT)**: `DUT_` 前綴
- **常數**: `c_` 前綴
- **變數命名**: 匈牙利命名法
  - `b` = BOOL, `n` = INT/UINT/DINT, `r` = REAL, `s` = STRING, `t` = TIME, `ton` = TON

## 適用平台

本專案的結構化文字程式碼符合 IEC 61131-3 標準，可適用於：
- CODESYS
- Beckhoff TwinCAT
- Siemens TIA Portal (SCL)
- Allen-Bradley Studio 5000
- 其他支援 IEC 61131-3 ST 的 PLC 開發環境
