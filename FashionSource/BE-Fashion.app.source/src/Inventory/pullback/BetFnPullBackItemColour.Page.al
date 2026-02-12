/// <summary>
/// [pullback]
/// </summary>
page 5594103 "BET FN Pull Back Item Colour"
{
    Caption = 'Pull Back Item Colour';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back Item Colour";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(ColourCode; Rec."Colour Code")
                {
                }
                field(ColourText; Rec."Colour Text")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
            }
        }
    }
}

