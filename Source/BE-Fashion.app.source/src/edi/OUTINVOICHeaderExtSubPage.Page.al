/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407789 "OUT INVOIC Header Ext SubPage"
{
    // BEDAV BL 23.05.2016 : erstellt

    Caption = 'OUT INVOIC Header Extension';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "OUT INVOIC Header Extension";

    layout
    {
        area(content)
        {
            field("Record Key"; "Record Key")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Record Key.';
            }
            field("Invoicing Party Name 1"; "Invoicing Party Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 1.';
            }
            field("Invoicing Party Name 2"; "Invoicing Party Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 2.';
            }
            field("Invoicing Party Name 3"; "Invoicing Party Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 3.';
            }
            field("Invoicing Party Address"; "Invoicing Party Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Address.';
            }
            field("Invoicing Party Post Code"; "Invoicing Party Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Post Code.';
            }
            field("Invoicing Party City"; "Invoicing Party City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party City.';
            }
            field("Invoicing Party Country Code"; "Invoicing Party Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Country Code.';
            }
            field("Invoice Recipient Name 1"; "Invoice Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 1.';
            }
            field("Invoice Recipient Name 2"; "Invoice Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 2.';
            }
            field("Invoice Recipient Name 3"; "Invoice Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 3.';
            }
            field("Invoice Recipient Address"; "Invoice Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Address.';
            }
            field("Invoice Recipient Post Code"; "Invoice Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Post Code.';
            }
            field("Invoice Recipient City"; "Invoice Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient City.';
            }
            field("Invoice Recipient Country Code"; "Invoice Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Country Code.';
            }
            field("Accounting Period"; "Accounting Period")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Accounting Period.';
            }
            field("Regulation Method"; "Regulation Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Regulation Method.';
            }
            field("Performing Party Code"; "Performing Party Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Performing Party Code.';
            }
            field("Charge Reduction Code"; "Charge Reduction Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Charge Reduction Code.';
            }
            field("Charge Reduction Free Text"; "Charge Reduction Free Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Charge Reduction Free Text.';
            }
            field("Sign Intra-Community Shipment"; "Sign Intra-Community Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sign Intra-Community Shipment.';
            }
            field("Sign Inventory Correction"; "Sign Inventory Correction")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sign Inventory Correction.';
            }
            field("Delivery Receipt Date"; "Delivery Receipt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Receipt Date.';
            }
            field("Delivery Report No."; "Delivery Report No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Report No.';
            }
            field("Delivery Report Date"; "Delivery Report Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Report Date.';
            }
            field("Invoice List No."; "Invoice List No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice List No.';
            }
            field("Invoice List Date"; "Invoice List Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice List Date.';
            }
            field("Contract No."; "Contract No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Contract No.';
            }
            field("Contract Date"; "Contract Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Contract Date.';
            }
            field("Credit Memo Date"; "Credit Memo Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Credit Memo Date.';
            }
            field("Return Order No."; "Return Order No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Order Number.';
            }
            field("Return Order Date"; "Return Order Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Order Date.';
            }
            field("Referring Document No."; "Referring Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Referring Document No.';
            }
            field("Referring Document Date"; "Referring Document Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Referring Document Date.';
            }
            field("Return Shipment No."; "Return Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Shipment No.';
            }
            field("Return Shipment Date"; "Return Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Shipment Date.';
            }
            field("Vendor Customer No."; "Vendor Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Customer No.';
            }
            field("Internal Customer No."; "Internal Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Internal Customer No.';
            }
            field("Vendor Invoice Recipient No."; "Vendor Invoice Recipient No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice Recipient No.';
            }
            field("Internal Invoice Recipient No."; "Internal Invoice Recipient No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Internal Invoice Recipient No.';
            }
            field("Consignee Name 1"; "Consignee Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 1.';
            }
            field("Consignee Name 2"; "Consignee Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 2.';
            }
            field("Consignee Name 3"; "Consignee Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 3.';
            }
            field("Consignee Address"; "Consignee Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Address.';
            }
            field("Consignee Post Code"; "Consignee Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Post Code.';
            }
            field("Consignee City"; "Consignee City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee City.';
            }
            field("Consignee Country Code"; "Consignee Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Country Code.';
            }
            field("Ship-to Aux. ID"; "Ship-to Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Aux. ID.';
            }
            field("Vendor System Customer No."; "Vendor System Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer No. in the system of the vendor.';
            }
            field("Purchase Department"; "Purchase Department")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Purchase Department.';
            }
            field("Ship-to Contact"; "Ship-to Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
            }
            field("GLN End Recipient"; "GLN End Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN End Recipient.';
            }
            field("End Recipient Name 1"; "End Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 1.';
            }
            field("End Recipient Name 2"; "End Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 2.';
            }
            field("End Recipient Name 3"; "End Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 3.';
            }
            field("End Recipient Address"; "End Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Address.';
            }
            field("End Recipient Post Code"; "End Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Post Code.';
            }
            field("End Recipient City"; "End Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient City.';
            }
            field("End Recipient Country Code"; "End Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Country Code.';
            }
            field("End Recipient Aux. ID"; "End Recipient Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Aux. ID.';
            }
            field("Business Letter Details"; "Business Letter Details")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Business Letter Details.';
            }
            field("Customer Vendor No."; "Customer Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Vendor No.';
            }
            field("GLN Payment Recipient"; "GLN Payment Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN Payment Recipient.';
            }
            field("Payment Recipient Name 1"; "Payment Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 1.';
            }
            field("Payment Recipient Name 2"; "Payment Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 2.';
            }
            field("Payment Recipient Name 3"; "Payment Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 3.';
            }
            field("Payment Recipient Address"; "Payment Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Address.';
            }
            field("Payment Recipient Post Code"; "Payment Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Post Code.';
            }
            field("Payment Recipient City"; "Payment Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient City.';
            }
            field("Payment Recipient Country Code"; "Payment Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Country Code.';
            }
            field("Payment Recipient Aux. ID"; "Payment Recipient Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Aux. ID.';
            }
            field("VAT ID Payment Recipient"; "VAT ID Payment Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT ID Payment Recipient.';
            }
            field("GLN Shipment Point"; "GLN Shipment Point")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN Shipment Point.';
            }
            field("Base Amount Document Cond. 1"; "Base Amount Document Cond. 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 1.';
            }
            field("Base Amount Document Cond. 2"; "Base Amount Document Cond. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 2.';
            }
            field("Base Amount Document Cond. 3"; "Base Amount Document Cond. 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 3.';
            }
            field("Free Text"; "Free Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Free Text.';
            }
        }
    }

    actions
    {
    }
}

