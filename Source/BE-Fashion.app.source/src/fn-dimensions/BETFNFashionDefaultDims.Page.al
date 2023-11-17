/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079361 "BET FN Fashion Default Dims"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Default Dimensions';
    PageType = List;
    SourceTable = "BET FN Fashion Default Dim";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Table ID"; Rec."Table ID")
                {
                    ToolTip = 'Specifies the Table ID.';
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Visible = false;
                }
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ToolTip = 'Specifies the Dimension Code.';
                }
                field("Dimension Name"; Rec."Dimension Name")
                {
                    ToolTip = 'Specifies the Dimension Name.';
                }
                field("Value Posting"; Rec."Value Posting")
                {
                    ToolTip = 'Specifies the type of Value Posting.';
                }
                field("Dimension Value Code"; Rec."Dimension Value Code")
                {
                    ToolTip = 'Specifies the Dimension Value Code.';
                }
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Specifies the Table Name.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

