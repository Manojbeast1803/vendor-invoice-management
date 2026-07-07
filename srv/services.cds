using { vendor.invoice as db } from '../db/schema';

service AdminService {

    entity Vendors as projection on db.Vendors;

    entity Invoices as projection on db.Invoices actions {

    action submit();

    action approve();

    action reject(
        reason : String
    );

    action markAsPaid();

};

    entity InvoiceItems as projection on db.InvoiceItems;

    entity Attachments as projection on db.Attachments;

    entity ApprovalHistory as projection on db.ApprovalHistory;

    @readonly
    entity Dashboard {
        key ID               : UUID;
        totalInvoices        : Integer;
        draftInvoices        : Integer;
        submittedInvoices    : Integer;
        approvedInvoices     : Integer;
        rejectedInvoices     : Integer;
        paidInvoices         : Integer;
        totalAmount          : Decimal(15,2);
    }

}