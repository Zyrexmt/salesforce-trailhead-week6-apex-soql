public class AccountHandler {
    public static Account insertNewAccount(String nameAccount) {
        Account newAcc = new Account(Name = nameAccount);
        Database.SaveResult sr = Database.insert(newAcc, false);
        if(sr.isSuccess()) {
            return newAcc;
        } else {
            return null;
        }
    }
}