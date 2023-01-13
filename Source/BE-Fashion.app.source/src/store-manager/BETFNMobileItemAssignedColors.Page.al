/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232697 "BET FN Mobile Assigned Colors"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "BET FN Colours Assigned";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Caption = 'Colour Code';
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Colour Description';
                    Tooltip = 'Specifies the Colour Description.';
                }
            }

        }
    }
}