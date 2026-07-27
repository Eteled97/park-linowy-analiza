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
    SELECT 
        DATE_FORMAT(data, '%Y-%m') as data,
        count(id_klienta) as ilosc_odwiedzajacych
    from wizyty
    group by DATE_FORMAT(data, '%Y-%m')
"""

df = pd.read_sql(query, conn)
print(df)

df.plot(kind="bar", x="data", y="ilosc_odwiedzajacych", legend=False)
plt.title("Odwiedziny")
plt.xlabel("Data")
plt.ylabel("Ilosc odwiedzajacych")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()
plt.show()