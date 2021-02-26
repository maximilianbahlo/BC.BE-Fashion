/// <summary>
/// [fn-core]
/// Modules: 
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
                field("Def. No. Series"; Rec."Def. No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default number series.';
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
                action("&Hierarchy")
                {
                    ApplicationArea = All;
                    Caption = '&Hierarchy';
                    Tooltip = 'Hierarchy';
                    Image = Hierarchy;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ItemCategoryTreeList_LP: Page "BET FN Item Category Tree List";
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
        Division_LT: Record "BET FN Division";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // BEDAV USC 22.07.14..
        CurrPage.SetSelectionFilter(Division_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForDivision_FN(Division_LT));
        // ..BEDAV USC 22.07.14
    end;

    [Scope('OnPrem')]
    procedure SetSelection(var Division_PT: Record "BET FN Division")
    begin
        // BEDAV USC 22.07.14
        CurrPage.SetSelectionFilter(Division_PT);
    end;
}

