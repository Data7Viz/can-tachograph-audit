SELECT DISTINCT 
    SUBSTRING(id FROM 3 FOR 4) AS pgn_hex,
    ('x' || SUBSTRING(id FROM 3 FOR 4))::bit(16)::int AS pgn_dec,
    COUNT(*) AS msg_count
FROM can_logs
WHERE RIGHT(UPPER(id), 2) = 'EE'
GROUP BY pgn_hex, pgn_dec
ORDER BY msg_count DESC;

