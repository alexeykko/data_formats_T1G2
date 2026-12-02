CREATE CONSTRAINT FOR (b:Bank) REQUIRE b.bankNumber IS UNIQUE;
CREATE CONSTRAINT FOR (a:Account) REQUIRE a.number IS UNIQUE;

MERGE (Bank1:Bank { bankNumber: 2000}) ON CREATE SET Bank1.name='Big Bank'
MERGE (Bank2:Bank { bankNumber: 3333}) ON CREATE SET Bank2.name='International Bank'
MERGE (Bank3:Bank { bankNumber: 9090}) ON CREATE SET Bank3.name='Western Private Bank'
MERGE (Bank4:Bank { bankNumber: 1111}) ON CREATE SET Bank4.name='Empty Bank'

MERGE (Client1:Person:Client {firstName:'Jan', lastName:'Novak', middleName:['Josef'], mail:'novak@example.com'})
MERGE (Client2:Person:Client {firstName:'John', lastName:'Smith', mail:'smith@example.com'})
MERGE (Client3:Person:Client {firstName:'Carlos', lastName:'Sainz', middleName:['Vázquez', 'de Castro'], mail:'sainz@example.com'})
MERGE (Client4:Person:Client {firstName:'Jonh', lastName:'Nobody', mail:'nobody@example.com'})

MERGE (Branch1:Branch {openingHour: localtime('09:30:00'), closingHour: localtime('16:00:00')})
MERGE (Branch1)-[:BRANCH_OF]->(Bank1)
MERGE (Branch2:Branch {openingHour: localtime('09:45:00'), closingHour: localtime('19:00:00')})
MERGE (Branch2)-[:BRANCH_OF]->(Bank1)
MERGE (Branch3:Branch {openingHour: localtime('07:00:00'), closingHour: localtime('14:30:00')})
MERGE (Branch3)-[:BRANCH_OF]->(Bank1)
MERGE (Branch4:Branch {openingHour: localtime('10:30:00'), closingHour: localtime('12:00:00')})
MERGE (Branch4)-[:BRANCH_OF]->(Bank2)

MERGE (Employee1:Person:Employee {firstName:'Jack', lastName:'Black'})
MERGE (Employee1)-[:EMPLOYED_AT {from:1990, to:2010}]->(Branch2)
MERGE (Employee2:Person:Employee {firstName:'Trevor', lastName:'Smith'})
MERGE (Employee2)-[:EMPLOYED_AT {from:2007, to:2020}]->(Branch2)
MERGE (Employee3:Person:Employee {firstName:'Jane', lastName:'Smith'})
MERGE (Employee3)-[:EMPLOYED_AT {from:1990, to:1993}]->(Branch4)
MERGE (Employee4:Person:Employee {firstName:'Josh', lastName:'Williams'})
//not included in rdf:
MERGE (Employee3)-[:EMPLOYED_AT {from:1993, to: 2015}]->(Branch3)
//-----------------------

MERGE (Client1)-[:CLIENT_OF]->(Bank1)
MERGE (Client1)-[:CLIENT_OF]->(Bank2)
MERGE (Client2)-[:CLIENT_OF]->(Bank3)
MERGE (Client3)-[:CLIENT_OF]->(Bank1)

MERGE (Account1:Account {number: 789537234, amount:0.0, interest: 0.03})
MERGE (Account1)-[:ACCOUNT_AT]->(Bank1)
MERGE (Account1)-[:ACCOUNT_OF]->(Client1)
MERGE (Account2:Account {number: 789537231, amount:60032.45, interest: 0.039})
MERGE (Account2)-[:ACCOUNT_AT]->(Bank2)
MERGE (Account2)-[:ACCOUNT_OF]->(Client1)
MERGE (Account3:Account {number: 600111332, amount:2000000.01, interest: 0.05})
MERGE (Account3)-[:ACCOUNT_AT]->(Bank3)
MERGE (Account3)-[:ACCOUNT_OF]->(Client2)
MERGE (Account4:Account {number: 600111331, amount:20.12, interest: 0.001})
MERGE (Account4)-[:ACCOUNT_AT]->(Bank3)
MERGE (Account4)-[:ACCOUNT_OF]->(Client2)
MERGE (Account5:Account {number: 500500500, amount:4001.20, interest: 0.02})
MERGE (Account5)-[:ACCOUNT_AT]->(Bank1)
MERGE (Account5)-[:ACCOUNT_OF]->(Client3)

MERGE (Person1:Person {firstName:'Petr', lastName:'Novotny'})

