🌲 Analiza Parku Linowego

## Opis projektu
Projekt analityczny oparty na danych parku linowego z sezonów 2025 i 2026 (maj–wrzesień 2025 oraz maj–lipiec 2026). Celem analizy było zbadanie przychodów, frekwencji, wpływu pogody na odwiedziny oraz profilu klientów korzystających z poszczególnych atrakcji.

Dane zostały wygenerowane syntetycznie na podstawie rzeczywistych parametrów parku (ceny biletów, wymagania wzrostowe, częstotliwość interwencji ratownika).

---

## Narzędzia
- **MySQL** — baza danych i zapytania SQL
- **Python** (pandas, matplotlib) — analiza i wizualizacja danych
- **Power BI** — interaktywny dashboard

---

## Struktura projektu
```
park-linowy/
├── sql/                        # Zapytania SQL
│   ├── przychod_per_atrakcja.sql
│   ├── wplyw_pogody.sql
│   ├── profil_klienta.sql
│   ├── ratownik.sql
│   └── przychod_miesieczny.sql
├── python/                     # Skrypty Python
│   ├── przychod_per_atrakcja.py
│   ├── wplyw_pogody.py
│   └── przychod_miesieczny.py
└── README.md
```

---

## Struktura bazy danych
Baza składa się z 5 tabel:
- **atrakcje** — nazwa, cena, wymagania wzrostowe i wagowe
- **klienci** — płeć, wiek, wzrost, waga
- **wizyty** — data i godzina każdej wizyty
- **wizyta_atrakcje** — która atrakcja została zaliczona, ocena trudności, interwencja ratownika
- **dni** — ocena pogody, godziny otwarcia, liczba odwiedzających

---

## Główne wnioski

### Przychody
- Najbardziej dochodową atrakcją jest **[UZUPEŁNIJ]** z przychodem **[UZUPEŁNIJ] zł**
- Łączny przychód parku za oba sezony wyniósł **396 000 zł**
- Szczyt sezonu przypada na **lipiec** — najwyższe przychody i frekwencja

### Bezpieczeństwo
- Najmniej interwencji ratownika wymaga **[UZUPEŁNIJ]** (~[UZUPEŁNIJ]% wizyt)
- Najwięcej interwencji wymaga **Duży Park** (~17% wizyt)

### Frekwencja
- Najpopularniejszą atrakcją pod względem liczby odwiedzających jest **[UZUPEŁNIJ]**
- Pogoda ma istotny wpływ na frekwencję — przy ocenie 5 park odwiedza średnio ~2x więcej osób niż przy ocenie 2
- W sezonie 2025 park był zamknięty przez **9 dni** z powodu złej pogody

### Profil klienta
- Klienci Małego Parku to głównie dzieci (średni wiek: 12 lat, średni wzrost: 135 cm)
- Klienci Dużego Parku i Tyrolki to dorośli (średni wiek: 37 lat, średni wzrost: 170 cm)

---

## Jak uruchomić
1. Zaimportuj bazę danych do MySQL
2. Uruchom skrypty SQL z folderu `sql/`
3. Uruchom skrypty Python z folderu `python/` (wymagane: `pandas`, `matplotlib`, `mysql-connector-python`)