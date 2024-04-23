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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Label Type Process"; Rec."Label Type Process")
                {
                    ToolTip = 'Specifies the Process.';
                }
                #region [label-print-job]
                field("Report ID"; Rec."Report ID")
                {
                    ToolTip = 'Specifies the report id that is used to print the label.';
                }
                field("Report Caption"; Rec."Report Caption")
                {
                    ToolTip = 'Specifies the report caption.';
                }
                #endregion [label-print-job]                
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

