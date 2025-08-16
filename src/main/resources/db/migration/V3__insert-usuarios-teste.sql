-- Inserindo usuários de teste
-- Senha para todos: 123456 (criptografada com BCrypt)

INSERT INTO usuarios (login, senha, email, ativo) VALUES
('admin', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'admin@forumhub.com', TRUE),
('usuario1', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'usuario1@forumhub.com', TRUE),
('maria.silva', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'maria.silva@email.com', TRUE),
('joao.santos', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'joao.santos@email.com', TRUE),
('ana.costa', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'ana.costa@email.com', TRUE),
('pedro.oliveira', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'pedro.oliveira@email.com', TRUE),
('carla.mendes', '$2a$10$Y50UaMFOxteibQEYLrwuHeehHYfcoafCopUazP12.rqB41bsolF5.', 'carla.mendes@email.com', TRUE);