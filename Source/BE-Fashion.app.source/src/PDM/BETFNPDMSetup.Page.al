/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
page 5138670 "BET FN PDM Setup"
{

    ApplicationArea = All;
    Caption = 'PDM Setup';
    PageType = Card;
    SourceTable = "BET FN PDM Setup";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sample Location"; Rec."Sample Location")
                {
                }
                field("Transfer Location Code"; Rec."Transfer Location Code")
                {
                }
                field("Use Style Card"; Rec."Use Style Card")
                {
                    Visible = false;
                }
                field("Default Item Procedure"; Rec."Default Item Procedure")
                {
                }
                field("Washing Labels Font"; Rec."Washing Labels Font")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Font is not used anymore to show the washing label symbols.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field("Show Details Page"; Rec."Show Details Page")
                {
                }
                field("Admeas. Scale Tolerance Factor"; Rec."Admeas. Scale Tolerance Factor")
                {
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field(Calculations; Rec.Calculations)
                {
                }
                field("Sample Orders"; Rec."Sample Orders")
                {
                }
                field(Collections; Rec.Collections)
                {
                }
                field("Production BOM Template"; Rec."Production BOM Template")
                {
                }
                field(Ingredients; Rec.Ingredients)
                {
                }
                field("Admeasurement Scale Nos."; Rec."Admeasurement Scale Nos.")
                {
                }
                field("Prod. Admeasurement Scale Nos."; Rec."Prod. Admeasurement Scale Nos.")
                {
                }
            }
            group(Path)
            {
                Caption = 'Path';
                group(Photos)
                {
                    Caption = 'Photos';
                    field("Photo Path"; Rec."Photo Path")
                    {
                    }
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
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}