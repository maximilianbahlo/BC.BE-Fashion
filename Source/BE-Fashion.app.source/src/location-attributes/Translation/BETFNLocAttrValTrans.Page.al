page 5079402 "BET FN Loc Attr Val Trans"
{
    Caption = 'Location Attribute Value Translations';
    DataCaptionExpression = DynamicCaption;
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Loc Attr Val Trans";
    ApplicationArea = "Basic, Suite";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Language Code"; Rec."Language Code")
                {
                    LookupPageId = Languages;
                    ToolTip = 'Specifies the language that is used when translating specified text on documents to foreign business partner, such as an item description on an order confirmation.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the translated name of the item attribute value.';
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

