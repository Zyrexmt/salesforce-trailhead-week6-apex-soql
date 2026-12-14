public class ContactAndLeadSearch {
    public static List<List<SObject>> searchContactsAndLeads(String parametro){
        List<List<SObject>> searchList = [FIND :parametro IN NAME FIELDS RETURNING Contact(FirstName, LastName), Lead(FirstName, LastName)];
        return searchList;
    }
}
