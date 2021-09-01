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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field("Agency No."; Rec."Agency No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agency No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agency Name"; Rec."Agency Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agency Name.';
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default agency.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079209; Links)
            {
                ApplicationArea = All;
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

