/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079243 "BET FN Division"
{
    // BEDAV USC 22.07.14 - Fktn. GetSelectionFilter, SetSelection
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Division';
    PageType = List;
    SourceTable = "BET FN Division";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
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
                field("Def. No. Series"; Rec."Def. No. Series")
                {
                    ToolTip = 'Specifies the default number series.';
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
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Hierarchy Group';
                ObsoleteTag = '24.0';
#pragma warning disable AW0014
                Visible = false;
#pragma warning restore AW0014
                Enabled = false;
                action("&Hierarchy")
                {
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy';
                    Image = Hierarchy;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Hierarchy2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item CategoryTree List2";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
                #region [inventory-valuation]
                action(InventoryValuation)
                {
                    Caption = 'Inventory Valuation';
                    Image = ValueLedger;
                    ToolTip = 'Inventory Valuation';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action InventoryValuation2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const(Division),
                                "Source No. 1" = field(Code),
                                "Source No. 2" = const('');
                }
                #endregion [inventory-valuation]
            }
            group("Hierarchy Group")
            {
                Caption = 'Hierarchy';
                action("&Hierarchy2")
                {
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy.';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item CategoryTree List2";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
                #region [inventory-valuation]
                action(InventoryValuation2)
                {
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation.';
                    Image = ValueLedger;
                    RunObject = page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const(Division),
                                "Source No. 1" = field(Code),
                                "Source No. 2" = const('');
                }
                #endregion [inventory-valuation]
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

#pragma warning disable AL0432
                actionref("&Hierarchy_Promoted"; "&Hierarchy")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31289 - Will be removed in the future';
                    ObsoleteTag = '24.0';
                }
                actionref(InventoryValuation_Promoted; InventoryValuation)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31289 - Will be removed in the future';
                    ObsoleteTag = '24.0';
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();

        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        Division_LT: Record "BET FN Division";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 22.07.14..
        CurrPage.SetSelectionFilter(Division_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForDivision_FN(Division_LT));
        // ..BEDAV USC 22.07.14
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Division_PT">VAR Record "BET FN Division".</param>
    procedure SetSelection(var Division_PT: Record "BET FN Division")
    begin
        // BEDAV USC 22.07.14
        CurrPage.SetSelectionFilter(Division_PT);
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

