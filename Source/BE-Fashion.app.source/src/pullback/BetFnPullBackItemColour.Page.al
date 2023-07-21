/// <summary>
/// [pullback]
/// </summary>
page 5594103 "BET FN Pull Back Item Colour"
{
    Caption = 'Pull Back Item Colour';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back Item Colour";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                    ApplicationArea = All;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    ApplicationArea = All;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    ApplicationArea = All;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ApplicationArea = All;
                }
                field(ColourCode; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                    ApplicationArea = All;
                }
                field(ColourText; Rec."Colour Text")
                {
                    ToolTip = 'Specifies the Colour Text.';
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    ApplicationArea = All;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    ApplicationArea = All;
                }
            }
        }
    }
}

