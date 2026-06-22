namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

page 5618875 "Purch Matrix Lines"
{
    ApplicationArea = All;
    Caption = 'Purch Matrix Lines';
    PageType = List;
    Editable = false;
    SourceTable = "Purch Matrix Line";
    UsageCategory = None;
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
                field("Line No."; Rec."Line No.")
                {
                }
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Source Location Code"; Rec."Source Location Code")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name"; Rec."Location Name")
                {
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Matrix Recording Type"; Rec."Matrix Recording Type")
                {
                }
                field("Location Ranking"; Rec."Location Ranking")
                {
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                }
                field("Default Lot No."; Rec."Default Lot No.")
                {
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                }
            }
        }
    }
}
