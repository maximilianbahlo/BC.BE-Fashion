/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079237 "BET FN Rounded Prices List"
{
    ApplicationArea = All;
    Caption = 'Rounded Prices List';
    CardPageId = "BET FN Rounded Prices";
    DataCaptionFields = "Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Rounded Prices Header";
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
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the Date.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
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

