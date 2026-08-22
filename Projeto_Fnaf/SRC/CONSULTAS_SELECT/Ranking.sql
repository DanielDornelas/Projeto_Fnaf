/* ============================================================
   9. RANKING GERAL DE MOVIMENTAÇÕES POR ANIMATRÔNICO
   ============================================================ */

WITH ATIVO AS (
    SELECT
        A.nome,
        M.id_animatronico,
        COUNT(*) AS qtd_movimentacoes,

        ROW_NUMBER() OVER (
            ORDER BY COUNT(*) DESC
        ) AS ranking

    FROM ANIMATRONICOS A

    INNER JOIN MOVIMENTACOES M
        ON A.id_animatronico = M.id_animatronico

    GROUP BY
        A.nome,
        M.id_animatronico
)

SELECT *
FROM ATIVO
ORDER BY ranking;