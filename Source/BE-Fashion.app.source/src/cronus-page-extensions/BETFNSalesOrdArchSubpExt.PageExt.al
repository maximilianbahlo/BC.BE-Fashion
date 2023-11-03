/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407904 "BET FN Sales Ord Arch Subp Ext" extends "Sales Order Archive Subform"
{
    layout
    {
        addafter("Return Reason Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }
    }

    actions
    {
        addafter("Document &Line Tracking")
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = Page "BET FN Document Comm Lns Arch";
                RunPageLink = Type = const(Sale),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No."),
                                  "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                  "Version No." = field("Version No.");
                RunPageMode = View;
            }
        }
    }
}
