-- init.sql: creates minimal table and sample data for the mini-lab
CREATE TABLE IF NOT EXISTS items (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO items (name, description) VALUES
    ('Sample item 1', 'First seeded row'),
    ('Sample item 2', 'Second seeded row'),
    ('Sample item 3', 'Third seeded row');
