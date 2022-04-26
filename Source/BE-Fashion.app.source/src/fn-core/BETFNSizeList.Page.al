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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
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
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field("Transfer To Cash Reg."; Rec."Transfer To Cash Reg.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if size is transfered to Cash Register.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        // [licensing]
        CheckLicence();
    end;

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

    procedure SetSelection(var SizesTotal_PT: Record "BET FN Sizes Total")
    begin
        // BEDAV USC 23.07.14
        CurrPage.SetSelectionFilter(SizesTotal_PT);
    end;

    /// <summary>
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

