// finds people a bank could want to have as a client that aren't already their clients and have more than 5000 in one of their bank accounts
// returns the first and last name of the person with the name of the bank that could want them as a client
MATCH (p:Person)<-[ :ACCOUNT_OF]-(a :Account)
MATCH (b:Bank)
WHERE NOT EXISTS {(p:Person)-[ :CLIENT_OF]->( b:Bank)} AND a.amount > 5000
RETURN p.firstName AS firstName, p.lastName AS lastName, b.name AS Bank ORDER BY a.amount DESC