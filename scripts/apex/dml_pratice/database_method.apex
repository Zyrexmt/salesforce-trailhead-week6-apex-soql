// 1
// Este método realiza um insert da lista recordList e define como falso a condição
// allOrNone (Tudo ou nada) (Todos ou nenhum), com isso, mesmo que 9 dos 10 inserts de erro, ele não
// retorna Exception e conclui a tarefa, ou seja, fez apenas 1 insert sem parar, os outros 9 que deram erro
// ele apenas ignora. Com isso, ele fez uma operação parcialmente bemm-sucedida
Database.insert(recordList, false);

// 2
// Aqui utilizamos o Database.SaveResult[] results para armazenar os resultados do insert demonstrado acima.
// Com isso, se torna possivel saber qual insert deu certo e qual deu erro (Exception). 
Database.SaveResult[] results = Database.insert(recordList, false);
// Para demais operações DML, são utilizados outras keywords para informar que tipo de resultado queremos
// salvar. Como: upsert utiliza Database.UpsertResult e delete Database.DeleteResult.

// 3 
// Atualmente insert recordList; equivale a Database.insert(recordList); e Database.insert(recordList, true); 
// Pois o insert padrão retorna erro no debug, e pode ser visto através do Exception, já os demais também 
// retornam erro pois o padrão do método Database é allOrNone True, ou seja, se uma das operações retornar
// exception, ele cancela toda a operação.

// 4
// Abaixo segue um código de exemplo que utiliza o método Database para inserir os dados no banco de dados
// com a condição de sucesso parcial ativada, ou seja, mesmo que algum deles não cumpra os requisitos obrigatórios
// ele realizara o insert dos demais, e depois poderá ser possivel consultar quais foram bem sucedidos e quais
// falharam.

// Create a list of contacts
List<Contact> conList = new List<Contact> {
        new Contact(FirstName='Joe',LastName='Smith',Department='Finance'),
        new Contact(FirstName='Kathy',LastName='Smith',Department='Technology'),
        new Contact(FirstName='Caroline',LastName='Roth',Department='Finance'),
        new Contact()};
// Bulk insert all contacts with one DML call
Database.SaveResult[] srList = Database.insert(conList, false, AccessLevel.User_mode);
// Iterate through each returned result
for (Database.SaveResult sr : srList) {
    if (sr.isSuccess()) {
        // Operation was successful, so get the ID of the record that was processed
        System.debug('Successfully inserted contact. Contact ID: ' + sr.getId());
    } else {
        // Operation failed, so get all errors
        for(Database.Error err : sr.getErrors()) {
            System.debug('The following error has occurred.');
            System.debug(err.getStatusCode() + ': ' + err.getMessage());
            System.debug('Contact fields that affected this error: ' + err.getFields());
	 }
    }
}

// 5
// Você deve usar instruções DML ou métodos Database?

// 5.1
// Use instruções DML se quiser que qualquer erro que ocorra durante o processamento DML em massa seja gerado 
// como uma exceção do Apex que interrompe imediatamente o fluxo de controle (usando blocos try. . .catchCópia). 
// Esse comportamento é similar à maneira como exceções são tratadas na maioria das linguagens de procedimento 
// de bancos de dados.

// 5.2
// Use métodos de classe Database se quiser permitir o sucesso parcial de uma operação DML em massa — se um 
// registro falhar, o restante da operação DML ainda pode ser bem-sucedida. Seu aplicativo pode então 
// inspecionar os registros rejeitados e possivelmente tentar efetuar a operação novamente. Ao utilizar esse 
// formato, você pode escrever um código que nunca gere erros de exceção de DML. Em vez disso, seu código pode
// usar a lista de resultados apropriada para julgar o sucesso ou a falha. Observe que métodos Database
// também incluem uma sintaxe compatível com exceções geradas, semelhante às instruções DML.