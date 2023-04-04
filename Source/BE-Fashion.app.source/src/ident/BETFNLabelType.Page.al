/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079245 "BET FN Label Type"
{
    ApplicationArea = All;
    Caption = 'Label Type';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Label Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Process; Rec.Process)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18475 field will be replaced by new field Label Type Process';
                    ObsoleteTag = '20.2';
                }
                field("Weighting Base"; Rec."Weighting Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weighting Base.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23920 field wil be replaced in the future';
                    ObsoleteTag = '21.5';
                }
                field("Label Type Process"; Rec."Label Type Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process.';
                }
                #region [label-print-job]
                field("Report ID"; Rec."Report ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the report id that is used to print the label.';
                }
                field("Report Caption"; Rec."Report Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the report caption.';
                }
                #endregion [label-print-job]                
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

