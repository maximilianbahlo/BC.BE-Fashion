/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079282 "BET FN Main Waregroup"
{

    ApplicationArea = All;
    Caption = 'Main Waregroup';
    PageType = List;
    SourceTable = "BET FN Main Waregroup";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Main Waregroup" = r;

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
                field(Division; Rec.Division)
                {
                }
                field("Division Description"; Rec."Division Description")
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
                    RunPageLink = "Reference Type" = const("Main Waregroup"),
                                "Source No. 1" = field(Code),
                                "Source No. 2" = const('');
                }
                #endregion [inventory-valuation]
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
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNMainWaregroup);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNMainWaregroup, BETFNMainWaregroup.FieldNo(Code)));
    end;

    /// <summary>
    /// SetSelection.
    /// </summary>
    /// <param name="MainWaregroup_PT">VAR Record "BET FN Main Waregroup".</param>
    procedure SetSelection(var MainWaregroup_PT: Record "BET FN Main Waregroup")
    begin
        CurrPage.SetSelectionFilter(MainWaregroup_PT);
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

