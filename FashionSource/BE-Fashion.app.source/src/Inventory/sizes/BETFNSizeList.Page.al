/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079204 "BET FN Size List"
{
    AccessByPermission = tabledata "BET FN Sizes Total" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sizes';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Sizes Total";
    Extensible = true;
    Permissions = tabledata "BET FN Sizes Total" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field("Transfer To Cash Reg."; Rec."Transfer To Cash Reg.")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
                    ObsoleteTag = '26.4';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                Visible = false;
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
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNSizesTotal);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNSizesTotal, BETFNSizesTotal.FieldNo(Code)));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="SizesTotal_PT">VAR Record "BET FN Sizes Total".</param>
    procedure SetSelection(var SizesTotal_PT: Record "BET FN Sizes Total")
    begin
        CurrPage.SetSelectionFilter(SizesTotal_PT);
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

