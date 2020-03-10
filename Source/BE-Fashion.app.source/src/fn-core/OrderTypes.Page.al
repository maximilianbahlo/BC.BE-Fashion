page 5079370 "Order Types"
{
    // BEDAV CLI 23.02.16 Fkt. GetSelectionFilter_FN eingefügt
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    Caption = 'Order Types';
    PageType = List;
    SourceTable = "Order Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Type)
                {
                }
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Check Availability"; "Check Availability")
                {
                }
                field("Check Season Colours"; "Check Season Colours")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter_FN(): Text
    var
        OrderType_LT: Record "Order Type";
        SelectionFilterManagement: Codeunit "SelectionFilterManagement Fct.";
    begin
        //BEDAV CLI 23.02.16 ..
        CurrPage.SetSelectionFilter(OrderType_LT);
        exit(SelectionFilterManagement.GetSelectionFilterForOrderType_FN(OrderType_LT));
        //.. BEDAV CLI 23.02.16
    end;
}

