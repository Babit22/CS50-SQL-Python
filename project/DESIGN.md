# Design Document
Free services validation in Automobile sector

Video overview: https://youtu.be/B0VHW_Z2hcM 

## Scope

In this section you should answer the following questions:

In our database, we have created 3 tables. In table 1 (FSC) we have created a database of a set of free services claims raised by the organisations over the Original equipment manufacturer (OEM) such as a Bajaj, TVS or Hero motocorp. This contains the necessary vehicle information for the claims.
In table 2(FSC_category), we have added a different kinds of FSC schemes available. We have added the old, new, highcc as the birfurcations as of now, considering these are the three kinds of schemes the OEM runs. Now there can be a scenario in which a certain scheme was applicable after a certain date. For this purpose, a cut off date has been added. This has been compared to VIN sale date to identify which (old or new) scheme is applicable to a particular VIN
In table 3 (FSC_scheme), we have the details of the maximum kilometeres and maximum days from Sal date till which the respective free service is allowed from the VIN sale date.



* What is the purpose of your database?
* Which people, places, things, etc. are you including in the scope of your database?
* Which people, places, things, etc. are *outside* the scope of your database?

## Functional Requirements

In this section you should answer the following questions:

A user, when enters the necessary applicable rules (FSC_ category and FSC_scheme) along with te details of FSC claims (FSC table) raised on the company, should be able to identify which claim is not allowed as per the applicable rules.

In case user does not have the mentioned rules, or relevant details for the claims raised. Checking accuracy will be beyond the scope of this document.
* What should a user be able to do with your database?
* What's beyond the scope of what a user should be able to do with your database?

## Representation

FSC represents individual free service claim records, storing detailed info about each service job (job card, model, VIN, dates, odometer reading, amount, etc.)
FSC_category represents the categorization of models into 'Old', 'New', or 'HighCC' based on cutoff dates.
FSC_scheme represents service schemes applicable by category and service type, including limits on kilometers and days.

### Entities

FSC (Free Service Claim): A row represents a service claim made by a dealer, uniquely identified by Job_card, and tied to a vehicle (via VIN and Model), along with service details.
FSC_category: Represents the classification of vehicle models into service eligibility categories, tied to cutoff dates that define when a scheme applies.
FSC_scheme: Represents the specific service schemes with constraints (day and kilometer limits) that determine eligibility for claims.

Constraints specifically Not null have been applied througout the code for the items without which the mentioned calculation would not be possible


* Which entities will you choose to represent in your database?
* What attributes will those entities have?
* Why did you choose the types you did?
* Why did you choose the constraints you did?


### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

![FSC_ERdiagram](https://www.mermaidchart.com/app/projects/baed0406-6b41-4501-b959-096f0b588e45/diagrams/02035569-ca74-4b1f-9e7a-75e189e887e5/share/invite/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJkb2N1bWVudElEIjoiMDIwMzU1NjktY2E3NC00YjFmLTllN2EtNzVlMTg5ZTg4N2U1IiwiYWNjZXNzIjoiRWRpdCIsImlhdCI6MTc1NDgwMDA4M30.8mPfag8nurcQIxcPqCeomqkpk3eid7a1Pb4CIaamr_c)

![ER diagram](image.png)


![ERD](image-1.png)


## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?
Currently, one index is created in the database idx_fsc_jc_open which has been created on Job card open date so that easy filters can be applied on the period for which claims need to be studied.

## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
* What might your database not be able to represent very well?

Multiple changes in FSC scheme: Current table is not created to cater multiple changes in the free service schemes. It can handle only one type of change on the models
Relationships of zones and dealers not created: Currently a zone wise table for dealers is not present in the data
Service types: These are limited to fixed values upto 5
Customer details not created: Customer specific details are not captured in the data as of now.
