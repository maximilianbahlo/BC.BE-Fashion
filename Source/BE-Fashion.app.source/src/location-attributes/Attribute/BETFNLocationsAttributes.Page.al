page 5138668 "BET FN Locations Attributes"
{
    ApplicationArea = Basic, Suite;
    Caption = 'Location Attributes';
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "BET FN Location Attribute";
    CardPageId = "BET FN Location Attribute";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Name; Rec.Name)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the name of the location attribute.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the type of the location attribute.';
                }
                field(Values; Rec.GetValues())
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Values';
                    ToolTip = 'Specifies the values of the location attribute.';

                    trigger OnDrillDown()
                    begin
                        Rec.OpenLocationAttributeValues();
                    end;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies that the attribute cannot be assigned to an location. Locations to which the attribute is already assigned are not affected.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Attribute")
            {
                Caption = '&Attribute';
                action("Location Attribute Values")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Location Attribute &Values';
                    Enabled = (Rec.Type = Rec.Type::Option);
                    Image = CalculateInventory;
                    RunObject = Page "BET FN Loc Attr Values";
                    RunPageLink = "Attribute ID" = FIELD(ID);
                    ToolTip = 'Opens a window in which you can define the values for the selected location attribute.';
                }
                action(LocationAttributeTranslations)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Translations';
                    Image = Translations;
                    RunObject = Page "BET FN Loc Attr Translations";
                    RunPageLink = "Attribute ID" = FIELD(ID);
                    ToolTip = 'Opens a window in which you can define the translations for the selected location attribute.';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Location Attribute Values_Promoted"; "Location Attribute Values")
                {
                }
                actionref(LocationAttributeTranslations_Promoted; LocationAttributeTranslations)
                {
                }
            }
        }
    }
}