#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407789 "BET FN OUT INVOIC Hdr Ext Subp"
{
    // BEDAV BL 23.05.2016 : erstellt

    Caption = 'OUT INVOIC Header Extension';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN OUT INVOIC Hdr Ext";

    layout
    {
        area(content)
        {
            field("Record Key"; Rec."Record Key")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Record Key.';
            }
            field("Invoicing Party Name 1"; Rec."Invoicing Party Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 1.';
            }
            field("Invoicing Party Name 2"; Rec."Invoicing Party Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 2.';
            }
            field("Invoicing Party Name 3"; Rec."Invoicing Party Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Name 3.';
            }
            field("Invoicing Party Address"; Rec."Invoicing Party Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Address.';
            }
            field("Invoicing Party Post Code"; Rec."Invoicing Party Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Post Code.';
            }
            field("Invoicing Party City"; Rec."Invoicing Party City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party City.';
            }
            field("Invoicing Party Country Code"; Rec."Invoicing Party Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoicing Party Country Code.';
            }
            field("Invoice Recipient Name 1"; Rec."Invoice Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 1.';
            }
            field("Invoice Recipient Name 2"; Rec."Invoice Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 2.';
            }
            field("Invoice Recipient Name 3"; Rec."Invoice Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Name 3.';
            }
            field("Invoice Recipient Address"; Rec."Invoice Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Address.';
            }
            field("Invoice Recipient Post Code"; Rec."Invoice Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Post Code.';
            }
            field("Invoice Recipient City"; Rec."Invoice Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient City.';
            }
            field("Invoice Recipient Country Code"; Rec."Invoice Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice Recipient Country Code.';
            }
            field("Accounting Period"; Rec."Accounting Period")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Accounting Period.';
            }
            field("Regulation Method"; Rec."Regulation Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Regulation Method.';
            }
            field("Performing Party Code"; Rec."Performing Party Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Performing Party Code.';
            }
            field("Charge Reduction Code"; Rec."Charge Reduction Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Charge Reduction Code.';
            }
            field("Charge Reduction Free Text"; Rec."Charge Reduction Free Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Charge Reduction Free Text.';
            }
            field("Sign Intra-Community Shipment"; Rec."Sign Intra-Community Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sign Intra-Community Shipment.';
            }
            field("Sign Inventory Correction"; Rec."Sign Inventory Correction")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sign Inventory Correction.';
            }
            field("Delivery Receipt Date"; Rec."Delivery Receipt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Receipt Date.';
            }
            field("Delivery Report No."; Rec."Delivery Report No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Report No.';
            }
            field("Delivery Report Date"; Rec."Delivery Report Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Delivery Report Date.';
            }
            field("Invoice List No."; Rec."Invoice List No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice List No.';
            }
            field("Invoice List Date"; Rec."Invoice List Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Invoice List Date.';
            }
            field("Contract No."; Rec."Contract No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Contract No.';
            }
            field("Contract Date"; Rec."Contract Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Contract Date.';
            }
            field("Credit Memo Date"; Rec."Credit Memo Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Credit Memo Date.';
            }
            field("Return Order No."; Rec."Return Order No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Order Number.';
            }
            field("Return Order Date"; Rec."Return Order Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Order Date.';
            }
            field("Referring Document No."; Rec."Referring Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Referring Document No.';
            }
            field("Referring Document Date"; Rec."Referring Document Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Referring Document Date.';
            }
            field("Return Shipment No."; Rec."Return Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Shipment No.';
            }
            field("Return Shipment Date"; Rec."Return Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Shipment Date.';
            }
            field("Vendor Customer No."; Rec."Vendor Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Customer No.';
            }
            field("Internal Customer No."; Rec."Internal Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Internal Customer No.';
            }
            field("Vendor Invoice Recipient No."; Rec."Vendor Invoice Recipient No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice Recipient No.';
            }
            field("Internal Invoice Recipient No."; Rec."Internal Invoice Recipient No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Internal Invoice Recipient No.';
            }
            field("Consignee Name 1"; Rec."Consignee Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 1.';
            }
            field("Consignee Name 2"; Rec."Consignee Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 2.';
            }
            field("Consignee Name 3"; Rec."Consignee Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Name 3.';
            }
            field("Consignee Address"; Rec."Consignee Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Address.';
            }
            field("Consignee Post Code"; Rec."Consignee Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Post Code.';
            }
            field("Consignee City"; Rec."Consignee City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee City.';
            }
            field("Consignee Country Code"; Rec."Consignee Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Consignee Country Code.';
            }
            field("Ship-to Aux. ID"; Rec."Ship-to Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Aux. ID.';
            }
            field("Vendor System Customer No."; Rec."Vendor System Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer No. in the system of the vendor.';
            }
            field("Purchase Department"; Rec."Purchase Department")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Purchase Department.';
            }
            field("Ship-to Contact"; Rec."Ship-to Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
            }
            field("GLN End Recipient"; Rec."GLN End Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN End Recipient.';
            }
            field("End Recipient Name 1"; Rec."End Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 1.';
            }
            field("End Recipient Name 2"; Rec."End Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 2.';
            }
            field("End Recipient Name 3"; Rec."End Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Name 3.';
            }
            field("End Recipient Address"; Rec."End Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Address.';
            }
            field("End Recipient Post Code"; Rec."End Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Post Code.';
            }
            field("End Recipient City"; Rec."End Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient City.';
            }
            field("End Recipient Country Code"; Rec."End Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Country Code.';
            }
            field("End Recipient Aux. ID"; Rec."End Recipient Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the End Recipient Aux. ID.';
            }
            field("Business Letter Details"; Rec."Business Letter Details")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Business Letter Details.';
            }
            field("Customer Vendor No."; Rec."Customer Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Vendor No.';
            }
            field("GLN Payment Recipient"; Rec."GLN Payment Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN Payment Recipient.';
            }
            field("Payment Recipient Name 1"; Rec."Payment Recipient Name 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 1.';
            }
            field("Payment Recipient Name 2"; Rec."Payment Recipient Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 2.';
            }
            field("Payment Recipient Name 3"; Rec."Payment Recipient Name 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Name 3.';
            }
            field("Payment Recipient Address"; Rec."Payment Recipient Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Address.';
            }
            field("Payment Recipient Post Code"; Rec."Payment Recipient Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Post Code.';
            }
            field("Payment Recipient City"; Rec."Payment Recipient City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient City.';
            }
            field("Payment Recipient Country Code"; Rec."Payment Recipient Country Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Country Code.';
            }
            field("Payment Recipient Aux. ID"; Rec."Payment Recipient Aux. ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Recipient Aux. ID.';
            }
            field("VAT ID Payment Recipient"; Rec."VAT ID Payment Recipient")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT ID Payment Recipient.';
            }
            field("GLN Shipment Point"; Rec."GLN Shipment Point")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the GLN Shipment Point.';
            }
            field("Base Amount Document Cond. 1"; Rec."Base Amount Document Cond. 1")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 1.';
            }
            field("Base Amount Document Cond. 2"; Rec."Base Amount Document Cond. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 2.';
            }
            field("Base Amount Document Cond. 3"; Rec."Base Amount Document Cond. 3")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Base Amount Document Cond. 3.';
            }
            field("Free Text"; Rec."Free Text")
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
#endif