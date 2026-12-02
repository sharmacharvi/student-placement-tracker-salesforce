@IsTest
private class ApplicationTriggerTest {
    @IsTest
    static void testApplicationSelectionCreatesPlacement() {
        Student__c student = new Student__c(
            Name = 'Test Student',
            CGPA__c = 8.80,
            Branch__c = 'CSE',
            Placement_Status__c = 'Unplaced'
        );
        insert student;

        Company__c company = new Company__c(
            Name = 'Test LegalTech Co',
            Job_Role__c = 'Backend Engineer Intern',
            Min_CGPA__c = 7.50,
            Package_LPA__c = 10.00
        );
        insert company;

        Application__c app = new Application__c(
            Student__c = student.Id,
            Company__c = company.Id,
            Status__c = 'Applied'
        );
        insert app;

        Student__c afterInsertStudent = [SELECT Placement_Status__c FROM Student__c WHERE Id = :student.Id];
        System.assertEquals('In Process', afterInsertStudent.Placement_Status__c, 'Student should move to In Process');

        app.Status__c = 'Selected';
        Test.startTest();
        update app;
        Test.stopTest();

        Student__c afterSelectStudent = [SELECT Placement_Status__c FROM Student__c WHERE Id = :student.Id];
        System.assertEquals('Placed', afterSelectStudent.Placement_Status__c, 'Student should be marked Placed');

        List<Placement__c> placements = [SELECT Id, Offer_Status__c FROM Placement__c WHERE Student__c = :student.Id];
        System.assertEquals(1, placements.size(), 'One Placement record should be created');
        System.assertEquals('Offered', placements[0].Offer_Status__c, 'Offer status should default to Offered');
    }
}
