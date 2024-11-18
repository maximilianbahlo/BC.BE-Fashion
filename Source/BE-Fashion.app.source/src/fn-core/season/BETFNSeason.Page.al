/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079230 "BET FN Season"
{
    // BEDAV CLI 03.08.15 - Fktn. GetSelectionFilter_FN
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter_FN" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Season';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Season";
    UsageCategory = Lists;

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
                    ToolTip = 'Specifies the Description.';
                }
                field("Season To Compare"; Rec."Season To Compare")
                {
                    ToolTip = 'Specifies the Season To Compare.';
                }
                field("Season Type"; Rec."Season Type")
                {
                    ToolTip = 'Specifies the Season Type.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                #region [inventory-valuation]
                field(AgingSequence; Rec."Aging Sequence")
                {
                    ToolTip = 'Specifies the Aging Sequence.';
                }
                #endregion [inventory-valuation]
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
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

        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    /// <summary>
    /// GetSelectionFilter_FN.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter_FN(): Text
    var
        Season_LT: Record "BET FN Season";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV CLI 03.08.15..
        CurrPage.SetSelectionFilter(Season_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForSeason_FN(Season_LT));
        // ..BEDAV CLI 03.08.15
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

