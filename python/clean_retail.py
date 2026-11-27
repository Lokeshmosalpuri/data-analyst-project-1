import pandas as pd

df = pd.read_csv("data/online_retail_II.csv", encoding="unicode_escape")
raw_rows = len(df)

# 1. Date text se date type
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

# 2. Product naam missing wali rows hatao
df = df.dropna(subset=["Description"])

# 3. Price 0 wali rows hatao
df = df[df["Price"] > 0]

# 4. Cancellation alag column
df["Is_Cancelled"] = df["Invoice"].astype(str).str.startswith("C")

# 5. Sale = Quantity x Price
df["Sale"] = df["Quantity"] * df["Price"]

# 6. Description spaces saaf
df["Description"] = df["Description"].str.strip()

df.to_csv("data/cleaned_retail.csv", index=False)
print("Raw_rows:", raw_rows)
print("Cleaned_rows:", len(df))
