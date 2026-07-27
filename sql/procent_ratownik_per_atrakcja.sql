with ratownik_needed as (
    SELECT
        a.nazwa,
        wa.potrzebny_ratownik as potrzebny_ratownik
    from klienci k
    join wizyty w
        on k.id_klienta = w.id_klienta
    join wizyta_atrakcje wa
        on wa.id_wizyty = w.id_wizyty
    join atrakcje a
        on a.id_atrakcji = wa.id_atrakcji
    where potrzebny_ratownik = 1
),

ratownik_needed_per_atrakcja as (
    SELECT
        nazwa,
        count(potrzebny_ratownik) as ratownik_potrzebny
    from ratownik_needed
    group by nazwa
),

all_visit_per_atrakcja as (
    SELECT
        a.nazwa,
        count(w.id_klienta) as ilosc_wizyt
    from atrakcje a
    join wizyta_atrakcje wa
        on a.id_atrakcji = wa.id_atrakcji
    join wizyty w
        on w.id_wizyty = wa.id_wizyty
    group by a.nazwa
)

select 
    rn.nazwa as aktracja,
    rn.ratownik_potrzebny,
    round((rn.ratownik_potrzebny/av.ilosc_wizyt) * 100, 2) as procent
from all_visit_per_atrakcja av
join ratownik_needed_per_atrakcja rn
    on av.nazwa = rn.nazwa
