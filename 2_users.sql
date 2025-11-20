CREATE LOGIN PokeQueueApp WITH PASSWORD = 'Contrasena123.'

CREATE USER PokeQueueAppUser FOR LOGIN PokeQueueApp;

GRANT SELECT, INSERT, DELETE, UPDATE ON SCHEMA :: pokequeue to PokeQueueAppUser;
GRANT EXECUTE ON SCHEMA :: pokequeue to PokeQueueAppUser;
