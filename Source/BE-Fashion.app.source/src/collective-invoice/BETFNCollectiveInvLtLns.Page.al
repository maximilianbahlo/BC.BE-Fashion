/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407842 "BET FN Collective Inv Lt Lns"
{
    // beterna MTH 08.10.2018 Objekt erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Collective Invoice List Lines';
    PageType = List;
    SourceTable = "BET FN Collective Inv Lt Ln";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Tax Amount"; Rec."Tax Amount")
                {
                }
                field("Source Document Date"; Rec."Source Document Date")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                }
                field("Association No."; Rec."Association No.")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Head Establishment No."; Rec."Head Establishment No.")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                }
            }
        }
    }

    actions
    {
    }
}

