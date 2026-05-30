{{ config(
    materialized='view' 
) }}
-- config 區塊告訴 dbt：請把這個結果建立成一個 View（而不是 Table）

SELECT 
    "Date" AS TRADE_DATE,
    "Code" AS STOCK_ID,          
    "Name" AS STOCK_NAME,
    
    -- 清洗成交量與成交金額
    TRY_TO_NUMBER(REPLACE("TradeVolume", ',', '')) AS TRADE_VOLUME_SHARES,
    TRY_TO_NUMBER(REPLACE("TradeValue", ',', '')) AS TRADE_VALUE_TWD,
    TRY_TO_NUMBER(REPLACE("Transaction", ',', '')) AS TRANSACTION_COUNT,
    
    -- 清洗股價
    TRY_TO_DOUBLE(REPLACE("OpeningPrice", ',', '')) AS OPEN_PRICE,
    TRY_TO_DOUBLE(REPLACE("HighestPrice", ',', '')) AS HIGH_PRICE,
    TRY_TO_DOUBLE(REPLACE("LowestPrice", ',', '')) AS LOW_PRICE,
    TRY_TO_DOUBLE(REPLACE("ClosingPrice", ',', '')) AS CLOSE_PRICE,
    TRY_TO_DOUBLE(REPLACE("Change", ',', '')) AS PRICE_CHANGE


FROM {{ source('raw_stock_data', 'TWSE_PURE_STOCKS') }}