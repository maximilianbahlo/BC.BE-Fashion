/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079361 "BET FN Fashion Default Dims"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Fashion Default Dimensions';
    PageType = List;
    SourceTable = "BET FN Fashion Default Dim";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Table ID"; "Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Visible = false;
                }
                field("Dimension Code"; "Dimension Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Code.';
                }
                field("Dimension Name"; "Dimension Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Name.';
                }
                field("Value Posting"; "Value Posting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the type of Value Posting.';
                }
                field("Dimension Value Code"; "Dimension Value Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Value Code.';
                }
                field("Table Name"; "Table Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table Name.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

