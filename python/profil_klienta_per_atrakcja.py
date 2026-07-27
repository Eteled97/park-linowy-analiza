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

query1 = """
    SELECT
        a.nazwa,
        round(avg(k.wiek), 0) as srednia_wieku,
        round(avg(k.wzrost_cm), 0) as srednia_wzrost,
        round(avg(k.waga_kg), 0) as srednia_waga
    FROM klienci k
    JOIN wizyty w ON k.id_klienta = w.id_klienta
    JOIN wizyta_atrakcje wa ON wa.id_wizyty = w.id_wizyty
    JOIN atrakcje a ON a.id_atrakcji = wa.id_atrakcji
    GROUP BY a.nazwa
"""


df_1 = pd.read_sql(query1, conn)


fig, ax = plt.subplots(1, 3, figsize=(18, 5))


#Wykres 1

ax[0].bar(
    df_1["nazwa"],
    df_1["srednia_wieku"]
)
ax[0].set_title("Srednia wieku")
ax[0].set_xlabel("Nazwa")
ax[0].set_ylabel("Wiek")
ax[0].tick_params(axis="x", rotation=0)

#Wykres 2

ax[1].bar(
    df_1["nazwa"],
    df_1["srednia_wzrost"]
)
ax[1].set_title("Srednia wzrostu")
ax[1].set_xlabel("Nazwa")
ax[1].set_ylabel("Wzrost")
ax[1].tick_params(axis="x", rotation=9)


#Wykres 3

ax[2].bar(
    df_1["nazwa"],
    df_1["srednia_waga"]
)
ax[2].set_title("Srednia waga")
ax[2].set_xlabel("Nazwa")
ax[2].set_ylabel("Waga")
ax[2].tick_params(axis="x", rotation=0)

plt.tight_layout()
plt.show()