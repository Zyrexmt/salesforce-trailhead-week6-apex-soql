public class ContactSearch {
    public static List<Contact> searchForContacts(String lastName, String cep) {
        List<Contact> ctts = [SELECT Name FROM Contact WHERE (Contact.LastName = :lastName AND Contact.MailingPostalCode = :cep)];
        return ctts;
    } 
}