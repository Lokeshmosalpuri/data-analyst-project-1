# Project 1: Online Retail - Price vs Demand Analysis

## Sawal
Kya products ki price badhne par unki quantity (demand) kam hoti hai? Kaunse products price-sensitive hain, aur kaunse nahi?

## Data
- **Source:** Online Retail II (UCI), Kaggle par public dataset
- **Period:** 2009-12-01 se 2011-12-09 (2 saal)
- **Raw rows:** 1,067,371
- **Cleaned rows:** 1,061,164
- **Ye file repository mein nahi hai** (bahut badi hai, 15 MB). Kaggle se download karein.

## Cleaning rules
1. Description khaali wali rows hataayi (product ka naam nahi).
2. Price 0 wali rows hataayi.
3. Cancellations (Invoice `C` se shuru) hatayi nahi, `Is_Cancelled` column mein mark kiya, aur analysis mein `Is_Cancelled = 'False'` se filter kiya.
4. `InvoiceDate` ko date type mein badla.
5. `Sale = Quantity × Price` banaya.
6. Customer ID is project mein use nahi hua, isliye uski missing values se farak nahi padta.

Cleaning code: `python/clean_retail.py`

## Tools
- Python (Pandas): data cleaning
- SQL (SQLite, DB Browser for SQLite): analysis queries
- Power BI: dashboard (agla step)

## Method
1. Data check: `info()`, `isna()`, missing values aur galat values dekhi.
2. Cleaning: upar ke rules.
3. SQL se product-wise sale aur quantity nikali.
4. Ek product (WHITE HANGING HEART) ki price-wise quantity dekhi.
5. Kuch top products ka price-wise average quantity per invoice line dekha.

Sabhi queries: `sql/product_analysis.sql`

## Important terms
- **Invoice line:** bill mein ek product ki ek entry. Ek bill mein kai lines ho sakti hain.
- **Average quantity per line:** us product ki ek bill mein average quantity.

## Findings (ab tak)
1. **Top products:** WORLD WAR 2 GLIDERS (110,138 quantity), WHITE HANGING HEART (96,086), ASSORTED COLOUR BIRD ORNAMENT (81,809).
2. **Bulk buyers ka asar:** WHITE HANGING HEART par price 2.55 par avg quantity per line 54 hai, jabki 2.95 par 6.7. Ye average ko bigaadta hai.
3. **Price-sensitive products:** WORLD WAR 2 GLIDERS (0.18 se 0.63 price par quantity 1008 se 5.5 tak girti hai), ASSORTED COLOUR BIRD ORNAMENT (1.45 se 3.19 par 210 se 9 tak girti hai).
4. **Mixed pattern:** JUMBO BAG RED RETROSPOT, WHITE HANGING HEART, POPCORN HOLDER.
5. **Koi saaf pattern nahi:** PACK OF 72 RETRO SPOT CAKE CASES.

## Niskarsh (conclusion)
Price aur quantity ka rishta **sab products par ek jaisa nahi hai**. Kuch products price ke prati sensitive hain, kuch nahi. Product type aur bulk buyers bhi asar daalte hain. Isliye sab products par ek hi rule lagana galat hoga.

## Limitations
- Average quantity per line bulk orders se prabhavit hota hai.
- Price aur time (discount, season) alag-alag nahi kiye gaye.
- Product type directly data mein nahi hai, isliye uska asar seedha naapa nahi gaya.
- Price aur quantity ka rishta causation nahi hai.

## Next steps
- Har product ke liye correlation (price vs quantity) nikalna.
- Power BI dashboard banana.
- Bulk orders ko alag karke dobara dekhna.
