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
                field("Season To Compare"; Rec."Season To Compare")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season To Compare.';
                }
                field("Season Type"; Rec."Season Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Type.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Reduction %"; Rec."Reduction %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction %.';
                    Description = 'obsolete';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Redesign - replaced by field Aging Sequence';
                }
                #region [inventory-valuation]
                field(AgingSequence; Rec."Aging Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Aging Sequence.';
                }
                #endregion [inventory-valuation]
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
    }

    trigger OnOpenPage()
    begin
        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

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
}

