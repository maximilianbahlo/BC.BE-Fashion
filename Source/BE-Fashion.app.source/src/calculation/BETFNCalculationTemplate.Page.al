/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138722 "BET FN Calculation Template"
{

    // SKe 24.087.2021 - #15228 changed page type to card.

    Caption = 'Calculation Template';
    PageType = Card;
    SourceTable = "BET FN Calculation Tmplt Hdr";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Compare Type"; Rec."Compare Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Type.';
                }
                field("Compare Code 1"; Rec."Compare Code 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Code 1.';

                    trigger OnValidate()
                    begin
                        CompareCode1OnAfterValidate();
                    end;
                }
                field("Description Calculation 1"; Rec."Description Calculation 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 1.';
                }
                field("Compare Code 2"; Rec."Compare Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Code 2.';

                    trigger OnValidate()
                    begin
                        CompareCode2OnAfterValidate();
                    end;
                }
                field("Description Calculation 2"; Rec."Description Calculation 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 2.';
                }
                field("Compare Code 3"; Rec."Compare Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Code 3.';

                    trigger OnValidate()
                    begin
                        CompareCode3OnAfterValidate();
                    end;
                }
                field("Description Calculation 3"; Rec."Description Calculation 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 3.';
                }
                field("Compare Code 4"; Rec."Compare Code 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Code 4.';

                    trigger OnValidate()
                    begin
                        CompareCode4OnAfterValidate();
                    end;
                }
                field("Description Calculation 4"; Rec."Description Calculation 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 4.';
                }
                field("Compare Code 5"; Rec."Compare Code 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Code 5.';

                    trigger OnValidate()
                    begin
                        CompareCode5OnAfterValidate();
                    end;
                }
                field("Description Calculation 5"; Rec."Description Calculation 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 5.';
                }
            }
            part(Control1140016; "BET FN Calculation Template Ln")
            {
                ApplicationArea = All;
                SubPageLink = Code = FIELD(Code);
                SubPageView = SORTING(Code, "Line No.");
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

    local procedure CompareCode1OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode2OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode3OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode4OnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure CompareCode5OnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

