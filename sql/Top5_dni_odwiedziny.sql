with top5_days as (
SELECT
    data,
    count(id_klienta) as liczba_wizyt
from wizyty
group by data
order by liczba_wizyt desc
limit 5 
)

SELECT
    td.data,
    td.liczba_wizyt,
    d.ocena_pogody,
    DAYNAME(td.data)
from top5_days td
join dni d
    on td.data = d.data
