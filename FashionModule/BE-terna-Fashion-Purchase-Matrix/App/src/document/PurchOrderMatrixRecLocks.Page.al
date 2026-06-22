namespace BeTerna.Fashion.Inventory.Lot.Document;

page 5618871 "Purch Order Matrix Rec Locks"
{
    Caption = 'Matrix Recording Locks';
    ApplicationArea = All;
    PageType = List;
    Editable = false;
    SourceTable = "Purch Order Matrix Rec Lock";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Date/Time"; Rec."Date/Time")
                {
                }
            }
        }
    }
}
