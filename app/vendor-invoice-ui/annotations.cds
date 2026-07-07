using AdminService as service from '../../srv/services';

annotate service.Invoices with @(

    UI.HeaderInfo : {
        TypeName : 'Invoice',
        TypeNamePlural : 'Invoices',
        Title : {
            $Type : 'UI.DataField',
            Value : invoiceNumber
        },
        Description : {
            $Type : 'UI.DataField',
            Value : description
        }
    },

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Invoice No',
            Value : invoiceNumber
        },

        {
            $Type : 'UI.DataField',
            Label : 'Vendor',
            Value : vendor.vendorName
        },

        {
            $Type : 'UI.DataField',
            Label : 'Invoice Date',
            Value : invoiceDate
        },

        {
            $Type : 'UI.DataField',
            Label : 'Due Date',
            Value : dueDate
        },

        {
            $Type : 'UI.DataField',
            Label : 'Amount',
            Value : amount
        },

        {
            $Type : 'UI.DataField',
            Label : 'Net Amount',
            Value : netAmount
        },

        {
            $Type : 'UI.DataField',
            Label : 'Currency',
            Value : currency
        },

        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : status
        }

    ],

    UI.SelectionFields : [

        invoiceNumber,
        vendor,
        status,
        invoiceDate

    ],

    UI.Identification : [

    {
        $Type : 'UI.DataField',
        Value : invoiceNumber
    },

    {
        $Type : 'UI.DataFieldForAction',
        Action : 'AdminService.submit',
        Label : 'Submit'
    },

    {
        $Type : 'UI.DataFieldForAction',
        Action : 'AdminService.approve',
        Label : 'Approve'
    },

    {
        $Type : 'UI.DataFieldForAction',
        Action : 'AdminService.reject',
        Label : 'Reject'
    },

    {
        $Type : 'UI.DataFieldForAction',
        Action : 'AdminService.markAsPaid',
        Label : 'Mark as Paid'
    }

],

    UI.FieldGroup #General : {

        Data : [

            {
                $Type : 'UI.DataField',
                Label : 'Invoice Number',
                Value : invoiceNumber
            },

            {
                $Type : 'UI.DataField',
                Label : 'Vendor',
                Value : vendor.vendorName
            },

            {
                $Type : 'UI.DataField',
                Label : 'Invoice Date',
                Value : invoiceDate
            },

            {
                $Type : 'UI.DataField',
                Label : 'Due Date',
                Value : dueDate
            },

            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : description
            }

        ]
    },

        UI.FieldGroup #Financial : {

        Data : [

            {
                $Type : 'UI.DataField',
                Label : 'Amount',
                Value : amount
            },

            {
                $Type : 'UI.DataField',
                Label : 'Tax Amount',
                Value : taxAmount
            },

            {
                $Type : 'UI.DataField',
                Label : 'Discount',
                Value : discount
            },

            {
                $Type : 'UI.DataField',
                Label : 'Net Amount',
                Value : netAmount
            },

            {
                $Type : 'UI.DataField',
                Label : 'Currency',
                Value : currency
            },

            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : status
            }

        ]
    },

    UI.FieldGroup #Approval : {

        Data : [

            {
                $Type : 'UI.DataField',
                Label : 'Submitted By',
                Value : submittedBy
            },

            {
                $Type : 'UI.DataField',
                Label : 'Submitted At',
                Value : submittedAt
            },

            {
                $Type : 'UI.DataField',
                Label : 'Approved By',
                Value : approvedBy
            },

            {
                $Type : 'UI.DataField',
                Label : 'Approved At',
                Value : approvedAt
            },

            {
                $Type : 'UI.DataField',
                Label : 'Rejected By',
                Value : rejectedBy
            },

            {
                $Type : 'UI.DataField',
                Label : 'Rejected At',
                Value : rejectedAt
            },

            {
                $Type : 'UI.DataField',
                Label : 'Rejection Reason',
                Value : rejectionReason
            },

            {
                $Type : 'UI.DataField',
                Label : 'Approval Comments',
                Value : approvalComments
            }

        ]
    },

    UI.Facets : [

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'General',
            Label : 'General Information',
            Target : '@UI.FieldGroup#General'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'Financial',
            Label : 'Financial Information',
            Target : '@UI.FieldGroup#Financial'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'Approval',
            Label : 'Approval Information',
            Target : '@UI.FieldGroup#Approval'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'Items',
            Label : 'Invoice Items',
            Target : 'items/@UI.LineItem'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'Attachments',
            Label : 'Attachments',
            Target : 'attachments/@UI.LineItem'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID : 'History',
            Label : 'Approval History',
            Target : 'history/@UI.LineItem'
        }

    ]

);

annotate service.InvoiceItems with @( UI.LineItem : [
    
        {
            $Type : 'UI.DataField',
            Label : 'Line Number',
            Value : lineNumber
        },

        {
            $Type : 'UI.DataField',
            Label : 'Material Code',
            Value : materialCode
        },

        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : description
        },

        {
            $Type : 'UI.DataField',
            Label : 'Quantity',
            Value : quantity
        },

        {
            $Type : 'UI.DataField',
            Label : 'Unit Of Measure',
            Value : unitOfMeasure
        },

        {
            $Type : 'UI.DataField',
            Label : 'Unit Price',
            Value : unitPrice
        },

        {
            $Type : 'UI.DataField',
            Label : 'Tax %',
            Value : taxPercentage
        },

        {
            $Type : 'UI.DataField',
            Label : 'Tax Amount',
            Value : taxAmount
        },

        {
            $Type : 'UI.DataField',
            Label : 'Total Amount',
            Value : totalAmount
        }

    ]

);

annotate service.Attachments with @(

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'File Name',
            Value : fileName
        },

        {
            $Type : 'UI.DataField',
            Label : 'File Type',
            Value : fileType
        },

        {
            $Type : 'UI.DataField',
            Label : 'MIME Type',
            Value : mimeType
        },

        {
            $Type : 'UI.DataField',
            Label : 'File Size',
            Value : fileSize
        },

        {
            $Type : 'UI.DataField',
            Label : 'Document Type',
            Value : documentType
        },

        {
            $Type : 'UI.DataField',
            Label : 'Uploaded By',
            Value : uploadedBy
        },

        {
            $Type : 'UI.DataField',
            Label : 'Uploaded At',
            Value : uploadedAt
        }

    ]

);

annotate service.ApprovalHistory with @(

    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Label : 'Action',
            Value : action
        },

        {
            $Type : 'UI.DataField',
            Label : 'Actor',
            Value : actor
        },

        {
            $Type : 'UI.DataField',
            Label : 'Role',
            Value : actorRole
        },

        {
            $Type : 'UI.DataField',
            Label : 'Action Date',
            Value : actionDate
        },

        {
            $Type : 'UI.DataField',
            Label : 'Comments',
            Value : comments
        }

    ]

);
