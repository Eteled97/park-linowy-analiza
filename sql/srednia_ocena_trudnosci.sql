with ogolna as (
    SELECT
        a.nazwa,
        round(avg(wa.ocena_trudnosci), 0) as srednia_ogolna
    from atrakcje a
    join wizyta_atrakcje wa
        on a.id_atrakcji = wa.id_atrakcji
    group by a.nazwa
),

bez_ratownika as (
    SELECT
        a.nazwa,
        round(avg(wa.ocena_trudnosci), 0) as srednia_bez_ratownika
    from klienci k
    join wizyty w
        on k.id_klienta = w.id_klienta
    join wizyta_atrakcje wa
        on wa.id_wizyty = w.id_wizyty
    join atrakcje a
        on a.id_atrakcji = wa.id_atrakcji
    where potrzebny_ratownik = 0
    group by a.nazwa
),

z_ratownikiem as (
    SELECT
        a.nazwa,
        round(avg(wa.ocena_trudnosci), 0) as srednia_z_ratownikiem
    from klienci k
    join wizyty w
        on k.id_klienta = w.id_klienta
    join wizyta_atrakcje wa
        on wa.id_wizyty = w.id_wizyty
    join atrakcje a
        on a.id_atrakcji = wa.id_atrakcji
    where potrzebny_ratownik = 1
    group by a.nazwa
)

SELECT
    o.nazwa,
    o.srednia_ogolna,
    br.srednia_bez_ratownika,
    zr.srednia_z_ratownikiem
from ogolna o
join bez_ratownika br
    on o.nazwa = br.nazwa
join z_ratownikiem zr
    on br.nazwa = zr.nazwa
