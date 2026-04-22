# 🖥️ InfraDesk - Sistema de Gestão de Chamados e Infraestrutura

Este projeto é uma aplicação backend desenvolvida em Java utilizando Spring Boot, voltada para o gerenciamento de chamados técnicos, usuários e recursos de infraestrutura de TI.

A aplicação foi construída seguindo os princípios da Clean Architecture, garantindo organização, escalabilidade e separação de responsabilidades, simulando um ambiente real de sistemas corporativos.

## 🚀 Funcionalidades
- Cadastro e gerenciamento de usuários
- Controle de chamados (tickets)
- Definição de prioridade e status dos chamados
- Atribuição de técnicos aos tickets
- Gerenciamento de acessos VPN
- Registro de envio de e-mails
- Estrutura preparada para pagamentos
- API REST documentada com Swagger/OpenAPI

## 🛠️ Tecnologias Utilizadas
- Java 21
- Spring Boot
- Spring Data JPA
- Hibernate
- PostgreSQL
- Flyway Migrations
- Dockerfile & Docker Compose
- Swagger/OpenAPI
- Maven

## 🧠 Conceitos Aplicados
- Clean Architecture (Domain, Application, Infrastructure)
- API RESTful
- Injeção de dependência
- ORM com JPA/Hibernate
- Versionamento de banco com Flyway
- Containerização com Docker
- Separação de responsabilidades (SRP)
- Organização de código em camadas desacopladas

## 🔑 Estrutura do Projeto
- domain → Entidades e regras de negócio
- application → Casos de uso e serviços
- infrastructure → Controllers, configs e integrações externas

## ⚙️ Banco de Dados

O projeto utiliza PostgreSQL com controle de versão através do Flyway.

As migrations são executadas automaticamente ao iniciar a aplicação.

## ▶️ Como executar o projeto

# Build do projeto
- ./mvnw clean package -DskipTests

# Subir com Docker
- docker-compose up --build

## 🌐 Acessos

- API: http://localhost:8084
- Swagger: http://localhost:8084/swagger-ui/index.html
- Banco: localhost:5434

## 📌 Observações
Variáveis de ambiente são utilizadas para dados sensíveis
O banco de dados é persistido via Docker volume
Projeto preparado para futuras integrações (auth, mensageria, etc.)

## 📈 Próximos Passos
- Criar o Front-End da aplicação
- Implementar autenticação com JWT
- Integração com OAuth2 (Google)
Adicionar RabbitMQ
Criar frontend (React ou Next.js)
Deploy em cloud
