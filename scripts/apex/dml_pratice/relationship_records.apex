// 1
// Neste código é possível ver como é feita a inserção de um Contato com o seu registro relacionado Conta.
// O contato é criado e para informar a conta a que pertence é definido o campo AccountId com o valor de acctID.
// Valor este que foi obtido após resgatar o id da conta criada no mesmo codigo. Ou seja, para isso, você precisa
// resgatar o Id da conta antes de criar o usuario, para que você possa atribuir o valor para o campo designado.

Account acct = new Account(Name='SFDC Account');
insert as user acct;
// Once the account is inserted, the sObject will be
// populated with an ID.
// Get this ID.
ID acctID = acct.ID;
// Add a contact to this account.
Contact mario = new Contact(
    FirstName='Mario',
    LastName='Ruiz',
    Phone='415.555.1212',
    AccountId=acctID);
insert as user mario;

// 2
// É necessário 2 updates para realizar atualiações em objetos relacionados
// Neste código, ele realiza a alteração do campo Industry na Conta relacionada a este Contato,
// além de atualizar o telefone da conta. Ou seja, ele acessou a conta deste usuario e atualizou o tipo de
// industria dela. Mas para isso ele precisa de um update para atualizar o telefone, e um outro update apenas para
// atualizar o campo do objeto relacionado.

// Query for the contact, which has been associated with an account.
Contact queriedContact = [SELECT Account.Name
                          FROM Contact
                          WHERE FirstName = 'Mario' AND LastName='Ruiz'
					 WITH USER_MODE
                          LIMIT 1];
// Update the contact's phone number
queriedContact.Phone = '(415)555-1213';
// Update the related account industry
queriedContact.Account.Industry = 'Technology';
// Make two separate calls
// 1. This call is to update the contact's phone.
update queriedContact;
// 2. This call is to update the related account's Industry field.
update as user queriedContact.Account;

// 3
// Ao deletar uma objeto Pai, todos os objetos Filhos são apagados juntos, desde que dependam deste objeto Pai.
// No exemplo abaixo, se a conta SFDC for excluida, todos os contatos relacionados a ela serão apagados 
// automaticamente, sem precisar definir ou especificar nada.
Account[] queriedAccounts = [SELECT Id FROM Account WHERE Name='SFDC Account' WITH USER_MODE];
delete as user queriedAccounts;