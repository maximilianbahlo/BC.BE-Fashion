page 5079402 "BET FN Loc Attr Val Trans"
{
    Caption = 'Location Attribute Value Translations';
    DataCaptionExpression = DynamicCaption;
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Loc Attr Val Trans";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Loc Attr Value" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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

    trigger OnAfterGetCurrRecord()
    begin
        UpdateWindowCaption();
    end;

    var
        DynamicCaption: Text;

    local procedure UpdateWindowCaption()
    var
        LocationAttributeValue: Record "BET FN Loc Attr Value";
    begin
        if LocationAttributeValue.Get(Rec."Attribute ID", Rec.ID) then
            DynamicCaption := LocationAttributeValue.Value
        else
            DynamicCaption := '';
    end;
}

