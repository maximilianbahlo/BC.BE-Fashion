#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407791 "BET FN IN INVRPT Stats FactB"
{
    Caption = 'IN INVRPT Statistic';
    Editable = false;
    PageType = CardPart;
    SourceTable = "BET FN IN INVRPT Header";

    layout
    {
        area(content)
        {
            field("No."; Rec."No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No.';
            }
            field("Has Error"; Rec."Has Error")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document has an error.';
            }
            field("Error Text"; Rec."Error Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Error Text.';
            }
            field("Document created"; Rec."Document created")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Document has been created.';
            }
            field("No. of Sales Headers"; Rec."No. of Sales Headers")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Headers.';
            }
            field("No. of Sales Shipments"; Rec."No. of Sales Shipments")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Shipments.';
            }
            field("No. of Sales Invoices"; Rec."No. of Sales Invoices")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Invoices.';
            }
            field("No. of Return Receipts"; Rec."No. of Return Receipts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Return Receipts.';
            }
            field("No. of Sales Cr. Memos"; Rec."No. of Sales Cr. Memos")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Cr. Memos.';
            }
            field("No. of Phys. Invt. Orders"; Rec."No. of Phys. Invt. Orders")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Phys. Invt. Orders.';
            }
            field("No. of Post Phys. Invt. Orders"; Rec."No. of Post Phys. Invt. Orders")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Post Phys. Invt. Orders.';
            }
            field("No. of Phys. Invt. Recordings"; Rec."No. of Phys. Invt. Recordings")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Phys. Invt. Recordings.';
            }
            field("No. of Post Phys. Invt. Rec."; Rec."No. of Post Phys. Invt. Rec.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Post Phys. Invt. Rec.';
            }
        }
    }

    actions
    {
    }
}
#endif