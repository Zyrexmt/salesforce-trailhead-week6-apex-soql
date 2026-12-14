OlderAccountsUtility.updateOlderAccounts();

StringListTest.generateStringList(4);

AccountHandler.insertNewAccount('');


insert new Contact(FirstName = 'John', LastName = 'Smith');
insert new Lead(FirstName = 'Jane', LastName = 'Smith', Company = 'Teste');

System.debug([SELECT Id, FirstName, LastName, Company FROM Lead WHERE LastName = 'Smith']);

List<List<SObject>> r = ContactAndLeadSearch.searchContactsAndLeads('Smith');
System.debug(r[0]);
System.debug(r[1]);

System.debug(ContactAndLeadSearch.searchContactsAndLeads('Smith')[1]);