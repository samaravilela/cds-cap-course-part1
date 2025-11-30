using { samara.db.master, samara.db.transaction } from '../db/datamodel';
// using { Decimal } from '@sap/cds/common';

service CatalogService @(path: 'CatalogServiceSamara') {

    entity businesspartner as projection on master.businesspartner
    annotate CatalogService.businesspartner with @(
        Capabilities: { 
            InsertRestrictions: { Insertable: false },
            UpdateRestrictions: { Updatable: false },
            DeleteRestrictions: { Deletable: false }
        }
    );

    entity address as projection on master.address
    annotate CatalogService.address with @(
        Capabilities: { 
            InsertRestrictions: { Insertable: false },
            UpdateRestrictions: { Updatable: false },
            DeleteRestrictions: { Deletable: false }
        }
    );

    entity purchaseorder as projection on transaction.purchaseorder
    annotate CatalogService.purchaseorder with @(
        Capabilities: { 
            InsertRestrictions: { Insertable: false },
            UpdateRestrictions: { Updatable: false },
            DeleteRestrictions: { Deletable: false }
        }
    );

    entity poitems as projection on transaction.poitems
    annotate CatalogService.poitems with @(
        Capabilities: { 
            InsertRestrictions: { Insertable: false },
            UpdateRestrictions: { Updatable: false },
            DeleteRestrictions: { Deletable: false }
        }
    );

    entity product as projection on master.product
    annotate CatalogService.product with @(
        Capabilities: { 
            InsertRestrictions: { Insertable: false },
            UpdateRestrictions: { Updatable: false },
            DeleteRestrictions: { Deletable: false }
        }
    );

    @readonly
    entity worker as projection on master.worker
}

// Action implementation
@impl: './incrementLogic.js'
service increment {
    entity Worker as projection on master.worker;
    action hike(ID:UUID)

}

//Function implementation
@impl: './highSal.js'
service highsal {
    entity Workers as projection on master.worker;
    function getHighestSalary() returns Decimal(15,2)
}