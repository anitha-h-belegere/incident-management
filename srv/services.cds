using { sap.capire.incidents as my } from '../db/schema';

/**
 * Service used by support personall, i.e., the Incidents 'processors'.
 */
 service ProcessorService {
    entity Incidents as projection on my.Incidents;

    @readOnly
    entity Customers as projection on my.Customers;
 }

 annotate ProcessorService.Incidents with @odata.draft.enabled;
 annotate ProcessorService with @(requires: 'support') ;
 
 /**
  * Service used by adminisitrators to manage customers and incidents.
  */
  service AdminService {
    entity Incidents as projection on my.Incidents;
    entity Customers as projection on my.Customers;
  }

  annotate AdminService with @(requires: 'admin') ;
  