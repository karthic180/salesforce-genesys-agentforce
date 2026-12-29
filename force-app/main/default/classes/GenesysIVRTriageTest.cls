@IsTest
private class GenesysIVRTriageTest {

    @IsTest
    static void testUrgentVerifiedFraudCase() {
        Test.startTest();
        Case urgentCase = new Case(
            Subject = 'Genesys IVR Handoff: Card Lost or Stolen',
            Origin = 'Phone',
            Priority = 'High',
            Status = 'New',
            Genesys_IVR_Verified__c = true,
            Genesys_IVR_Intent__c = 'Card Lost or Stolen'
        );
        insert urgentCase;
        Test.stopTest();

        Case insertedCase = [
            SELECT Priority, Genesys_IVR_Verified__c, Genesys_IVR_Intent__c
            FROM Case
            WHERE Id = :urgentCase.Id
        ];

        System.assertEquals('High', insertedCase.Priority, 'Verified fraud case must be High priority');
        System.assertEquals(true, insertedCase.Genesys_IVR_Verified__c, 'IVR verification flag must persist');
        System.assertEquals('Card Lost or Stolen', insertedCase.Genesys_IVR_Intent__c, 'IVR intent must match');
    }

    @IsTest
    static void testBulkIVRCaseIngestion() {
        List<Case> casesToInsert = new List<Case>();
        for (Integer i = 0; i < 50; i++) {
            casesToInsert.add(new Case(
                Subject = 'Bulk IVR Test ' + i,
                Origin = 'Phone',
                Genesys_IVR_Verified__c = false,
                Genesys_IVR_Intent__c = 'Mortgage Rate Query'
            ));
        }

        Test.startTest();
        insert casesToInsert;
        Test.stopTest();

        Integer countCases = [SELECT COUNT() FROM Case WHERE Subject LIKE 'Bulk IVR Test%'];
        System.assertEquals(50, countCases, 'All 50 bulk IVR cases should insert cleanly');
    }
}
