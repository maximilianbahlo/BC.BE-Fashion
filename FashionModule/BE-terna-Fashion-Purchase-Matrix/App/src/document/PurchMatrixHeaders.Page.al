namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

page 5618874 "Purch Matrix Headers"
{
    ApplicationArea = All;
    Caption = 'Purch Matrix Headers';
    PageType = List;
    Editable = false;
    SourceTable = "Purch Matrix Header";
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
                field("Matrix Recording by Sliding"; Rec."Matrix Recording by Sliding")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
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
                field("Season Code"; Rec."Season Code")
                {
                }
                field("Division Code"; Rec."Division Code")
                {
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Brand Code"; Rec."Brand Code")
                {
                }
                field("Matrix Recording Type"; Rec."Matrix Recording Type")
                {
                }
                field("Distribution Direction"; Rec."Distribution Direction")
                {
                }
                field("Distribution Type"; Rec."Distribution Type")
                {
                }
                field("Distribution %"; Rec."Distribution %")
                {
                }
            }
        }
    }
}
