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
                    ObsoleteReason = 'v20 #18475 field wil be replaced by new field Label Type Process';
                    ObsoleteTag = '20.2';
                }
                field("Label Type Process"; Rec."Label Type Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process.';
                }
                field("Weighting Base"; Rec."Weighting Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weighting Base.';
                }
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

