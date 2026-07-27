SELECT
    a.nazwa,
    round(avg(k.wiek), 0) as sredni_wiek,
    round(avg(k.wzrost_cm), 0) as sredni_wzrost,
    round(avg(k.waga_kg), 0) as srednia_waga
FROM klienci k
JOIN wizyty w ON k.id_klienta = w.id_klienta
JOIN wizyta_atrakcje wa ON wa.id_wizyty = w.id_wizyty
JOIN atrakcje a ON a.id_atrakcji = wa.id_atrakcji
GROUP BY a.nazwa;
