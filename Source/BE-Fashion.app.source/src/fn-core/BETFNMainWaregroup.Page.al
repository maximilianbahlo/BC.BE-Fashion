/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079282 "BET FN Main Waregroup"
{
    // BEDAV USC 22.07.14 - Fktn. GetSelectionFilter, SetSelection
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    Caption = 'Main Waregroup';
    PageType = List;
    SourceTable = "BET FN Main Waregroup";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Division Description"; Rec."Division Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division Description.';
                }
                field("Def. No. Series"; Rec."Def. No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default No. Series.';
                    Visible = false;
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
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Hierarchy Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("&Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = 'Hierarchy';
                    ToolTip = 'Hierarchy';
                    Image = Hierarchy;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Hierarchy2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
                #region [inventory-valuation]
                action(InventoryValuation)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation';
                    Image = ValueLedger;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action InventoryValuation2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const("Main Waregroup"),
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
                    ApplicationArea = All;
                    Caption = 'Hierarchy';
                    Tooltip = 'Hierarchy.';
                    Image = Hierarchy;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
                #region [inventory-valuation]
                action(InventoryValuation2)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Valuation';
                    ToolTip = 'Inventory Valuation.';
                    Image = ValueLedger;
                    RunObject = Page "BET FN Inventory Val. Ind. Lev";
                    RunPageLink = "Reference Type" = const("Main Waregroup"),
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
                }
                actionref(InventoryValuation_Promoted; InventoryValuation)
                {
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

    procedure GetSelectionFilter(): Text
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 22.07.14..
        CurrPage.SetSelectionFilter(MainWaregroup_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForMainWaregroup_FN(MainWaregroup_LT));
        // ..BEDAV USC 22.07.14
    end;

    procedure SetSelection(var MainWaregroup_PT: Record "BET FN Main Waregroup")
    begin
        // BEDAV USC 22.07.14
        CurrPage.SetSelectionFilter(MainWaregroup_PT);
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

