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


6. **Correlation (price vs quantity), product-wise:** 500+ lines wale products mein se top 20 sabse negative correlation wale products mein -0.35 se -0.70 tak ka rishta mila. Matlab in products mein price badhne par quantity girti hai. StockCode `21498` mein sabse mazboot rishta hai (-0.70).
   - DOT (postage) ko hataya, kyunki uski quantity hamesha 1 hai aur correlation nikal hi nahi sakta.

   - Top negative products ke naam: RED SPOTS WRAP (21498), ROBOT BIRTHDAY CARD (22037), VINTAGE KID DOLLY CARD (21508), PENNY FARTHING BIRTHDAY CARD (22028), COWBOYS AND INDIANS BIRTHDAY CARD (21509), SLEEPING CAT ERASERS (16237), GIN & TONIC DIET GREETING CARD (21519), HANGING HEART+MIRROR (22227), RECORD FRAME 7" (22041), ELEPHANT BIRTHDAY CARD (21507), WOODEN TREE CHRISTMAS (22579), GLASS BEURRE DISH (21658), CARD BILLBOARD FONT (22983), BIG DOUGHNUT FRIDGE MAGNETS (21700), FANNY'S REST STOP METAL SIGN (82599), 10 COLOUR SPACEBOY PEN (22418), PINK BABY BUNTING (22668), ZINC WILLIE WINKIE CANDLE STICK (84832), TEA PARTY BIRTHDAY CARD (22027).
   - Top 19 mein se 8 greeting cards hain. Product type (cards, chhote gift items) ka asar dikhta hai.
   - Ye sirf top 20 (sabse negative) products ka result hai. Poore set ka distribution (kitne positive, kitne negative) abhi nahi dekha gaya.


   - **Positive side (query 11):** sabse zyada positive correlation sirf 0.26 hai (CHARLOTTE BAG SUKI DESIGN). Is side par bags, baskets, hot water bottles hain, lekin rishta bahut kamzor hai. Zyadatar products 0 ke aas-paas hain. Cards yahan nahi hain.
   - **Conclusion:** price-sensitivity (negative correlation) zyada tar cards aur chhote gift items mein dikhti hai. Positive side ka rishta kamzor hai, isliye "price badhne par quantity badhti hai" ka koi strong pattern nahi mila.
   - **Limitation:** ASSORTED COLOUR BIRD ORNAMENT (84879) poore data mein lagbhag 0 correlation (-0.04) dikhata hai, jabki price-wise analysis mein price-sensitive tha. Correlation bulk orders aur alag-alag price levels ko mix kar deta hai, isliye ek number poori kahani nahi batata.


## Power BI dashboard
File: `powerbi/Project1_Retail_Dashboard.pbix` (screenshot: `powerbi/dashboard.png`)

- **Total Sale:** 20,972,594.57 (~20.97M), cancellations hataye gaye
- **Total Quantity:** 11,420,305 (~11.42M)
- **Non-cancelled rows:** 1,041,670
- **Bar chart:** Total Sale by product (top 10). Sabse upar REGENCY CAKESTAND 3 TIER, DOTCOM POSTAGE, WHITE HANGING HEART.
- **Scatter chart:** Price vs Quantity (per product, log scale). DOT, POST, M, C2, D, BANK CHARGES scatter se bahar rakhe gaye, kyunki ye product nahi, charges hain. Cards mein ye codes shamil hain.
- **Slicers:** `Is_Cancelled` (False), Country, Year/Month

## Niskarsh (conclusion)
Price aur quantity ka rishta **sab products par ek jaisa nahi hai**. Kuch products price ke prati sensitive hain, kuch nahi. Product type aur bulk buyers bhi asar daalte hain. Isliye sab products par ek hi rule lagana galat hoga.

## Limitations
- Average quantity per line bulk orders se prabhavit hota hai.
- Price aur time (discount, season) alag-alag nahi kiye gaye.
- Product type directly data mein nahi hai, isliye uska asar seedha naapa nahi gaya.
- Price aur quantity ka rishta causation nahi hai.

## Next steps
- Power BI dashboard banana (alag `powerbi/` folder mein).
- Bulk orders ko alag karke dobara correlation dekhna.
- Cards jaise product types ke liye category-level analysis karna.