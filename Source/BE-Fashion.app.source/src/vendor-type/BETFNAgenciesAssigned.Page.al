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
                    ToolTip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field("Agency No."; Rec."Agency No.")
                {
                    ToolTip = 'Specifies the Agency No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agency Name"; Rec."Agency Name")
                {
                    ToolTip = 'Specifies the Agency Name.';
                }
                field(Default; Rec.Default)
                {
                    ToolTip = 'Specifies the default agency.';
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

