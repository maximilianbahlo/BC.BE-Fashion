/// <summary>
/// [pullback]
/// </summary>
page 5594103 "BET FN Pull Back Item Colour"
{
    Caption = 'Pull Back Item Colour';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back Item Colour";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(ColourCode; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourText; Rec."Colour Text")
                {
                    ToolTip = 'Specifies the Colour Text.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
            }
        }
    }
}

