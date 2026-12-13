# Wkładka wskaźnika biegów BMW Steptronic (P R N D · M/S + −)

Model do druku 3D wkładki wskaźnika położenia lewarka automatycznej skrzyni BMW
(najpewniej E46, podobne w E39, X5 E53, X3 E83).

![podgląd](podglad_gora.png)

## Wymiary

| Część | Wymiar |
|---|---|
| Podstawa (płytka, przepuszcza światło) | 32,2 × 62,2 × 1,6 mm |
| Czarna maska z literami | 29,3 × 60,2 × 1,0 mm |
| Litery P R N D | ok. 4 × 6,35 mm |
| M i S | ok. 2,7 × 3,1 mm |

**Uwaga:** wymiary są odczytane ze zdjęcia części leżącej na papierze w kratkę
(przyjęto kratkę 5 mm, perspektywę skorygowano). Dokładność to około ±0,3 mm.
Grubości są założone, bo ze zdjęcia nie da się ich odczytać.
**Przed drukiem zmierz oryginał suwmiarką.**

## Pliki

| Plik | Do czego |
|---|---|
| `jednokolor.stl` | drukarka z jedną dyszą, zmiana filamentu w trakcie druku |
| `podstawa.stl` + `maska.stl` + `litery.stl` | drukarka wielokolorowa (AMS / MMU), litery równo z powierzchnią |
| `wskaznik_biegow_bmw.scad` | model parametryczny do zmian w OpenSCAD (darmowy) |

## Jak drukować

### A) Jedna dysza, zmiana koloru (najprościej)
1. Wczytaj `jednokolor.stl`, wysokość warstwy 0,2 mm.
2. Zacznij od **białego lub przezroczystego PETG**, przez który będzie przechodzić światło podświetlenia.
3. W slicerze dodaj **zmianę koloru na warstwie 1,8 mm** (pierwsza warstwa nad
   podstawą 1,6 mm). Gdy drukarka się zatrzyma, załóż **czarny filament**.
4. Litery zostaną wycięte w czarnej warstwie, a pod spodem prześwituje biała podstawa.

### B) AMS / MMU (najładniej)
1. Zaznacz naraz `podstawa.stl`, `maska.stl` i `litery.stl` i przeciągnij do slicera
   (PrusaSlicer, Bambu Studio, OrcaSlicer). Na pytanie o obiekt wieloczęściowy odpowiedz **Tak**.
2. Kolory: podstawa i litery białe, maska czarna.

### Wskazówki
- P R N D drukują się dobrze dyszą 0,4. **M/S są bardzo małe**: najlepiej użyć dyszy
  0,25 / 0,2 mm albo zwiększyć parametr `pogrubienie` w pliku `.scad`.
- Prasowanie (ironing) górnej warstwy daje gładką, matową czerń.

## Dopasowanie do oryginału
1. W OpenSCAD otwórz `wskaznik_biegow_bmw.scad` i otwórz panel *Customizer*
   (Okno → Customizer).
2. Ustaw `czesc = podstawa`, `grubosc_podstawy = 0.6`, wydrukuj (kilka minut)
   i przyłóż do oryginału.
3. Jeśli wymiar się różni, ustaw `skala_x` i `skala_y` = wymiar oryginału / wymiar wydruku
   (np. 33,0 / 32,2 = 1.025).
4. Ustaw `grubosc_podstawy` i `grubosc_maski` według pomiaru suwmiarką.
5. Wybierz `czesc` i wyeksportuj STL (F6, potem F7).

Opcja `ramka = true` dodaje płytkie zagłębienie środka maski z obwódką przy krawędzi,
które widać na zdjęciu oryginału.
