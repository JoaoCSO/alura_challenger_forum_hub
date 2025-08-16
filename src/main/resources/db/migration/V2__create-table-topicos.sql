-- Criação da tabela de tópicos
CREATE TABLE topicos (
    id BIGINT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(255) NOT NULL,
    mensagem TEXT NOT NULL,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'NAO_RESPONDIDO',
    autor VARCHAR(100) NOT NULL,
    curso VARCHAR(100) NOT NULL,

    PRIMARY KEY(id)
);

-- Criando índice único para evitar duplicação (título + primeiros 100 chars da mensagem)
CREATE UNIQUE INDEX uk_topicos_titulo_mensagem ON topicos (titulo, mensagem(100));

-- Índice para melhorar performance de buscas por curso
CREATE INDEX idx_topicos_curso ON topicos (curso);

-- Índice para melhorar performance de buscas por data
CREATE INDEX idx_topicos_data_criacao ON topicos (data_criacao);