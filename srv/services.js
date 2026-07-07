const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const { Invoices, ApprovalHistory } = this.entities;

    this.on('submit', async req => {

        const ID = req.params[0].ID;

        await UPDATE(Invoices)
            .set({
                status: 'SUBMITTED',
                submittedBy: req.user.id,
                submittedAt: new Date()
            })
            .where({ ID });

        await INSERT.into(ApprovalHistory).entries({
            invoice_ID: ID,
            action: 'SUBMITTED',
            actor: req.user.id,
            actorRole: 'REQUESTOR',
            actionDate: new Date(),
            comments: 'Invoice Submitted'
        });

    });

    this.on('approve', async req => {

        const ID = req.params[0].ID;

        await UPDATE(Invoices)
            .set({
                status: 'APPROVED',
                approvedBy: req.user.id,
                approvedAt: new Date()
            })
            .where({ ID });

        await INSERT.into(ApprovalHistory).entries({
            invoice_ID: ID,
            action: 'APPROVED',
            actor: req.user.id,
            actorRole: 'MANAGER',
            actionDate: new Date(),
            comments: 'Invoice Approved'
        });

    });

    this.on('reject', async req => {

        const ID = req.params[0].ID;

        await UPDATE(Invoices)
            .set({
                status: 'REJECTED',
                rejectedBy: req.user.id,
                rejectedAt: new Date(),
                rejectionReason: req.data.reason
            })
            .where({ ID });

        await INSERT.into(ApprovalHistory).entries({
            invoice_ID: ID,
            action: 'REJECTED',
            actor: req.user.id,
            actorRole: 'MANAGER',
            actionDate: new Date(),
            comments: req.data.reason
        });

    });

    this.on('markAsPaid', async req => {

        const ID = req.params[0].ID;

        await UPDATE(Invoices)
            .set({
                status: 'PAID',
                paymentDate: new Date()
            })
            .where({ ID });

        await INSERT.into(ApprovalHistory).entries({
            invoice_ID: ID,
            action: 'PAID',
            actor: req.user.id,
            actorRole: 'FINANCE',
            actionDate: new Date(),
            comments: 'Payment Completed'
        });

    });

    this.on("READ", "Dashboard", async (req) => {

    const db = await cds.connect.to("db");

    const invoices = await db.run(
        SELECT.from("vendor.invoice.Invoices")
    );

    return [{
        totalInvoices: invoices.length,
        draftInvoices: invoices.filter(i => i.status === "DRAFT").length,
        submittedInvoices: invoices.filter(i => i.status === "SUBMITTED").length,
        approvedInvoices: invoices.filter(i => i.status === "APPROVED").length,
        rejectedInvoices: invoices.filter(i => i.status === "REJECTED").length,
        paidInvoices: invoices.filter(i => i.status === "PAID").length,
        totalAmount: invoices.reduce((sum, i) => sum + Number(i.netAmount || 0), 0)
    }];
});

});

