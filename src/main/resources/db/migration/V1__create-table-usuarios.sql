-- Criação da tabela de usuários
CREATE TABLE usuarios (
    id BIGINT NOT NULL AUTO_INCREMENT,
    login VARCHAR(100) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,

    PRIMARY KEY(id)
);

-- Criando índice único para login separadamente
CREATE UNIQUE INDEX uk_usuarios_login ON usuarios (login);