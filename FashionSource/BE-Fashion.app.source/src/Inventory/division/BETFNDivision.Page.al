/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079243 "BET FN Division"
{

    ApplicationArea = All;
    Caption = 'Division';
    PageType = List;
    SourceTable = "BET FN Division";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Division" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Def. No. Series"; Rec."Def. No. Series")
                {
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
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNDivision: Record "BET FN Division";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNDivision);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNDivision, BETFNDivision.FieldNo(Code)));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="Division_PT">VAR Record "BET FN Division".</param>
    procedure SetSelection(var Division_PT: Record "BET FN Division")
    begin
        CurrPage.SetSelectionFilter(Division_PT);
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

