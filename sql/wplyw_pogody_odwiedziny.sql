SELECT
    ocena_pogody,
    round(avg(liczba_odwiedzajacych), 1) as srednia_odwiedzajacych
FROM dni
GROUP BY ocena_pogody
ORDER BY ocena_pogody;

