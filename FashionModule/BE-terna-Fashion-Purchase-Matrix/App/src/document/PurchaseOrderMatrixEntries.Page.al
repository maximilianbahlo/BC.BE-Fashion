namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

page 5618864 "Purchase Order Matrix Entries"
{
    Caption = 'Purchase Order Matrix Entries';
    ApplicationArea = All;
    PageType = List;
    Editable = false;
    SourceTable = "Purchase Order Matrix Entry";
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
                field("Entry No."; Rec."Entry No.")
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
                field("Matrix Recording Value"; Rec."Matrix Recording Value")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Location Ranking"; Rec."Location Ranking")
                {
                }
                field("Distribution Type"; Rec."Distribution Type")
                {
                }
                field("Distribution %"; Rec."Distribution %")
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
