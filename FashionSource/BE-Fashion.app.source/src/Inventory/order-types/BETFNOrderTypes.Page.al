/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079370 "BET FN Order Types"
{
    AccessByPermission = tabledata "BET FN Order Type" = r;
    ApplicationArea = All;
    Caption = 'Order Types';
    PageType = List;
    SourceTable = "BET FN Order Type";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Order Type" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                }
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Check Availability"; Rec."Check Availability")
                {
                }
                field("Check Season Colours"; Rec."Check Season Colours")
                {
                }
                field("Deactivate Component Providing"; Rec."Deactivate Component Providing")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    /// <summary>
    /// GetSelectionFilter_FN.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter_FN(): Text
    var
        OrderType: Record "BET FN Order Type";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(OrderType);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(OrderType, OrderType.FieldNo(Code)));
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

