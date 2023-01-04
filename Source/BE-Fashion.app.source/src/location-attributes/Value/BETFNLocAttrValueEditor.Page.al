page 5079392 "BET FN Loc Attr Value Editor"
{
    Caption = 'Location Attribute Values';
    PageType = StandardDialog;
    SourceTable = Location;

    layout
    {
        area(content)
        {
            part(LocationAttributeValueList; "BET FN Loc Attr Value Selects")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.LocationAttributeValueList.Page.LoadAttributes(Rec."Code");
    end;
}

