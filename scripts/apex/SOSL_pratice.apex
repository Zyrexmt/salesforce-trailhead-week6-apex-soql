/*
 Primeiro, a variável soslFindClauseCópia é atribuída à consulta de pesquisa, que consiste em dois termos 
 (Wingo e SFDC) combinados pelo operador lógico OR. A consulta SOSL faz referência a esta variável local 
 precedendo-a por dois pontos, também chamado de vinculação. A consulta SOSL resultante procura por Wingo ou SFDC 
 em qualquer campo. Este exemplo fornece todas as contas da amostra, pois cada uma contém um campo com uma 
 das palavras. Os resultados da pesquisa SOSL são exibidos em uma lista de listas. Cada lista contém registros 
 encontrados. Neste caso, a lista tem dois elementos: uma lista de contas no índice 0 
 e uma lista de contatos no índice 1. 
*/

String soslFindClause = 'Wingo OR SFDC';
List<List<sObject>> searchList = [FIND :soslFindClause IN ALL FIELDS
                    RETURNING Account(Name),Contact(FirstName,LastName,Department)];
Account[] searchAccounts = (Account[])searchList[0];
Contact[] searchContacts = (Contact[])searchList[1];
System.debug('Found the following accounts.');
for (Account a : searchAccounts) {
    System.debug(a.Name);
}
System.debug('Found the following contacts.');
for (Contact c : searchContacts) {
    System.debug(c.LastName + ', ' + c.FirstName);
}