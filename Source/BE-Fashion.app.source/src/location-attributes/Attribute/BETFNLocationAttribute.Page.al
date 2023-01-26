page 5079398 "BET FN Location Attribute"
{
    Caption = 'Location Attribute';
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "BET FN Location Attribute";

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                ShowCaption = false;

                group(General)
                {
                    ShowCaption = false;
                    field(Name; Rec.Name)
                    {
                        ToolTip = 'Specifies the name of the location attribute.';
                        ApplicationArea = All;
                    }
                    field("Type"; Rec."Type")
                    {
                        ToolTip = 'Specifies the type of the location attribute.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            UpdateControlVisibility();
                        end;
                    }
                    field(Blocked; Rec.Blocked)
                    {
                        ToolTip = 'Specifies that the attribute cannot be assigned to an location. Locations to which the attribute is already assigned are not affected.';
                        ApplicationArea = All;
                    }
                }
                group("Values of Option")
                {
                    ShowCaption = false;
                    Visible = ValuesDrillDownVisible;

                    field(Values; Rec.GetValues())
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Values';
                        Editable = false;
                        ToolTip = 'Specifies the values of the location attribute.';

                        trigger OnDrillDown()
                        begin
                            Rec.OpenLocationAttributeValues();
                        end;
                    }
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(LocationAttributeValues)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Location Attribute &Values';
                Enabled = ValuesDrillDownVisible;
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(LocationAttributeValues_Promoted; LocationAttributeValues)
                {
                }
                actionref(LocationAttributeTranslations_Promoted; LocationAttributeTranslations)
                {
                }
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        UpdateControlVisibility();
    end;

    trigger OnOpenPage()
    begin
        UpdateControlVisibility();
    end;

    var
        ValuesDrillDownVisible: Boolean;

    /// <summary>
    /// Updates the visibility of the values field.
    /// </summary>
    local procedure UpdateControlVisibility()
    begin
        ValuesDrillDownVisible := (Rec.Type = Rec.Type::Option);
    end;
}