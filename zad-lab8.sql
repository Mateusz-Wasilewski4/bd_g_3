#ZAD1
SELECT 
    k.PelnaNazwa,
    a.Ulica,
    CHAR_LENGTH(a.Ulica) AS DlugoscUlicy,
    LEFT(a.Ulica, 5) AS Pierwsze5Liter
FROM Klienci k
JOIN Adresy a ON k.IdKlienta = a.IdKlienta;



SELECT 
    k.SkroconaNazwa,
    ta.Nazwa AS TypAdresu
FROM Klienci k
LEFT JOIN Adresy a ON k.IdKlienta = a.IdKlienta
LEFT JOIN TypyAdresow ta ON a.IdTypuAdresu = ta.IdTypuAdresu;




SELECT 
    p.Nazwa AS NazwaProduktu,
    kat.Nazwa AS NazwaKategorii,
    LEFT(p.Nazwa, 3) AS Pierwsze3Znaki
FROM Produkty p
LEFT JOIN Kategorie kat ON p.IdKategorii = kat.IdKategorii;





SELECT DISTINCT 
    p.Nazwa,
    p.Opis
FROM Produkty p
JOIN PozycjeZamowien pz ON p.IdProduktu = pz.IdProduktu;



#ZAD2

SELECT 
    k.PelnaNazwa,
    z.NumerZamowienia,
    z.DataZamowienia,
    DATEDIFF(CURDATE(), z.DataZamowienia) AS DniOdZamowienia
FROM Klienci k
JOIN Zamowienia z ON k.IdKlienta = z.IdKlienta;



SELECT 
    z.NumerZamowienia,
    z.DataZamowienia,
    z.Status,
    DATE_ADD(z.DataZamowienia, INTERVAL 14 DAY) AS TerminPlatnosci
FROM Zamowienia z
WHERE z.Status NOT IN ('Zwrocone', 'Zamkniete');


SELECT 
    p.Imie,
    p.Nazwisko,
    p.DataZatrudnienia,
    DAYNAME(p.DataZatrudnienia) AS DzienTygodnia,
    d.Nazwa AS NazwaDzialu
FROM Pracownicy p
LEFT JOIN Dzialy d ON p.IdDzialu = d.IdDzialu;


SELECT 
    k.PelnaNazwa,
    DATEDIFF(MAX(z.DataZamowienia), MIN(z.DataZamowienia)) AS RoznicaDni
FROM Klienci k
LEFT JOIN Zamowienia z ON k.IdKlienta = z.IdKlienta
GROUP BY k.IdKlienta, k.PelnaNazwa;


#ZAD3
SELECT 
    k.SkroconaNazwa,
    GROUP_CONCAT(CONCAT(a.Ulica, ' ', a.KodPocztowy, ' ', a.Miasto) SEPARATOR ', ') AS ListaAdresow
FROM Klienci k
LEFT JOIN Adresy a ON k.IdKlienta = a.IdKlienta
GROUP BY k.IdKlienta, k.SkroconaNazwa;




SELECT 
    CONCAT(Miasto, ': ', GROUP_CONCAT(DISTINCT LEFT(KodPocztowy, 2) ORDER BY LEFT(KodPocztowy, 2) SEPARATOR ', ')) AS MiastaIPrefixy
FROM Adresy
WHERE Miasto IS NOT NULL AND KodPocztowy IS NOT NULL
GROUP BY Miasto;



SELECT 
    CONCAT(p.Nazwisko, ' ', p.Imie) AS Pracownik,
    d.Nazwa AS Dzial,
    DATEDIFF(CURDATE(), p.DataZatrudnienia) AS DniOdZatrudnienia
FROM Pracownicy p
LEFT JOIN Dzialy d ON p.IdDzialu = d.IdDzialu;


SELECT 
    CONCAT(k.PelnaNazwa, ' - ', k.SkroconaNazwa) AS Klient,
    GROUP_CONCAT(RIGHT(z.NumerZamowienia, 3) SEPARATOR ', ') AS OstatnieCyfryZamowien
FROM Klienci k
LEFT JOIN Zamowienia z ON k.IdKlienta = z.IdKlienta
GROUP BY k.IdKlienta, k.PelnaNazwa, k.SkroconaNazwa;



SELECT 
    p.Imie,
    p.Nazwisko,
    CONCAT(
        LOWER(LEFT(p.Imie, 3)),
        UPPER(RIGHT(p.Nazwisko, 4)),
        CHAR_LENGTH(p.Imie) + CHAR_LENGTH(p.Nazwisko)
    ) AS Haslo
FROM Pracownicy p;