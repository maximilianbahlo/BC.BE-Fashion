/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079245 "BET FN Label Type"
{
    AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
    ApplicationArea = All;
    Caption = 'Label Type';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Label Type";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Label Type Process"; Rec."Label Type Process")
                {
                }
                #region [label-print-job]
                field("Report ID"; Rec."Report ID")
                {
                }
                field("Report Caption"; Rec."Report Caption")
                {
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

