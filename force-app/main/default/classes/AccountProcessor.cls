public class AccountProcessor {
    public static void updateAccountDescriptions(List<Account> accList) {
        if (accList == null || accList.isEmpty()) {
            System.debug('Account list is null or empty');
            return;
        }

        for (Account acc : accList) {
            applyStandardFormatting(acc);
        }
        Database.SaveResult[] srList = Database.update(accList, false, AccessLevel.USER_MODE);
        inspectResults(srList);
    }

    private static void applyStandardFormatting(Account acc) {
        String timestamp = String.valueOf(Datetime.now());
        if (String.isBlank(acc.Description)) {
            acc.Description = 'Account updated on: ' +timestamp;
        } else {
            acc.Description += ' | Last processed: ' + timestamp;
        }
    }

    private static void inspectResults(Database.SaveResult[] results) {
        for (Database.SaveResult sr : results) {
            if (sr.isSuccess()) {
                System.debug('Successfully updated account. Account ID: ' +sr.getId());
            } else {
                for (Database.Error err : sr.getErrors()){
                    System.debug('The following error has occurred');
                    System.debug(err.getStatusCode() + ' : ' + err.getMessage() );
                    System.debug('Accounts fields that affected this error: ' + err.getFields());
                }
            }
        }
    }
}