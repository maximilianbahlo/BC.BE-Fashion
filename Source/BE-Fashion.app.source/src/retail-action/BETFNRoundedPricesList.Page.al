/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079237 "BET FN Rounded Prices List"
{
    ApplicationArea = All;
    Caption = 'Rounded Prices List';
    CardPageID = "BET FN Rounded Prices";
    DataCaptionFields = "Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Rounded Prices Header";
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
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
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

