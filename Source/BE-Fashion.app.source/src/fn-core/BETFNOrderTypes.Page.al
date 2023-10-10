/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079370 "BET FN Order Types"
{
    // BEDAV CLI 23.02.16 Fkt. GetSelectionFilter_FN eingefügt
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Order Types';
    PageType = List;
    SourceTable = "BET FN Order Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Check Availability"; Rec."Check Availability")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item availability will be for sales orders with this order type.';
                }
                field("Check Season Colours"; Rec."Check Season Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Season Colours are checked.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();

        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    procedure GetSelectionFilter_FN(): Text
    var
        OrderType_LT: Record "BET FN Order Type";
        SelectionFilterManagement: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        //BEDAV CLI 23.02.16 ..
        CurrPage.SetSelectionFilter(OrderType_LT);
        exit(SelectionFilterManagement.GetSelectionFilterForOrderType_FN(OrderType_LT));
        //.. BEDAV CLI 23.02.16
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

