-- Abstractica SQL sample
CREATE TABLE themes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    enabled BOOLEAN DEFAULT TRUE,
    contrast NUMERIC(4, 2) CHECK (contrast BETWEEN 0 AND 10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO themes (name, enabled, contrast)
VALUES ('Abstractica', TRUE, 7.50);

SELECT id, UPPER(name) AS display_name, contrast
FROM themes
WHERE enabled = TRUE AND contrast >= 4.5
ORDER BY created_at DESC;
