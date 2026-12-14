Contact[] contactsDel = [SELECT Id FROM Contact WHERE LastName='Smith'];
delete contactsDel;

// Neste DML ele selecionou todos os Contatos que tem sobrenome 'Smith' e pegou o ID de cada um,
// a partir disso ele salvou todos os ID's retornados em uma lista, e lançou um comando delete
// para todos os ID's presentes na lista. Ou seja, todos os contatos com sobrenome 'Smith' foram
// apagados do banco de dados. 