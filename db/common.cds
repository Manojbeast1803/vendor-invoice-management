using {
    cuid,
    managed,
    Country,
    Currency
} from '@sap/cds/common';

namespace vendor.invoice.common;

aspect BaseEntity : cuid, managed {
    isActive : Boolean default true;
}

type CountryCode : Country;
type CurrencyCode : Currency;

type VendorStatus : String enum {
    ACTIVE;
    INACTIVE;
    PENDING;
}

type InvoiceStatus : String enum {
    DRAFT;
    SUBMITTED;
    APPROVED;
    REJECTED;
    PAID;
}
