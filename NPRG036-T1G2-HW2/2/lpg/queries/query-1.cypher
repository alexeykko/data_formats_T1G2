//Find and lists first and last names of everyone who worked for Bank1 between the years 2000 and 2010 ordered from earliest hired one
MATCH (p:Employee)-[ rel:EMPLOYED_AT]->(:Branch)-[:BRANCH_OF]->(Bank1:Bank)
WHERE rel.from <= 2010 AND rel.to>=2000
RETURN p.firstName AS firstName, p.lastName AS lastName ORDER BY rel.from ASC