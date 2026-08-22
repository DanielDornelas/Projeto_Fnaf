/* ============================================================
   10. RANKING DE MOVIMENTAÇÕES POR NOITE
   ============================================================ */

WITH NOITESS AS (
    SELECT
        N.numero_noite,
        A.nome,
        M.id_animatronico,
        COUNT(*) AS qtd,

        ROW_NUMBER() OVER (
            PARTITION BY N.numero_noite
            ORDER BY COUNT(*) DESC
        ) AS ranking

    FROM MOVIMENTACOES M

    INNER JOIN ANIMATRONICOS A
        ON A.id_animatronico = M.id_animatronico

    INNER JOIN NOITES N
        ON N.id_noite = M.id_noite

    GROUP BY
        N.numero_noite,
        A.nome,
        M.id_animatronico
)

SELECT *
FROM NOITESS
ORDER BY
    numero_noite,
    ranking;