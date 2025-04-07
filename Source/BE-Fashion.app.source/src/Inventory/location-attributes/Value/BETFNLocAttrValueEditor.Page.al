page 5079392 "BET FN Loc Attr Value Editor"
{
    Caption = 'Location Attribute Values';
    PageType = StandardDialog;
    SourceTable = Location;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            part(LocationAttributeValueList; "BET FN Loc Attr Value Selects")
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.LocationAttributeValueList.Page.LoadAttributes(Rec."Code");
    end;
}

