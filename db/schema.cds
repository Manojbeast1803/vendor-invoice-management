using vendor.invoice.common as common from './common';

namespace vendor.invoice;

entity Vendors : common.BaseEntity {

    vendorCode          : String(20);
    vendorName          : String(100);
    email               : String(100);
    phone               : String(20);
    address             : String(255);
    city                : String(60); 
    state               : String(60);
    country             : common.CountryCode;
    postalCode          : String(15);
    taxId               : String(30);
    currency : common.CurrencyCode;
    status              : common.VendorStatus default 'PENDING';
    assignedManager     : String(100);
    externalId          : String(50);
    paymentTerms        : String(50);
    bankName            : String(100);
    bankAccount         : String(30);
    ifscCode            : String(20);
    contactPerson       : String(100);
    contactDesignation  : String(60);
    contactMobile       : String(20);
    website             : String(100);
    remarks             : String(500);

    invoices : Composition of many Invoices
        on invoices.vendor = $self;
}

entity Invoices : common.BaseEntity {

    invoiceNumber       : String(30);
    vendor              : Association to Vendors;

    invoiceDate         : Date;
    dueDate             : Date;

    amount              : Decimal(15,2);
    taxAmount           : Decimal(15,2);
    discount            : Decimal(15,2);
    netAmount           : Decimal(15,2);

    currency : common.CurrencyCode;
    status              : common.InvoiceStatus default 'DRAFT';

    description         : String(255);

    paymentReference    : String(100);
    paymentDate         : Date;

    submittedBy         : String(100);
    submittedAt         : Timestamp;

    approvedBy          : String(100);
    approvedAt          : Timestamp;

    rejectedBy          : String(100);
    rejectedAt          : Timestamp;

    rejectionReason     : String(500);
    approvalComments    : String(500);

    items : Composition of many InvoiceItems
        on items.invoice = $self;

    attachments : Composition of many Attachments
        on attachments.invoice = $self;

    history : Composition of many ApprovalHistory
        on history.invoice = $self;
}

entity InvoiceItems : common.BaseEntity {

    invoice         : Association to Invoices;

    lineNumber      : Integer;
    materialCode    : String(40);
    description     : String(255);

    quantity        : Decimal(13,2);
    unitOfMeasure   : String(20);
    unitPrice       : Decimal(15,2);

    taxPercentage   : Decimal(5,2);
    taxAmount       : Decimal(15,2);
    totalAmount     : Decimal(15,2);
}

entity Attachments : common.BaseEntity {

    key ID : UUID;

    invoice : Association to Invoices;

    fileName : String(255);

    fileType : String(50);

    mimeType : String(100);

    fileSize : Integer;

    documentType : String(100);

    uploadedBy : String;

    uploadedAt : Timestamp;

    content : LargeBinary @Core.MediaType : mimeType;

    isActive : Boolean;

}

entity ApprovalHistory : common.BaseEntity {

    invoice         : Association to Invoices;

    action          : String(30);
    actor           : String(100);
    actorRole       : String(40);

    actionDate      : Timestamp;
    comments        : String(500);
}
