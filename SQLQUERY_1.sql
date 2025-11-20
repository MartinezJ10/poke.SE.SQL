alter PROCEDURE pokequeue.create_poke_request(
    @type NVARCHAR(255),
    @samplesize int
)
AS

SET NOCOUNT ON;
INSERT INTO pokequeue.requests(
    [type],
    [samplesize],
    [url],
    id_status
)VALUES(
    @type,
    @samplesize,
    '',
    (select id from pokequeue.status where description = 'sent')
)

select max(id) as id from pokequeue.requests;


