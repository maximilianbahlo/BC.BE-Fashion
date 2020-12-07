/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138678 "BET FN Calculation BOM Subpage"
{
    // beterna CLI 09.12.2018 Feld "Product Group" im Zuge Upgrade BC 130 CU1 gelöscht

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Calcu BOM";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Component No."; "Component No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field(Currency; Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrencyOnAfterValidate();
                    end;
                }
                field("Currency Factor"; "Currency Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor.';
                    BlankZero = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrencyFactorOnAfterValidate();
                    end;
                }
                field("Using 1"; "Using 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 1.';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        Using1OnAfterValidate();
                    end;
                }
                field("Price 1"; "Price 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 1.';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        Price1OnAfterValidate();
                    end;
                }
                field("Amount 1"; "Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 1.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 1"; "Amount (LCY) 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 1.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Using 2"; "Using 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 2.';
                    BlankZero = true;
                }
                field("Price 2"; "Price 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 2.';
                    BlankZero = true;
                }
                field("Amount 2"; "Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 2.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 2"; "Amount (LCY) 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 2.';
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Using 3"; "Using 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 3.';
                    BlankZero = true;
                }
                field("Price 3"; "Price 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 3.';
                    BlankZero = true;
                }
                field("Amount 3"; "Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 3.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 3"; "Amount (LCY) 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 3.';
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
            }
        }
    }

    actions
    {
    }

    local procedure CurrencyOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CurrencyFactorOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Using1OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure Price1OnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

