import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt


conn = mysql.connector.connect(
    host="127.0.0.1",
    port=3306,
    user="root",
    password="",
    database="park"
)

query = """
    
    with sale_per_day as (
        SELECT
            d.data,
            sum(a.cena) as sale,
            ocena_pogody
        from dni d
        join wizyty w
            on d.data = w.data
        join wizyta_atrakcje wa
            on wa.id_wizyty = w.id_wizyty
        join atrakcje a
            on a.id_atrakcji = wa.id_atrakcji
        group by d.data
    )

    SELECT 
        ocena_pogody,
        round(avg(sale), 0) as sale
    from sale_per_day
    group by ocena_pogody
"""

df = pd.read_sql(query, conn)
print(df)

df.plot(kind="bar", x="ocena_pogody", y="sale", legend=False)
plt.title("Sprzedaz wedlug oceny pogody")
plt.xlabel("Data")
plt.ylabel("Sprzedaz")
plt.xticks(rotation=0, ha="right")
plt.tight_layout()
plt.show()