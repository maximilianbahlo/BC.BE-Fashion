page 5079391 "BET FN Loc Attr Values"
{
    Caption = 'Location Attribute Values';
    DataCaptionFields = "Attribute ID";
    PageType = List;
    SourceTable = "BET FN Loc Attr Value";
    ApplicationArea = "Basic, Suite";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Value; Rec.Value)
                {
                    ToolTip = 'Specifies the value of the location attribute.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ToolTip = 'Specifies that the attribute value cannot be assigned to an location. Locations to which the attribute value is already assigned are not affected.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Process)
            {
                Caption = 'Process';
                action(LocationAttributeValueTranslations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    RunObject = page "BET FN Loc Attr Val Trans";
                    RunPageLink = "Attribute ID" = field("Attribute ID"),
                                  ID = field(ID);
                    ToolTip = 'Opens a window in which you can specify the translations of the selected location attribute value.';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(LocationAttributeValueTranslations_Promoted; LocationAttributeValueTranslations)
                {
                }
            }
        }
    }
    // obsolete
    // trigger OnOpenPage()
    // var
    //     AttributeID: Integer;
    // begin
    //     if GetFilter("Attribute ID") <> '' then
    //         AttributeID := GetRangeMin("Attribute ID");
    //     if AttributeID <> 0 then begin
    //         FilterGroup(2);
    //         SetRange("Attribute ID", AttributeID);
    //         FilterGroup(0);
    //     end;
    // end;
}
