try {
    // This causes an exception because
    //   the required Name field is not provided.
    Account acct = new Account();
    // Insert the account
    insert acct;
} catch (DmlException e) {
    System.debug('A DML exception has occurred: ' +
                e.getMessage());
}

// Neste exemplo foi feito uma tentativa de criar um conta sem nome (único campo obrigatório), e como retornou
// erro, o catch recuperou este Exception informado pelo DML, e aprensentou a mensagem de erro para o sistema.
// Por isso é interessante fazer DML e usar try/catch, como ele você não deixa travar o sistema quando acontece
// o erro, você recebe o erro e decide o que fazer com ele.