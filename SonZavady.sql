
SELECT
	S.User_ID AS Ev_cislo,
	C.KMCO,
	C.KMCB,
	C.MENO,
	V.ADRESA + ' ' + RIGHT(V.KMCV, 2) + '/' + CAST(RIGHT(C.KMCB, 3) AS INT) AS ADRESA,
	O.MESTO,
	'X' AS PRIZNAK,
	'         ' AS POPIS,
	S.Device AS Typ_meraca,
	S.Radio_Addr AS Cislo_Meraca,
	S.Water,
	S.Task,
	S.Last_Magnet,
	S.Magnet_Min,
	S.Last__Fraud,
	S.Fraud_Min,
	C.MOBIL,
	C.EMAIL,
	'           ' AS POZNAMKA
FROM
	"_CURRENT_".son20260117 S
LEFT JOIN "_CURRENT_".CLEN C
       ON
	S.User_ID = C.KMCB
LEFT JOIN "_CURRENT_".VCHOD V
       ON
	LEFT(C.KMCB, 4) = V.KMCV
LEFT JOIN "_CURRENT_".OBJEKT O
       ON
	V.KMCO = O.KMCO
WHERE
	S.Device IN ('W1R', '581')
	AND S.Radio_Addr <> 99999999
	AND (
        S.Task = 'Error'
		OR S.Last_Magnet > '2025-12-10'
		OR S.Last__Fraud > '2025-12-10'
    )
UNION ALL
SELECT
	S.User_ID AS Ev_cislo,
	C.KMCO,
	C.KMCB,
	C.MENO,
	V.ADRESA + ' ' + RIGHT(V.KMCV, 2) + '/' + CAST(RIGHT(C.KMCB, 3) AS INT) AS ADRESA,
	O.MESTO,
	'X' AS PRIZNAK,
	'         ' AS POPIS,
	S.Device AS Typ_meraca,
	S.Radio_Addr AS Cislo_Meraca,
	S.Water,
	S.Task,
	S.Last_Magnet,
	S.Magnet_Min,
	S.Last__Fraud,
	S.Fraud_Min,
	C.MOBIL,
	C.EMAIL,
	'           ' AS POZNAMKA
FROM
	"_CURRENT_".son20260117 S
LEFT JOIN "_CURRENT_".MART M
       ON
	S.User_ID = CAST(TRIM(M.CLCIS) AS INTEGER)
LEFT JOIN "_CURRENT_".CLEN C
       ON
	M.KMCB = C.KMCB
LEFT JOIN "_CURRENT_".VCHOD V
       ON
	LEFT(C.KMCB, 4) = V.KMCV
LEFT JOIN "_CURRENT_".OBJEKT O
       ON
	V.KMCO = O.KMCO
WHERE
	S.Device IN ('556', '566')
	AND S.Radio_Addr <> 99999999
	AND (
        S.Task = 'Error'
		OR S.Last__Fraud > '2025-12-10'
    )
ORDER BY 6,2,3; 
    




