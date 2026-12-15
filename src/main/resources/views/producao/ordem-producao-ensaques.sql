SELECT DISTINCT
    t."Father" AS "ItemCode",
    i."ItemName"
FROM "ITT1" t
INNER JOIN "OITM" i ON i."ItemCode" = t."Father"
WHERE
    t."Code" = :item
    AND t."Father" LIKE 'PAC%'
    AND i."validFor" = 'Y'
ORDER BY t."Father"
