// CONSTRAINT
CREATE CONSTRAINT user_id_unique IF NOT EXISTS
FOR (u:User) REQUIRE u.id IS UNIQUE;

// USERS
MERGE (:User {id: 1, name: 'Ana'});
MERGE (:User {id: 2, name: 'Bruno'});
MERGE (:User {id: 3, name: 'Carla'});
MERGE (:User {id: 4, name: 'Daniel'});
MERGE (:User {id: 5, name: 'Eduarda'});
MERGE (:User {id: 6, name: 'Felipe'});
MERGE (:User {id: 7, name: 'Gabriela'});
MERGE (:User {id: 8, name: 'Henrique'});
MERGE (:User {id: 9, name: 'Isabela'});
MERGE (:User {id: 10, name: 'Joao'});

// MOVIES
MERGE (:Movie {id: 101, title: 'Inception'});
MERGE (:Movie {id: 102, title: 'Matrix'});
MERGE (:Movie {id: 103, title: 'Interstellar'});
MERGE (:Movie {id: 104, title: 'Titanic'});
MERGE (:Movie {id: 105, title: 'Avengers'});

// SERIES
MERGE (:Series {id: 201, title: 'Breaking Bad'});
MERGE (:Series {id: 202, title: 'Stranger Things'});
MERGE (:Series {id: 203, title: 'Dark'});
MERGE (:Series {id: 204, title: 'The Office'});
MERGE (:Series {id: 205, title: 'Game of Thrones'});

// GENRES
MERGE (:Genre {id: 301, name: 'Sci-Fi'});
MERGE (:Genre {id: 302, name: 'Drama'});
MERGE (:Genre {id: 303, name: 'Action'});
MERGE (:Genre {id: 304, name: 'Comedy'});
MERGE (:Genre {id: 305, name: 'Fantasy'});

// ACTORS
MERGE (:Actor {id: 401, name: 'Leonardo DiCaprio'});
MERGE (:Actor {id: 402, name: 'Keanu Reeves'});
MERGE (:Actor {id: 403, name: 'Bryan Cranston'});
MERGE (:Actor {id: 404, name: 'Millie Bobby Brown'});
MERGE (:Actor {id: 405, name: 'Emilia Clarke'});

// DIRECTORS
MERGE (:Director {id: 501, name: 'Christopher Nolan'});
MERGE (:Director {id: 502, name: 'James Cameron'});
MERGE (:Director {id: 503, name: 'Lana Wachowski'});
MERGE (:Director {id: 504, name: 'Vince Gilligan'});
MERGE (:Director {id: 505, name: 'Matt Duffer'});

// WATCHED
MATCH (u:User {id: 1}), (m:Movie {id: 101})
MERGE (u)-[:WATCHED {rating: 5}]->(m);

MATCH (u:User {id: 2}), (m:Movie {id: 102})
MERGE (u)-[:WATCHED {rating: 4}]->(m);

// ACTED_IN
MATCH (a:Actor {id: 401}), (m:Movie {id: 101})
MERGE (a)-[:ACTED_IN]->(m);

// DIRECTED
MATCH (d:Director {id: 501}), (m:Movie {id: 101})
MERGE (d)-[:DIRECTED]->(m);

// IN_GENRE
MATCH (m:Movie {id: 101}), (g:Genre {id: 301})
MERGE (m)-[:IN_GENRE]->(g);