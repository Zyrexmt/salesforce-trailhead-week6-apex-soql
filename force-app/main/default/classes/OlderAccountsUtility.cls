public class OlderAccountsUtility {

    public static void updateOlderAccounts() {
        Account[] oldAccounts = [SELECT Id, Name, Description FROM Account ORDER BY CreatedDate ASC LIMIT 5];

        for(Account c: oldAccounts) {
            c.Description = 'Heritage Account';
        }
        System.debug(oldAccounts);
        update oldAccounts;
    }
}