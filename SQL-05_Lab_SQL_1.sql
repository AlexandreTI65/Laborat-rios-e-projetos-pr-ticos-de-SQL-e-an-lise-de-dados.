
CREATE DATABASE IF NOT EXISTS midia_social_db;

USE midia_social_db;

USE midia_social_db;

CREATE TABLE dados_usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome_conta VARCHAR(100),
    nome_usuario VARCHAR(100),
    idade INT,
    genero VARCHAR(10),
    data_ingresso DATE,
    publicacoes INT,
    curtidas INT,
    seguidores INT,
    seguindo INT
);

USE midia_social_db;

INSERT INTO dados_usuarios
(id_usuario, nome_conta, nome_usuario, idade, genero,
data_ingresso, publicacoes, curtidas, seguidores, seguindo)
VALUES
(1, 'starlight_dancer', 'Emma Johnson', 28, 'Feminino', '2020-05-15', 120, 450, 200, 150),
(2, 'zen_master', 'Chris Roberts', 30, 'Masculino', '2019-12-20', 80, 300, 150, 180),
(3, 'neon_ninja', 'Jordan Lee', 25, 'Outro', '2021-02-10', 95, 600, 250, 220),
(4, 'sky_wanderer', 'Alex Smith', 32, 'Masculino', '2018-11-04', 200, 900, 350, 300),
(5, 'sunset_lover', 'Taylor Brown', 27, 'Feminino', '2017-09-01', 150, 800, 400, 380);
USE midia_social_db;

SELECT * FROM dados_usuarios;

SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;

SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino'
AND data_ingresso < '2020-01-01';

SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100
AND curtidas < 500;


SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';

SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;

SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;

SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200;

SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;