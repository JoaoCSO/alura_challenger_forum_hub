-- Inserindo tópicos de exemplo para teste

INSERT INTO topicos (titulo, mensagem, autor, curso, status, data_criacao) VALUES

('Como configurar Spring Boot pela primeira vez?',
 'Estou começando com Spring Boot e tenho dificuldades para configurar meu primeiro projeto. Alguém pode me dar dicas sobre as configurações iniciais necessárias?',
 'João Santos', 'Spring Framework', 'NAO_RESPONDIDO',
 '2024-01-15 10:30:00'),

('Erro de conexão com banco MySQL',
 'Estou recebendo erro de conexão com o banco MySQL. Já verifiquei as configurações no application.properties mas ainda não funciona. O erro é: Communications link failure.',
 'Maria Silva', 'Spring Boot', 'NAO_SOLUCIONADO',
 '2024-01-20 14:15:00'),

('Dúvida sobre consultas JPA customizadas',
 'Como criar consultas customizadas usando JPA Repository? Preciso filtrar dados por data e também fazer joins entre tabelas. Qual é a melhor abordagem?',
 'Ana Costa', 'Spring Data JPA', 'NAO_RESPONDIDO',
 '2024-02-05 09:45:00'),

('Implementação de autenticação JWT',
 'Qual a melhor forma de implementar autenticação JWT em uma API Spring Boot? Estou seguindo alguns tutoriais mas ficou confuso sobre os filtros de segurança.',
 'Pedro Oliveira', 'Spring Security', 'SOLUCIONADO',
 '2024-02-10 16:20:00'),

('Validação de dados com Bean Validation',
 'Como usar as anotações de validação do Bean Validation corretamente? Preciso validar CPF, email e campos obrigatórios. Existe alguma validação customizada?',
 'Carla Mendes', 'Validation', 'NAO_RESPONDIDO',
 '2024-02-15 11:00:00'),

('Problemas com Flyway Migration',
 'Minha migration do Flyway não está executando. O erro menciona algo sobre versioning. Como posso corrigir e forçar a execução das migrations pendentes?',
 'João Santos', 'Flyway', 'NAO_SOLUCIONADO',
 '2024-02-20 13:30:00'),

('Deploy da aplicação Spring Boot',
 'Como fazer deploy de uma aplicação Spring Boot em produção? Quais são as melhores práticas para configurar profiles de produção e desenvolvimento?',
 'Maria Silva', 'Spring Boot', 'NAO_RESPONDIDO',
 '2024-02-25 08:15:00'),

('Tratamento de exceções globais',
 'Como implementar um tratamento de exceções global usando @ControllerAdvice? Quero padronizar as respostas de erro da minha API REST.',
 'Ana Costa', 'Spring Web', 'SOLUCIONADO',
 '2024-03-01 15:45:00');