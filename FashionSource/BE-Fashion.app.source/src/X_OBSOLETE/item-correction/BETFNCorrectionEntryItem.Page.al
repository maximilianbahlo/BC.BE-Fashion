/// <summary>
/// [item-correction]
/// Modules: [item-desc-sync]
/// </summary>
page 5232556 "BET FN Correction Entry Item"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
    ObsoleteTag = '28.2';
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
                field("System Created At"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies when the record was created.';
                }
                field("System Created By"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies who created the record.';
                }
                field("System Modified At"; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies when the record was modified.';
                }
                field("System Modified By"; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Modified by User';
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

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}

