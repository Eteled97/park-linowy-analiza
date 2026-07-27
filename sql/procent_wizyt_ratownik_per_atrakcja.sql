WITH ratownik AS (
    SELECT
        a.nazwa,
        COUNT(wa.potrzebny_ratownik) as z_ratownikiem
    FROM atrakcje a
    JOIN wizyta_atrakcje wa ON a.id_atrakcji = wa.id_atrakcji
    WHERE wa.potrzebny_ratownik = 1
    GROUP BY a.nazwa
),
wszystkie AS (
    SELECT
        a.nazwa,
        COUNT(wa.id_atrakcji) as wszystkich
    FROM atrakcje a
    JOIN wizyta_atrakcje wa ON a.id_atrakcji = wa.id_atrakcji
    GROUP BY a.nazwa
)
SELECT
    w.nazwa,
    r.z_ratownikiem,
    w.wszystkich,
    round((r.z_ratownikiem / w.wszystkich) * 100, 2) as procent
FROM wszystkie w
JOIN ratownik r ON w.nazwa = r.nazwa;