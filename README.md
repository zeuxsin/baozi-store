# Baozi Store – API REST

Trabalho da disciplina **Desenvolvimento Web Back-End** (UNINTER).
Aluno: Erik de Oliveira Freitas – RU 5319534

API REST para controle de clientes, produtos e pedidos de uma loja de pão chinês (baozi).

## Tecnologias
- Java 17+
- Spring Boot 3 (Spring Web, Spring Data JPA)
- Banco H2 em arquivo (MySQL opcional, ver `application.properties`)
- Postman para os testes

## Estrutura
```
src/main/java/com/baozistore
├── BaoziStoreApplication.java
├── model        -> Cliente, Produto, Pedido (entidades JPA)
├── repository   -> ClienteRepository, ProdutoRepository, PedidoRepository
└── controller   -> ClienteController, ProdutoController, PedidoController
```

## Como executar
```bash
mvn spring-boot:run
```
Ou abra o projeto no IntelliJ / Eclipse / VS Code e rode a classe `BaoziStoreApplication`.

A API sobe em `http://localhost:8080`.
Console do banco H2: `http://localhost:8080/h2-console` (JDBC URL `jdbc:h2:file:./data/baozistore`, usuário `sa`, senha em branco).

## Endpoints
| Método | Rota | Descrição |
|---|---|---|
| POST | /clientes | Cadastra cliente |
| GET | /clientes | Lista todos os clientes |
| GET | /clientes/{id} | Consulta cliente por ID |
| PUT | /clientes/{id} | Atualiza cliente (opcional) |
| DELETE | /clientes/{id} | Apaga cliente |
| POST | /produtos | Cadastra produto |
| GET | /produtos | Lista todos os produtos |
| GET | /produtos/{id} | Consulta produto por ID |
| PUT | /produtos/{id} | Atualiza produto (opcional) |
| DELETE | /produtos/{id} | Apaga produto |
| POST | /pedidos | Registra pedido |
| GET | /pedidos | Lista todos os pedidos |
| GET | /pedidos/{id} | Consulta pedido por ID |
| PUT | /pedidos/{id} | Atualiza pedido (opcional) |
| DELETE | /pedidos/{id} | Apaga pedido |

## Exemplos de JSON
Cliente:
```json
{ "nome": "Erik5319534", "clienteDesde": "2026-11-30" }
```
Produto:
```json
{ "nome": "Baozi de Carne de Porco", "preco": 8.50, "estoque": true }
```
Pedido:
```json
{ "clienteId": 1, "produtoId": 1, "quantidade": 6 }
```

## Testes no Postman
Importe o arquivo `BaoziStore.postman_collection.json` no Postman (File → Import) e execute as requisições na ordem numerada.

## Rodando no Windows sem configurar nada
Dê dois cliques em **`run.bat`**. Ele usa o Java 17+ e o Maven do seu computador; se não encontrar,
baixa versões portáteis para a pasta `.tools` (nada é instalado no sistema) e sobe a API em `http://localhost:8080`.

Para zerar o banco (IDs voltam a começar em 1), feche a API e dê dois cliques em **`limpar-banco.bat`**.
