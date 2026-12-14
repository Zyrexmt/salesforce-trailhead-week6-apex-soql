List<Account> newAccts = new List<Account>();
newAccts.add(new Account (Name = 'My New Account', Description = 'Original Description'));
newAccts.add(new Account (Name = 'My Second New Account'));

try {
    insert as user newAccts;
    System.debug('Successfully inserted ' + newAccts.size() + ' accounts.');
} catch (Exception e) {
    System.debug('An error inserting the records occurred: ' + e.getMessage());
}

AccountProcessor.updateAccountDescriptions(newAccts);
