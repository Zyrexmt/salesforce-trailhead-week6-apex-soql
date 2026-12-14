//ContactUtility.viewContacts();

//AccountUtility.viewAnnualRevenue();

//PropertyUtility.newListedProperties();

// 1 
// Uso de Variaveis [bind] na consulta de dados
// Aqui desejamos receber o Nome e o Preço de todos os imóveis com valor abaixo dos 200.000
Integer maxHomeValue = 200000;
List<Property__c> property = [SELECT Name, Price__c FROM Property__c WHERE Price__c < :maxHomeValue];
System.debug(property);

