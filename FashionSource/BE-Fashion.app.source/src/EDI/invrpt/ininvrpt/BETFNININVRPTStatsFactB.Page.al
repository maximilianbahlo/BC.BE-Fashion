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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field("No."; Rec."No.")
            {
            }
            field("Has Error"; Rec."Has Error")
            {
            }
            field("Error Text"; Rec."Error Text")
            {
            }
            field("Document created"; Rec."Document created")
            {
            }
            field("No. of Sales Headers"; Rec."No. of Sales Headers")
            {
            }
            field("No. of Sales Shipments"; Rec."No. of Sales Shipments")
            {
            }
            field("No. of Sales Invoices"; Rec."No. of Sales Invoices")
            {
            }
            field("No. of Return Receipts"; Rec."No. of Return Receipts")
            {
            }
            field("No. of Sales Cr. Memos"; Rec."No. of Sales Cr. Memos")
            {
            }
            field("No. of Phys. Invt. Orders"; Rec."No. of Phys. Invt. Orders")
            {
            }
            field("No. of Post Phys. Invt. Orders"; Rec."No. of Post Phys. Invt. Orders")
            {
            }
            field("No. of Phys. Invt. Recordings"; Rec."No. of Phys. Invt. Recordings")
            {
            }
            field("No. of Post Phys. Invt. Rec."; Rec."No. of Post Phys. Invt. Rec.")
            {
            }
        }
    }

    actions
    {
    }
}