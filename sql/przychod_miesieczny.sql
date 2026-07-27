SELECT
    year(w.data) as rok,
    month(w.data) as miesiac,
    sum(a.cena) as przychod
FROM wizyty w
JOIN wizyta_atrakcje wa ON w.id_wizyty = wa.id_wizyty
JOIN atrakcje a ON a.id_atrakcji = wa.id_atrakcji
GROUP BY year(w.data), month(w.data)
ORDER BY rok, miesiac;

