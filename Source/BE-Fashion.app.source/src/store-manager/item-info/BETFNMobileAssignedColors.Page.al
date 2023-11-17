/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232697 "BET FN Mobile Assigned Colors"
{
    ApplicationArea = All;
    Caption = 'Assigned Colours';
    PageType = List;
    SourceTable = "BET FN Colours Assigned";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Caption = 'Colour Code';
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Caption = 'Colour Description';
                    ToolTip = 'Specifies the Colour Description.';
                }
            }
        }
    }
}