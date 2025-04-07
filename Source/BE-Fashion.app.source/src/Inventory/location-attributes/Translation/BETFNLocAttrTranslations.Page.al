page 5079399 "BET FN Loc Attr Translations"
{
    Caption = 'Location Attribute Translations';
    DataCaptionFields = "Attribute ID";
    PageType = List;
    SourceTable = "BET FN Loc Attr Translation";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Language Code"; Rec."Language Code")
                {
                    LookupPageId = Languages;
                }
                field(Name; Rec.Name)
                {
                }
            }
        }
    }
}

