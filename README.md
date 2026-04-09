# Projeto Neo4j - Serviço de Streaming

## Descrição
Este projeto apresenta a modelagem de um banco de dados em grafos para um serviço de streaming de filmes e séries utilizando Neo4j.

O objetivo é representar usuários, conteúdos e seus relacionamentos de forma que o modelo possa apoiar futuras recomendações personalizadas.

## Entidades do grafo
- User
- Movie
- Series
- Genre
- Actor
- Director

## Relacionamentos
- WATCHED {rating}
- ACTED_IN
- DIRECTED
- IN_GENRE

## Estrutura do modelo
O grafo foi construído com foco nos relacionamentos entre usuários e conteúdos, permitindo representar:
- quais filmes e séries um usuário assistiu
- a nota dada pelo usuário ao conteúdo
- os atores que participaram das obras
- os diretores responsáveis
- os gêneros de cada filme ou série

## Regras aplicadas
Foram utilizadas constraints para evitar a duplicidade de identificadores dos nós, garantindo que cada entidade possua um ID único.

Exemplo:
```cypher
CREATE CONSTRAINT user_id_unique IF NOT EXISTS
FOR (u:User) REQUIRE u.id IS UNIQUE;
