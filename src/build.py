"""Download, verify, clean, load SQLite, run every SQL file, export Power BI tables."""
import pathlib, hashlib, sqlite3, urllib.request, pandas as pd, numpy as np
URL = ("https://raw.githubusercontent.com/piyushlambat14/SCMS-Delivery-History-EDA/"
       "a9f9f4765125f490b17149c90579cc18643474f0/SCMS_Delivery_History_Dataset.csv")
SHA = "918b992dd3e8d4b64d2a727b2c4ea607603d0c58f19484e73f7b78528c6a8673"
raw = pathlib.Path("data/scms.csv"); raw.parent.mkdir(exist_ok=True)
if not raw.exists(): urllib.request.urlretrieve(URL, raw)
assert hashlib.sha256(raw.read_bytes()).hexdigest() == SHA, "source file changed"
try: d = pd.read_csv(raw, encoding="utf-8")
except UnicodeDecodeError: d = pd.read_csv(raw, encoding="latin1")
d.columns = [c.strip().lower() for c in d.columns]
assert len(d) == 10324 and d.id.is_unique
num = lambda s: pd.to_numeric(s, errors="coerce")
f = pd.DataFrame({"line_id": d.id, "country": d.country, "vendor": d.vendor, "product_group": d["product group"],
  "item": d["item description"], "mode": d["shipment mode"].fillna("Not recorded"), "route": d["fulfill via"],
  "value_usd": num(d["line item value"]), "packs": num(d["line item quantity"]), "pack_price": num(d["pack price"]),
  "weight_kg": num(d["weight (kilograms)"]), "freight_usd": num(d["freight cost (usd)"])})
dt = lambda c: pd.to_datetime(d[c], format="mixed", errors="coerce")
sched, deliv, po = dt("scheduled delivery date"), dt("delivered to client date"), dt("po sent to vendor date")
assert sched.notna().all() and deliv.notna().all()
f["scheduled_date"], f["delivered_date"] = sched.dt.strftime("%Y-%m-%d"), deliv.dt.strftime("%Y-%m-%d")
f["days_late"] = (deliv - sched).dt.days
f["on_time"] = (f.days_late <= 0).astype(int)
lead = (deliv - po).dt.days
f["lead_days"] = lead.where(lead >= 0)
# Freight and weight are often recorded once for several lines: "See ASN-93 (ID#:1281)".
parent = d["freight cost (usd)"].astype(str).str.extract(r"ID#:\s*(\d+)")[0]
link = dict(zip(d.id, num(parent)))
def root(i):
    seen = set()
    while i in link and pd.notna(link[i]) and i not in seen: seen.add(i); i = int(link[i])
    return i
f["freight_group"] = [root(i) for i in d.id]
txt = d["freight cost (usd)"].astype(str)
f["freight_status"] = np.select([f.freight_usd.notna(), txt.str.startswith("See "), txt.str.contains("Included"),
    txt.str.contains("Separately")], ["Recorded", "On another line", "In commodity cost", "Invoiced separately"], "Unknown")
# A group is costable only if every line is either the recorded charge or points to it.
g = f.groupby("freight_group").agg(country=("country","first"), mode=("mode","first"), route=("route","first"),
    lines=("line_id","size"), value_usd=("value_usd","sum"), freight_usd=("freight_usd", lambda s: s.sum(min_count=1)),
    usable=("freight_status", lambda s: s.isin(["Recorded","On another line"]).all()),
    countries=("country","nunique"), delivered_date=("delivered_date","max"))
g["costable"] = (g.usable & g.freight_usd.notna() & (g.countries == 1)).astype(int)
ship = g.drop(columns=["usable","countries"]).reset_index()
db = sqlite3.connect("outputs/pharma.db")
f.to_sql("fact_line", db, index=False, if_exists="replace"); ship.to_sql("fact_freight", db, index=False, if_exists="replace")
for q in sorted(pathlib.Path("sql").glob("*.sql")):
    r = pd.read_sql(q.read_text(), db); r.to_csv(f"outputs/{q.stem}.csv", index=False)
    print(f"\n== {q.stem}\n{r.to_string(index=False, max_rows=20)}")
for name, t in [("fact_line", f), ("fact_freight", ship)]: t.to_csv(f"powerbi/data/{name}.csv", index=False)
pd.DataFrame({"country": sorted(f.country.unique())}).to_csv("powerbi/data/dim_country.csv", index=False)
