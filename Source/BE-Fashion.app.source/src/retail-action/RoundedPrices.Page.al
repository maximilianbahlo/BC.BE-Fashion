page 5079235 "Rounded Prices"
{
    Caption = 'Rounded Prices';
    DataCaptionFields = "Code";
    PageType = ListPlus;
    SourceTable = "Rounded Prices Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Date; Date)
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
            }
            part(Control9; "Rounded Prices Lines")
            {
                SubPageLink = "Rounded Price Code" = FIELD(Code);
                SubPageView = SORTING("Rounded Price Code", "Price To");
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

