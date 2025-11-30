namespace samara.db;

using { samara.db.master,samara.db.transaction } from './datamodel';

context CDSViews {
    define view ![PODetails] as
        select from transaction.purchaseorder {
            key PO_ID                             as ![PurchaseOrders],
                PARTNER_GUID.BP_ID                as ![VendorID], // PARTNER_GUID is an association in purchase order table
                PARTNER_GUID.COMPANY_NAME         as ![CompanyName],
                GROSS_AMOUNT                      as ![POGrossAmount],
                CURRENCY_CODE                     as ![POCurrency],
            key Items.PO_ITEM_POS                 as ![ItemPosition], // Items is an association in purchase order table
                Items.PRODUCT_GUID.PRODUCT_ID     as ![ProductID], //From Items assoc navigating to one more level deeper and using PRODUCT_GUID Assoc of poitems table
                Items.PRODUCT_GUID.DESCRIPTION    as ![ProductDesc],
                PARTNER_GUID.ADDRESS_GUID.CITY    as ![City], // Fecthing CITY detail using purchase order table's assoc PARTNER_GUID to businesspartner table's assoc of ADDRESS_GUID.
                PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
                Items.GROSS_AMOUNT                as ![ItemGrossAmount], // this is Item level gross amount above one is Order level Gross amount
                Items.NET_AMOUNT                  as ![ItemNetAmount]

        }


    // Another view

    define view ![ItemView] as
        select from transaction.poitems {
            key PARENT_KEY.PARTNER_GUID.NODE_KEY as ![Vendor],
            PRODUCT_GUID.NODE_KEY            as ![ProductId],
            CURRENCY_CODE                    as ![CurrencyCode],
            NET_AMOUNT                       as ![NetAmount],
            TAX_AMOUNT                       as ![TaxAmount],
            PARENT_KEY.OVERALL_STATUS        as ![POStatus]

        }

    // Using aggregation 

      define view ProductSum as 
        select from master.product as prod {
            key PRODUCT_ID as ![ProductId], 
            texts.DESCRIPTION as ![Description], 
            (select from transaction.poitems as a {
                SUM(a.GROSS_AMOUNT) as SUM 
            }
            where a.PRODUCT_GUID.NODE_KEY = prod.NODE_KEY )as PO_SUM: Decimal(10,2) // If we dont define datatype here it gives a type error
};
}