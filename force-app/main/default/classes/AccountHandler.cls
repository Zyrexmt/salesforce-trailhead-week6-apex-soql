public class AccountHandler {
    public static void insertAccount(Integer value) {
        Integer count = 1;
        List<Account> addAccounts = new List<Account>();
        while (count <= value) {
            Account store = new Account();
            store.Name = 'Acme Inc '+ count;
            store.AccountNumber = 'A000'+count;
            addAccounts.add(store);
            System.debug('Conta numero '+ count+' adicionada.');
            System.debug(addAccounts);
            count++;
        }
        System.debug('Numero de contas adicionados: '+ addAccounts.size());
        System.debug(addAccounts);
        insert addAccounts;
    }
}