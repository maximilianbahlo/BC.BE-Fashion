/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138641 "BET FN Planning Export Fld Ref"
{
    ApplicationArea = All;
    Caption = 'Planning Export Fieldreference';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Planning Export Fld Ref";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Cube Field No."; "Cube Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cube Field No.';
                }
                field("Export Field No."; "Export Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Field No.';
                }
                field("Cube Field Description"; "Cube Field Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cube Field Description.';
                    Editable = false;
                }
                field("Export Field Description"; "Export Field Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Field Description.';
                    Editable = false;
                }
                field("Reverse Sign"; "Reverse Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reverse Sign.';
                }
            }
        }
    }

    actions
    {
    }
}

