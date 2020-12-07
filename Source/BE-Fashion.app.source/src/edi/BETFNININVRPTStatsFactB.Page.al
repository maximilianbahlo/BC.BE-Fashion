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
            field("No."; "No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No.';
            }
            field("Has Error"; "Has Error")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document has an error.';
            }
            field("Error Text"; "Error Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Error Text.';
            }
            field("Document created"; "Document created")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Document has been created.';
            }
            field("No. of Sales Headers"; "No. of Sales Headers")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Headers.';
            }
            field("No. of Sales Shipments"; "No. of Sales Shipments")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Shipments.';
            }
            field("No. of Sales Invoices"; "No. of Sales Invoices")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Invoices.';
            }
            field("No. of Return Receipts"; "No. of Return Receipts")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Return Receipts.';
            }
            field("No. of Sales Cr. Memos"; "No. of Sales Cr. Memos")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Sales Cr. Memos.';
            }
            field("No. of Phys. Invt. Orders"; "No. of Phys. Invt. Orders")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Phys. Invt. Orders.';
            }
            field("No. of Post Phys. Invt. Orders"; "No. of Post Phys. Invt. Orders")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Post Phys. Invt. Orders.';
            }
            field("No. of Phys. Invt. Recordings"; "No. of Phys. Invt. Recordings")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Phys. Invt. Recordings.';
            }
            field("No. of Post Phys. Invt. Rec."; "No. of Post Phys. Invt. Rec.")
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

