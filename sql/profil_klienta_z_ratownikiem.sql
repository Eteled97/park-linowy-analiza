SELECT
    k.id_klienta,
    k.wiek,
    k.plec,
    CASE 
        WHEN k.wiek BETWEEN 6 AND 12 THEN 'Dzieci'
        WHEN k.wiek BETWEEN 13 AND 17 THEN 'Młodzież'
        WHEN k.wiek BETWEEN 18 AND 60 THEN 'Dorośli'
        WHEN k.wiek > 60 THEN 'Seniorzy'
    END as przedzial_wiekowy,
    count(wa.potrzebny_ratownik) as potrzeba_ratownika
FROM klienci k
JOIN wizyty w ON k.id_klienta = w.id_klienta
JOIN wizyta_atrakcje wa ON wa.id_wizyty = w.id_wizyty
WHERE wa.potrzebny_ratownik = 1
GROUP BY k.id_klienta, k.wiek, k.plec
ORDER BY potrzeba_ratownika DESC
LIMIT 10;