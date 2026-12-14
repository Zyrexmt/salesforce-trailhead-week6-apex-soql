Account[] accts = [SELECT Name,Phone FROM Account
                   WHERE (Name='SFDC Computing' AND NumberOfEmployees>25)
                   ORDER BY Name
                   LIMIT 10];
System.debug(accts.size() + ' account(s) returned.');
// Write all account info
System.debug(accts);

// ------------


String targetDepartment = 'Wingo';
Contact[] techContacts = [SELECT FirstName, LastName FROM Contact WHERE Department = :targetDepartment];
System.debug(techContacts);

// ------------

Account[] acctsWithContacts = [SELECT Name, (SELECT FirstName,LastName FROM Contacts)
                               FROM Account
                               WHERE Name = 'SFDC Computing'];
// Get child records
Contact[] cts = acctsWithContacts[0].Contacts;
System.debug('Name of first associated contact: '
             + cts[0].FirstName + ', ' + cts[0].LastName);


ContactSearch.searchForContacts('Holmes', cep)