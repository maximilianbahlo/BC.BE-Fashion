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
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Component No."; Rec."Component No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency.';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrencyOnAfterValidate();
                    end;
                }
                field("Currency Factor"; Rec."Currency Factor")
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
                field("Using 1"; Rec."Using 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 1.';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        Using1OnAfterValidate();
                    end;
                }
                field("Price 1"; Rec."Price 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 1.';
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        Price1OnAfterValidate();
                    end;
                }
                field("Amount 1"; Rec."Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 1.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 1"; Rec."Amount (LCY) 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 1.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Using 2"; Rec."Using 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 2.';
                    BlankZero = true;
                }
                field("Price 2"; Rec."Price 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 2.';
                    BlankZero = true;
                }
                field("Amount 2"; Rec."Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 2.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 2"; Rec."Amount (LCY) 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 2.';
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Using 3"; Rec."Using 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Using 3.';
                    BlankZero = true;
                }
                field("Price 3"; Rec."Price 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price 3.';
                    BlankZero = true;
                }
                field("Amount 3"; Rec."Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount 3.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field("Amount (LCY) 3"; Rec."Amount (LCY) 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) 3.';
                    BlankZero = true;
                    Style = Strong;
                    StyleExpr = true;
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

