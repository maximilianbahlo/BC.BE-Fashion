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
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Compare Type"; Rec."Compare Type")
                {
                }
                field("Compare Code 1"; Rec."Compare Code 1")
                {
                }
                field("Description Calculation 1"; Rec."Description Calculation 1")
                {
                }
                field("Compare Code 2"; Rec."Compare Code 2")
                {
                }
                field("Description Calculation 2"; Rec."Description Calculation 2")
                {
                }
                field("Compare Code 3"; Rec."Compare Code 3")
                {
                }
                field("Description Calculation 3"; Rec."Description Calculation 3")
                {
                }
                field("Compare Code 4"; Rec."Compare Code 4")
                {
                }
                field("Description Calculation 4"; Rec."Description Calculation 4")
                {
                }
                field("Compare Code 5"; Rec."Compare Code 5")
                {
                }
                field("Description Calculation 5"; Rec."Description Calculation 5")
                {
                }
            }
            part(Control1140016; "BET FN Calculation Template Ln")
            {
                SubPageLink = Code = field(Code);
                SubPageView = sorting(Code, "Line No.");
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
    }
}

