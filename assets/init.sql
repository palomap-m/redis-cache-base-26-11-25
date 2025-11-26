CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

CREATE TABLE generos(
    id SERIAL PRIMARY KEY,
    nome TEXT NOT NULL UNIQUE
);

CREATE TABLE livros (
    id SERIAL PRIMARY KEY,
    titulo TEXT NOT NULL,
    genero_id INTEGER NOT NULL,
    CONSTRAINT fk_genero
        FOREIGN KEY (genero_id)
        REFERENCES generos(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO usuarios (nome, email) VALUES
('Maria Silva', 'maria.silva@example.com'),
('João Pereira', 'joao.pereira@example.com'),
('Ana Souza', 'ana.souza@example.com');

INSERT INTO generos (nome) VALUES
('Ficção'),
('Fantasia'),
('Suspense'),
('Romance'),
('Tecnologia');

INSERT INTO livros (titulo, genero_id) VALUES
('O Hobbit', 2),
('1984', 1),
('O Código Da Vinci', 3),
('Orgulho e Preconceito', 4),
('Clean Code', 5);