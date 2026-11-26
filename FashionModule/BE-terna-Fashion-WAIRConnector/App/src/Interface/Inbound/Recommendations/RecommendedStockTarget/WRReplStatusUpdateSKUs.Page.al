namespace BeTerna.Fashion.WAIRConnector;

page 5241103 "WR Repl. Status Update SKUs"
{
    Caption = 'WR Replenishment Status Update SKUs';
    PageType = List;
    Editable = false;
    UsageCategory = None;
    ApplicationArea = All;
    SourceTable = "WR Repl. Status Update Ln SKU";
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(SKUs)
            {
                field("Ignore Line"; Rec."Ignore Line")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Location Id"; Rec."Location Id")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Style Id"; Rec."Style Id")
                {
                    Editable = false;
                }
                field("Sku Id"; Rec."Sku Id")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                }
                field("Size Code"; Rec."Size Code")
                {
                }
            }
        }
    }
}