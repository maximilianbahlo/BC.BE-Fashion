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
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ToolTip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Tax Amount"; Rec."Tax Amount")
                {
                    ToolTip = 'Specifies the Tax Amount.';
                }
                field("Source Document Date"; Rec."Source Document Date")
                {
                    ToolTip = 'Specifies the Source Document Date.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the Amount Including VAT.';
                }
                field("Association No."; Rec."Association No.")
                {
                    ToolTip = 'Specifies the Association No.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Head Establishment No."; Rec."Head Establishment No.")
                {
                    ToolTip = 'Specifies the Head Establishment No.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if document is canceled.';
                }
            }
        }
    }

    actions
    {
    }
}

