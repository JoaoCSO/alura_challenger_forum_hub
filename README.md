# 🚀 FórumHub API

Uma API REST completa para gerenciamento de fóruns, desenvolvida com **Spring Boot 3** e **Java 17**. Projeto desenvolvido como parte do Challenge Backend da Alura.

## 📋 Sobre o Projeto

O **FórumHub** é uma API REST que replica as funcionalidades de um fórum de discussões, permitindo aos usuários criar, listar, atualizar e excluir tópicos de discussão. O projeto implementa autenticação JWT, validações robustas e segue as melhores práticas do padrão REST.

### ✨ Funcionalidades

- 🔐 **Autenticação JWT** - Sistema de login seguro com tokens
- 📝 **CRUD Completo** - Criar, listar, visualizar, atualizar e excluir tópicos
- 🔍 **Filtros Avançados** - Busca por curso, ano e paginação
- ✅ **Validações** - Validação de dados e regras de negócio
- 🛡️ **Segurança** - Proteção de rotas e tratamento de erros
- 📊 **Paginação** - Listagem paginada de resultados
- 🗄️ **Migrations** - Controle de versão do banco de dados

## 🛠️ Tecnologias Utilizadas

- **Java 17**
- **Spring Boot 3.2.x**
- **Spring Security** - Autenticação e autorização
- **Spring Data JPA** - Persistência de dados
- **MySQL 8+** - Banco de dados
- **Flyway** - Migrations do banco
- **JWT (java-jwt)** - Tokens de autenticação
- **Bean Validation** - Validação de dados
- **Lombok** - Redução de código boilerplate
- **Maven** - Gerenciamento de dependências

## 🏗️ Arquitetura

```
src/
├── main/
│   ├── java/com/alura/forumhub/
│   │   ├── controller/          # Controllers REST
│   │   ├── domain/              # Entidades e DTOs
│   │   │   ├── topico/
│   │   │   └── usuario/
│   │   ├── infra/               # Configurações de infraestrutura
│   │   │   ├── security/
│   │   │   └── exception/
│   │   ├── service/             # Serviços de negócio
│   │   └── ForumhubApplication.java
│   └── resources/
│       ├── db/migration/        # Scripts SQL Flyway
│       └── application.properties
```

## 🚀 Como Executar

### Pré-requisitos

- Java 17+
- MySQL 8+
- Maven 3.6+

### 1. Clone o repositório
```bash
git clone https://github.com/JoaoCSO/alura_challenger_forum_hub
cd alura_challenger_forum_hub
```

### 2. Configure o banco de dados
```sql
CREATE DATABASE forumhub_db;
```

### 3. Configure as propriedades
Edite o arquivo `src/main/resources/application.properties`:

```properties
# Configurações do Banco de Dados
spring.datasource.url=jdbc:mysql://localhost:3306/forumhub_db
spring.datasource.username=seu_usuario_aqui
spring.datasource.password=sua_senha_aqui

# Configurações do JWT
jwt.secret=sua-chave-secreta-jwt-256-bits
jwt.expiration=2
```

### 4. Execute a aplicação
```bash
mvn spring-boot:run
```

A aplicação estará disponível em: `http://localhost:8080`

## 🔑 Autenticação

### Login
```http
POST /login
Content-Type: application/json

{
    "login": "admin",
    "senha": "123456"
}
```

**Resposta:**
```json
{
    "token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
    "tipo": "Bearer",
    "expiraEm": 7200
}
```

### Usuários pré-cadastrados para teste:
| Login | Senha | Email |
|-------|-------|-------|
| `admin` | `123456` | admin@forumhub.com |
| `usuario1` | `123456` | usuario1@forumhub.com |
| `maria.silva` | `123456` | maria.silva@email.com |
| `joao.santos` | `123456` | joao.santos@email.com |
| `ana.costa` | `123456` | ana.costa@email.com |

## 📡 Endpoints da API

### Autenticação
| Método | Endpoint | Descrição |
|--------|----------|-----------|
| POST | `/login` | Realizar login |

