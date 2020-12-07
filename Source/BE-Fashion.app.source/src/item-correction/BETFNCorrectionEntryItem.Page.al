/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
page 5232556 "BET FN Correction Entry Item"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Correction Entry Item';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Correction Entry Item";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Change Field"; "Change Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Change Field ID.';
                }
                field("Field Name"; "Field Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Name.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Old Value"; "Old Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Value.';
                }
                field("New Value"; "New Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Value.';
                }
                field("Change From User"; "Change From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
                }
                field("Change Date"; "Change Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Change Date.';
                }
                field("Change Time"; "Change Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Change Time.';
                }
                field("Correction Done"; "Correction Done")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the correction is processed.';
                }
                field("Corrcetion Done From User"; "Corrcetion Done From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has processed the correction.';
                }
                field("Corrcetion Done Date"; "Corrcetion Done Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing date the correction.';
                }
                field("Corrcetion Done Time"; "Corrcetion Done Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing time the correction.';
                }
            }
        }
    }

    actions
    {
    }
}

