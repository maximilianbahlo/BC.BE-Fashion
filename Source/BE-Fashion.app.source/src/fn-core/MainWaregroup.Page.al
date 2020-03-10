page 5079282 "Main Waregroup"
{
    // BEDAV USC 22.07.14 - Fktn. GetSelectionFilter, SetSelection
    // BEDAV DAN 01.03.17 #885 - Funktion zum Aufruf der Baumansicht
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilter" geändert (COD46 -> COD5079425)

    Caption = 'Main Waregroup';
    PageType = List;
    SourceTable = "Main Waregroup";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Division; Division)
                {
                }
                field("Division Description"; "Division Description")
                {
                }
                field("Def. No. Series"; "Def. No. Series")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group(Hierarchie)
            {
                Caption = 'Hierarchie';
                action("&Hierarchy")
                {
                    Caption = '&Hierarchy';
                    Image = Hierarchy;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "Item Category Tree List";
                    begin
                        ItemCategoryTreeList_LP.SetExtRecord(Rec);
                        ItemCategoryTreeList_LP.Run();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Text
    var
        MainWaregroup_LT: Record "Main Waregroup";
        SelectionFilterManagement_LC: Codeunit "SelectionFilterManagement Fct.";
    begin
        // BEDAV USC 22.07.14..
        CurrPage.SetSelectionFilter(MainWaregroup_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForMainWaregroup_FN(MainWaregroup_LT));
        // ..BEDAV USC 22.07.14
    end;

    [Scope('OnPrem')]
    procedure SetSelection(var MainWaregroup_PT: Record "Main Waregroup")
    begin
        // BEDAV USC 22.07.14
        CurrPage.SetSelectionFilter(MainWaregroup_PT);
    end;
}

