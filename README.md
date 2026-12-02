# Student Placement Tracker (Salesforce CRM)

An end-to-end **Salesforce DX (`sfdx`)** CRM application engineered during my Cloud Computing Internship at **Astrea IT Services Pvt. Ltd.** (Jun 2026 – Jul 2026) to centralize and automate campus placement operations.

---

## Project Overview

Managing student eligibility, recruiting drives, multi-round interviews, and final offers across manual spreadsheets is time-consuming and error-prone. **Student Placement Tracker** consolidates the entire placement lifecycle into a relational Salesforce data model backed by automated validation rules, Apex triggers, and a Lightning Web Component dashboard.

---

## Five-Object Data Model & Relationships

| Custom Object | Purpose | Key Relationships |
| :--- | :--- | :--- |
| **`Student__c`** | Stores student academic profile, `CGPA__c`, `Branch__c`, and `Placement_Status__c` (`Unplaced`, `In Process`, `Placed`). | Parent to `Application__c` and `Placement__c` |
| **`Company__c`** | Tracks recruiting organizations, `Job_Role__c`, `Min_CGPA__c` eligibility cutoffs, and `Package_LPA__c`. | Parent to `Application__c` and `Placement__c` |
| **`Application__c`** | Junction object tracking student applications (`Applied`, `Shortlisted`, `Interviewing`, `Selected`, `Rejected`). | Master-Detail to `Student__c` and `Company__c`; Parent to `Interview__c` |
| **`Interview__c`** | Records scheduled interview rounds (`Aptitude Assessment`, `Technical Round`, `HR Round`) and `Outcome__c`. | Master-Detail to `Application__c` |
| **`Placement__c`** | Captures final placement offers and `Offer_Status__c` (`Offered`, `Accepted`, `Declined`). | Lookup to `Student__c` and `Company__c` |

---

## Architecture & Repository Structure

* **`force-app/main/default/objects/`** — Custom object metadata, fields, Master-Detail/Lookup relationships, and the `Check_CGPA_Eligibility` validation rule (`Student__r.CGPA__c < Company__r.Min_CGPA__c`).
* **`force-app/main/default/triggers/ApplicationTrigger.trigger`** — Fires after insert and update on `Application__c` to delegate lifecycle state transitions.
* **`force-app/main/default/classes/ApplicationTriggerHandler.cls`** — Automatically updates `Student__c.Placement_Status__c` to `In Process` upon application submission, and creates a `Placement__c` record while marking the student `Placed` when an application transitions to `Selected`.
* **`force-app/main/default/classes/ApplicationTriggerTest.cls`** — Apex unit test suite verifying end-to-end application insertion, selection state transition, and automated `Placement__c` record generation.
* **`force-app/main/default/classes/PlacementTrackerController.cls`** — Cacheable `@AuraEnabled` Apex controller querying active company drives for Lightning components.
* **`force-app/main/default/lwc/placementDashboard/`** — Lightning Web Component (`placementDashboard`) displaying active recruiter drives, roles, minimum CGPA requirements, and CTC packages in Lightning Experience.

---

## Tech Stack

* **Platform:** Salesforce Lightning Platform (`sfdx` source format
