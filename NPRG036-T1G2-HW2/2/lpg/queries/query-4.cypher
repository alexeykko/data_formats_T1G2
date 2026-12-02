// Finds all of the clients with accounts that have interest higher than 3% on atleast one of their account
MATCH (c:Client)<-[:ACCOUNT_OF]-(a:Account)
WITH c, SUM(a.amount) AS totalBalance, MAX(a.interest) AS maxInterest
WHERE maxInterest > 0.03
RETURN c.firstName + ' ' + c.lastName AS fullName, totalBalance