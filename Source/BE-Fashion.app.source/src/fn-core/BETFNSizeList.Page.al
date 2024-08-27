/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079204 "BET FN Size List"
{
    // BEDAV USC 23.07.14 - Fktn. GetSelectionFilter, SetSelection
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sizes';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Sizes Total";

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
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
                field("Transfer To Cash Reg."; Rec."Transfer To Cash Reg.")
                {
                    ToolTip = 'Specifies if size is transfered to Cash Register.';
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
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        SizesTotal_LT: Record "BET FN Sizes Total";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 23.07.14..
        CurrPage.SetSelectionFilter(SizesTotal_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForSize_FN(SizesTotal_LT));
        // ..BEDAV USC 23.07.14
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="SizesTotal_PT">VAR Record "BET FN Sizes Total".</param>
    procedure SetSelection(var SizesTotal_PT: Record "BET FN Sizes Total")
    begin
        // BEDAV USC 23.07.14
        CurrPage.SetSelectionFilter(SizesTotal_PT);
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

