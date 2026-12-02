public with sharing class PlacementTrackerController {
    @AuraEnabled(cacheable=true)
    public static List<Company__c> getActiveCompanies() {
        return [
            SELECT Id, Name, Job_Role__c, Min_CGPA__c, Package_LPA__c
            FROM Company__c
            ORDER BY CreatedDate DESC
            LIMIT 25
        ];
    }
}
