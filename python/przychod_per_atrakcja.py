import mysql.connector
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

conn = mysql.connector.connect(
    host="127.0.0.1",
    port=3306,
    user="root",
    password="",
    database="park"
)

query1 = """
    SELECT  
        a.nazwa,
        count(wa.id_atrakcji) * a.cena as przychod
    FROM atrakcje a
    JOIN wizyta_atrakcje wa ON a.id_atrakcji = wa.id_atrakcji
    GROUP BY a.nazwa
    ORDER BY przychod DESC
"""
df1 = pd.read_sql(query1, conn)
print(df1)
df1.plot(kind="bar", x="nazwa", y="przychod", legend=False)
plt.title("Przychód per atrakcja")
plt.xlabel("Atrakcja")
plt.ylabel("Przychód (zł)")
plt.tight_layout()
plt.savefig("przychod_per_atrakcja.png")
plt.show()