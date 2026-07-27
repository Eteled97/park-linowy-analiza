with two_five as (
    SELECT
        a.nazwa,
        (count(w.id_klienta) * a.cena) as przychod_2025
    from atrakcje a
    join wizyta_atrakcje wa
        on a.id_atrakcji = wa.id_atrakcji
    join wizyty w
        on w.id_wizyty = wa.id_wizyty
    where year(w.data) = 2025
    group by a.nazwa
),

two_six as (
    SELECT
        a.nazwa,
        (count(w.id_klienta) * a.cena) as przychod_2026
    from atrakcje a
    join wizyta_atrakcje wa
        on a.id_atrakcji = wa.id_atrakcji
    join wizyty w
        on w.id_wizyty = wa.id_wizyty
    where year(w.data) = 2026
    group by a.nazwa
)

select 
    tf.nazwa,
    tf.przychod_2025 as Przychod_2025,
    ts.przychod_2026 as Przychod_2026,
    tf.przychod_2025 - ts.przychod_2026 as Roznica
from two_five tf
join two_six ts
    on tf.nazwa = ts.nazwa