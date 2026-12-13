// =====================================================================
//  Wkładka wskaźnika biegów BMW Steptronic:  P R N D  +  M/S  -
//  Model parametryczny (OpenSCAD). Wymiary odczytano ze zdjęcia na
//  papierze w kratkę 5 mm, po korekcji perspektywy. Dokładność ok. ±0,3 mm.
//  PRZED DRUKIEM porównaj z oryginałem i w razie potrzeby popraw skalę.
//
//  Budowa:  podstawa (biały / przezroczysty filament, przepuszcza światło)
//         + maska (czarna) z wyciętymi znakami
//         + litery (opcjonalnie, biały, na drukarkę wielokolorową / AMS)
// =====================================================================

/* [Co wygenerować] */
// calosc = podgląd w kolorach; jednokolor = 1 plik do druku ze zmianą koloru;
// podstawa / maska / litery = osobne części do druku wielokolorowego (AMS/MMU)
czesc = "calosc"; // [calosc, jednokolor, podstawa, maska, litery]

/* [Wymiary] */
// Korekta skali w poziomie (np. 1.02 = +2 %)
skala_x = 1.0;
// Korekta skali w pionie
skala_y = 1.0;
// Grubość podstawy (mm). Do podświetlenia: biały lub przezroczysty PETG
grubosc_podstawy = 1.6;
// Grubość czarnej maski z literami (mm)
grubosc_maski = 1.0;
// Czcionka znaków (OpenSCAD ma w zestawie Liberation Sans)
czcionka = "Liberation Sans:style=Bold";
// Pogrubienie liter (mm) - grubsze linie lepiej wychodzą w druku
pogrubienie = 0.12;

/* [Ramka na masce (jak w oryginale)] */
// Płytkie zagłębienie środka maski z obwódką przy krawędzi
ramka = false;
ramka_szerokosc = 1.8;
ramka_glebokosc = 0.3;

$fn = 48;

// ---------------------------------------------------------------------
// Obrysy 2D (mm, początek układu = lewy dolny róg podstawy)
// ---------------------------------------------------------------------
module obrys_podstawy() polygon([
    [12.5, 62.15],
    [16.7, 62.15],
    [16.7, 61.65],
    [20, 61.65],
    [20, 62.15],
    [26.6, 62.15],
    [32.2, 56.55],
    [32.2, 47],
    [31.35, 47],
    [31.35, 43.6],
    [32.2, 43.6],
    [32.2, 21.9],
    [30.4, 21.9],
    [30.4, 18.1],
    [32.2, 18.1],
    [32.2, 8],
    [24.7, 0],
    [3.7, 0],
    [0, 5.4],
    [0, 28.9],
    [2.7, 28.9],
    [2.7, 32],
    [0.7, 32],
    [0.7, 41.4]
]);

module obrys_maski() polygon([
    [14.4, 61],
    [27.8, 61],
    [30.4, 58.4],
    [30.4, 9.1],
    [20.1, 9.1],
    [15.3, 0.8],
    [3.9, 0.8],
    [1.1, 5.5],
    [1.1, 28.6],
    [14.4, 28.6]
]);

// Znak dopasowany do prostokąta szer x wys. Pozycje poniżej są dostrojone
// do czcionki Liberation Sans Bold (po zmianie czcionki mogą przesunąć się o ~0,2 mm).
module znak(t, x, y, szer, wys)
    translate([x, y]) offset(r = pogrubienie)
        resize([szer - 2 * pogrubienie, wys - 2 * pogrubienie])
            text(t, size = 10, font = czcionka, halign = "center", valign = "center");

module kropka(x, y, d = 2.4) translate([x, y]) circle(d = d);

module znaki() {
    znak("P", 24.66, 52.66, 4.05, 6.35);
    znak("R", 24.63, 37.75, 4, 6.35);
    znak("N", 24.77, 27.23, 4.35, 6.35);
    znak("D", 24.69, 16.21, 4.15, 6.35);
    znak("M", 10.66, 16.86, 2.65, 3.1);
    znak("S", 14.78, 13.01, 1.8, 3.1);
    kropka(19.45, 52.65);
    kropka(19.45, 37.67);
    kropka(19.45, 27.23);
    kropka(19.45, 16.15);
    kropka(6.34, 15.95);
    // plus
    translate([12.49, 22.7]) {
        square([3.65, 1.1], center = true);
        square([1.1, 3.65], center = true);
    }
    // minus
    translate([12.48, 8.45]) square([3.65, 1.1], center = true);
    // ukośnik w M/S
    hull() {
        translate([11.2, 11.7]) circle(d = 0.75);
        translate([15.05, 18.3]) circle(d = 0.75);
    }
}

// ---------------------------------------------------------------------
// Bryły 3D
// ---------------------------------------------------------------------
module podstawa()
    linear_extrude(grubosc_podstawy) obrys_podstawy();

module maska()
    difference() {
        translate([0, 0, grubosc_podstawy])
            linear_extrude(grubosc_maski) difference() { obrys_maski(); znaki(); }
        if (ramka)
            translate([0, 0, grubosc_podstawy + grubosc_maski - ramka_glebokosc])
                linear_extrude(ramka_glebokosc + 0.01)
                    offset(r = 2) offset(delta = -ramka_szerokosc - 2) obrys_maski();
    }

module litery()
    translate([0, 0, grubosc_podstawy])
        linear_extrude(grubosc_maski - (ramka ? ramka_glebokosc : 0))
            intersection() { obrys_maski(); znaki(); }

scale([skala_x, skala_y, 1]) {
    if (czesc == "calosc") {
        color("white", 0.8) podstawa();
        color([0.12, 0.12, 0.12]) maska();
        color("white") litery();
    }
    if (czesc == "jednokolor") union() { podstawa(); maska(); }
    if (czesc == "podstawa")   podstawa();
    if (czesc == "maska")      maska();
    if (czesc == "litery")     litery();
}
