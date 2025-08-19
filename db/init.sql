-- Création de la base (sera ignorée si déjà créée par MYSQL_DATABASE)
DROP DATABASE IF EXISTS jokesdb;
CREATE DATABASE jokesdb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE jokesdb;

-- Création de la table
CREATE TABLE IF NOT EXISTS jokes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Insertion de quelques blagues
INSERT INTO jokes (content) VALUES 
('Pourquoi les développeurs aiment JavaScript ? Parce qu’ils aiment vivre dangereusement.'),
('Comment appelle-t-on un développeur qui ne sait pas coder ? Un designer.'),
('Comment un programmeur répare-t-il un bug de dernière minute ? Avec du duct tape et des prières.'),
('Un développeur entre dans un bar… puis oublie de commit et perd tout.'),
('Comment un dev fait-il du sport ? Il court après les deadlines.'),
('Il y a 10 types de gens dans le monde. Ceux qui parlent binaire, et les autres.'),
('Il y a deux sortes de gens : ceux qui comprennent la notion de récursivité et ceux qui ne comprennent pas qu’il y a deux sortes de gens : ceux qui comprennent la notion de récursivité et ceux qui ne comprennent pas qu’il y a deux sortes de gens...'),
('Toc Toc. Qui est là ? *Très longue pause* C''est Internet Explorer');
