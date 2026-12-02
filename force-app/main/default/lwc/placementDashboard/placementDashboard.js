import { LightningElement, wire } from 'lwc';
import getActiveCompanies from '@salesforce/apex/PlacementTrackerController.getActiveCompanies';

export default class PlacementDashboard extends LightningElement {
    @wire(getActiveCompanies)
    companies;
}
