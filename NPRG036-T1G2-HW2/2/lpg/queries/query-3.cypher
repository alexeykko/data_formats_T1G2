// Finds all clients with more than one account
MATCH (c:Client)<-[:ACCOUNT_OF]-(a:Account)
WITH c.firstName AS firstName, c.lastName AS lastName, COUNT(a) AS accountCount
WHERE accountCount > 1
RETURN firstName, lastName, accountCount