/// <summary>
/// [item-correction]
/// Modules: [item-desc-sync]
/// </summary>
page 5232556 "BET FN Correction Entry Item"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                #region [item-desc-sync]
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                #endregion [item-desc-sync]
                field("Change Field"; Rec."Change Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Change Field ID.';
                }
                field("Field Name"; Rec."Field Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Name.';
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Old Value"; Rec."Old Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Value.';
                }
                field("New Value"; Rec."New Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Value.';
                }
#pragma warning disable AL0432
                field("Change From User"; Rec."Change From User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the changing user.';
                    Enabled = false;
                    Visible = false;
                }
                field("Change Date"; Rec."Change Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Change Date.';
                    Enabled = false;
                    Visible = false;
                }
                field("Change Time"; Rec."Change Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Change Time.';
                    Enabled = false;
                    Visible = false;
                }
#pragma warning restore AL0432
                field("System Created At"; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was created.';
                }
                field("System Created By"; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created the record.';
                }
                field("System Modified At"; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was modified.';
                }
                field("System Modified By"; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who modified the record.';
                }
                field("Correction Done"; Rec."Correction Done")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the correction is processed.';
                }
                field("Corrcetion Done From User"; Rec."Corrcetion Done From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has processed the correction.';
                }
                field("Corrcetion Done Date"; Rec."Corrcetion Done Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing date the correction.';
                }
                field("Corrcetion Done Time"; Rec."Corrcetion Done Time")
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

