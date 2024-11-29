/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
page 5407792 "BET FN Agencies Assigned"
{
    // beterna FD 09.03.17  - #867 New object
    // SKe 01.09.2021 - #14891 refactoring vendor type.
    Caption = 'Agencies Assigned';
    PageType = List;
    SourceTable = "BET FN Agencies Assigned";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Vendor No."; Rec."Vendor No.")
                {
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Visible = false;
                }
                field("Agency No."; Rec."Agency No.")
                {
                }
                field("Agency Name"; Rec."Agency Name")
                {
                }
                field(Default; Rec.Default)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Notes)
            {
            }
            systempart(Control5079209; Links)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

