public class StringListTest {
    public static List<String> generateStringList(Integer n) {
        List<String> tests = new List<String>();
        for (Integer i = 0; i<n; i++) {
            String format = 'Test ' + i;
            tests.add(format);
        }
        System.debug(tests);
        return tests;
    }
}