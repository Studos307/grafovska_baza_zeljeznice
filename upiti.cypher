// 1. Računa ukupnu duljinu željezničke mreže u Hrvatskoj
MATCH (a:Postaja)-[r:POVEZANA]->(b:Postaja)
WHERE id(a) < id(b)
RETURN round(sum(r.udaljenost)) AS ukupna_duzina_km


// 2. Prebroji vrste postaja i sortira silazno po broju.
UNWIND ["kolodvor", "stajaliste", "otpremnistvo", "automatska odjavnica", "rasputnica"] AS vrsta
RETURN vrsta, count { (p:Postaja) WHERE vrsta IN p.vrste } AS broj
ORDER BY broj DESC


// 3. Ispisuje one postaje koje imaju 3 ili više susjeda silazno po broju susjeda, u prijevodu traži čvorišta.
MATCH (p:Postaja)-[:POVEZANA]-(susjed)
WITH p, collect(DISTINCT susjed.ime) AS susjedi
WHERE size(susjedi) >= 3
RETURN p.ime, size(susjedi) AS broj_susjeda
ORDER BY broj_susjeda DESC


// 4. Vraća sve susjede od neke postaje (sva mjesta izravno povezana s postajom).
MATCH (p:Postaja {ime: "IME_POSTAJE"})-->(susjed)
RETURN DISTINCT susjed.ime
ili
MATCH (p:Postaja {ime: "IME_POSTAJE"})--(susjed)
WHERE id(p) < id(susjed)
RETURN susjed.ime


// 5. Vraća sva mjesta na nekoj određenoj pruzi (abecedno posložena).
MATCH (p:Postaja)
WHERE "OZNAKA_PRUGE" IN p.oznakePruge
RETURN p.ime
ORDER BY p.ime


// 6. Vraća uk. duljinu pruge izvan prometa.
MATCH (a:Postaja)-[r:POVEZANA]-(b:Postaja)
WHERE id(a) < id(b)
  AND (
    any(s IN a.stanje WHERE toLower(s) = "izvan prometa") OR
    any(s IN b.stanje WHERE toLower(s) = "izvan prometa")
  )
RETURN round(sum(r.udaljenost), 3) AS ukupna_izvan_prometa_km


// 7. Vraća (ako postoji) najkraći put između dviju postaja (po broju postaja, ne duljini)
MATCH path = shortestPath(
  (a:Postaja {ime: "POČETNA"})-[:POVEZANA*]-(b:Postaja {ime: "KRAJNJA"}))
RETURN
  [n IN nodes(path) | n.ime] AS putanja,
  length(path) AS broj_veza