page 5079237 "Rounded Prices List"
{
    Caption = 'Rounded Prices List';
    CardPageID = "Rounded Prices";
    DataCaptionFields = "Code";
    Editable = false;
    PageType = List;
    SourceTable = "Rounded Prices Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Date; Date)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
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

