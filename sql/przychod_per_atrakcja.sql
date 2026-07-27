SELECT  
    a.nazwa,
    count(wa.id_atrakcji) * a.cena as przychod
FROM atrakcje a
JOIN wizyta_atrakcje wa ON a.id_atrakcji = wa.id_atrakcji
GROUP BY a.nazwa
ORDER BY przychod DESC;