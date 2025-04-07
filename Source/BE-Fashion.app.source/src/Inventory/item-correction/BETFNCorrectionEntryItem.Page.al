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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                #region [item-desc-sync]
                field("Variant Code"; Rec."Variant Code")
                {
                }
                #endregion [item-desc-sync]
                field("Change Field"; Rec."Change Field")
                {
                }
                field("Field Name"; Rec."Field Name")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Old Value"; Rec."Old Value")
                {
                }
                field("New Value"; Rec."New Value")
                {
                }
#pragma warning disable AL0432
                field("Change From User"; Rec."Change From User")
                {
                    Enabled = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = '#31289 - Will be removed in the future';
                }
                field("Change Date"; Rec."Change Date")
                {
                    Enabled = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = '#31289 - Will be removed in the future';
                }
                field("Change Time"; Rec."Change Time")
                {
                    Enabled = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = '#31289 - Will be removed in the future';
                }
#pragma warning restore AL0432
                field("System Created At"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies when the record was created.';
                }
                field("System Created By"; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies who created the record.';
                }
                field("System Modified At"; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies when the record was modified.';
                }
                field("System Modified By"; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies who modified the record.';
                }
                field("Correction Done"; Rec."Correction Done")
                {
                }
                field("Corrcetion Done From User"; Rec."Corrcetion Done From User")
                {
                }
                field("Corrcetion Done Date"; Rec."Corrcetion Done Date")
                {
                }
                field("Corrcetion Done Time"; Rec."Corrcetion Done Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

