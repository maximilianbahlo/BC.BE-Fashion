page 5138665 "BET FN Loc Attr Select Values"
{
    Caption = 'Select Location Attribute Value';
    DataCaptionExpression = '';
    PageType = List;
    SourceTable = "BET FN Loc Attr Value";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Loc Attr Value" = r;

    layout
    {
        area(Content)
        {
            repeater(Control2)
            {
                ShowCaption = false;
                field(Value; Rec.Value)
                {
                    ToolTip = 'Specifies the value of the option.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        Clear(DummySelectedLocationAttributeValue);
        CurrPage.SetSelectionFilter(DummySelectedLocationAttributeValue);
    end;

    var
        DummySelectedLocationAttributeValue: Record "BET FN Loc Attr Value";

    procedure GetSelectedValue(var LocationAttributeValue: Record "BET FN Loc Attr Value")
    begin
        LocationAttributeValue.Copy(DummySelectedLocationAttributeValue);
    end;
}

