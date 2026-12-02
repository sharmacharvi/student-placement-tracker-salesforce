public with sharing class ApplicationTriggerHandler {
    public static void handleAfterInsert(List<Application__c> newApps) {
        Set<Id> studentIds = new Set<Id>();
        for (Application__c app : newApps) {
            if (app.Student__c != null) {
                studentIds.add(app.Student__c);
            }
        }
        if (!studentIds.isEmpty()) {
            markStudentsInProcess(studentIds);
        }
    }

    public static void handleAfterUpdate(List<Application__c> newApps, Map<Id, Application__c> oldMap) {
        Set<Id> selectedStudentIds = new Set<Id>();
        List<Placement__c> placementsToInsert = new List<Placement__c>();

        for (Application__c app : newApps) {
            Application__c oldApp = oldMap.get(app.Id);
            if (app.Status__c == 'Selected' && (oldApp == null || oldApp.Status__c != 'Selected')) {
                selectedStudentIds.add(app.Student__c);
                placementsToInsert.add(new Placement__c(
                    Student__c = app.Student__c,
                    Company__c = app.Company__c,
                    Offer_Status__c = 'Offered'
                ));
            }
        }

        if (!placementsToInsert.isEmpty()) {
            insert placementsToInsert;
        }
        if (!selectedStudentIds.isEmpty()) {
            List<Student__c> studentsToUpdate = [
                SELECT Id, Placement_Status__c
                FROM Student__c
                WHERE Id IN :selectedStudentIds
            ];
            for (Student__c st : studentsToUpdate) {
                st.Placement_Status__c = 'Placed';
            }
            if (!studentsToUpdate.isEmpty()) {
                update studentsToUpdate;
            }
        }
    }

    private static void markStudentsInProcess(Set<Id> studentIds) {
        List<Student__c> studentsToUpdate = [
            SELECT Id, Placement_Status__c
            FROM Student__c
            WHERE Id IN :studentIds AND Placement_Status__c = 'Unplaced'
        ];
        for (Student__c st : studentsToUpdate) {
            st.Placement_Status__c = 'In Process';
        }
        if (!studentsToUpdate.isEmpty()) {
            update studentsToUpdate;
        }
    }
}