### Tópicos
| Método | Endpoint | Descrição | Auth |
|--------|----------|-----------|------|
| GET | `/topicos` | Listar tópicos com paginação | ✅ |
| GET | `/topicos/{id}` | Buscar tópico por ID | ✅ |
| POST | `/topicos` | Criar novo tópico | ✅ |
| PUT | `/topicos/{id}` | Atualizar tópico | ✅ |
| DELETE | `/topicos/{id}` | Excluir tópico | ✅ |

## 📝 Exemplos de Uso

### Criar um tópico
```http
POST /topicos
Authorization: Bearer {token}
Content-Type: application/json

{
    "titulo": "Como configurar Spring Boot?",
    "mensagem": "Estou com dificuldades para configurar meu primeiro projeto Spring Boot. Alguém pode me ajudar?",
    "autor": "João Santos",
    "curso": "Spring Framework"
}
```

### Listar tópicos com filtros
```http
GET /topicos?curso=Spring&ano=2024&page=0&size=10
Authorization: Bearer {token}
```

### Atualizar um tópico
```http
PUT /topicos/1
Authorization: Bearer {token}
Content-Type: application/json

{
    "titulo": "Título atualizado",
    "mensagem": "Mensagem atualizada com mais detalhes"
}
```

## 🔍 Filtros e Paginação

- **Por curso**: `/topicos?curso=Spring`
- **Por ano**: `/topicos?ano=2024`  
- **Combinado**: `/topicos?curso=Spring&ano=2024`
- **Paginação**: `/topicos?page=0&size=10`
- **Ordenação**: `/topicos?sort=dataCriacao,desc`

## ✅ Validações

- **Título**: obrigatório, entre 5 e 255 caracteres
- **Mensagem**: obrigatória, mínimo 10 caracteres
- **Autor**: obrigatório, entre 2 e 100 caracteres
- **Curso**: obrigatório, entre 2 e 100 caracteres
- **Duplicação**: não permite tópicos com mesmo título e mensagem

## 🛡️ Segurança

- Autenticação JWT obrigatória em todas as rotas (exceto login)
- Tokens com expiração configurável
- Senhas criptografadas com BCrypt
- Proteção contra ataques comuns (CSRF, etc.)

## 📊 Status de Tópicos

- `NAO_RESPONDIDO` - Tópico criado, aguardando resposta
- `NAO_SOLUCIONADO` - Tópico com respostas, mas não resolvido  
- `SOLUCIONADO` - Tópico resolvido
- `FECHADO` - Tópico encerrado

## 🗄️ Banco de Dados

O projeto utiliza **Flyway** para controle de versão do banco. As migrations estão em `src/main/resources/db/migration/`:

- `V1__create-table-usuarios.sql` - Criação da tabela de usuários
- `V2__create-table-topicos.sql` - Criação da tabela de tópicos
- `V3__insert-usuarios-teste.sql` - Dados de teste de usuários
- `V4__insert-topicos-teste.sql` - Dados de teste de tópicos

## 🧪 Testando a API

### Com Postman
1. Importe a collection (se disponível)
2. Faça login para obter o token
3. Use o token no header `Authorization: Bearer {token}`

### Com curl
```bash
# Login
curl -X POST http://localhost:8080/login \
  -H "Content-Type: application/json" \
  -d '{"login":"admin","senha":"123456"}'

# Listar tópicos
curl -X GET http://localhost:8080/topicos \
  -H "Authorization: Bearer {seu-token}"
```

## 📈 Melhorias Futuras

- [ ] Documentação Swagger/OpenAPI
- [ ] Testes unitários e de integração
- [ ] CI/CD Pipeline
- [ ] Relacionamento entre Usuários e Tópicos
- [ ] Sistema de notificações
- [ ] Soft delete para tópicos

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

---

⭐ **Se este projeto foi útil para você, considere dar uma estrela!**

---

*Projeto desenvolvido como parte do Challenge Backend da [Alura](https://www.alura.com.br/) 🚀*