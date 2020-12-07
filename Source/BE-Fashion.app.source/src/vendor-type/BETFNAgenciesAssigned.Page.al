/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
page 5407792 "BET FN Agencies Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Agencies Assigned';
    PageType = List;
    SourceTable = "BET FN Agencies Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field("Agency No."; "Agency No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agency No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agency Name"; "Agency Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agency Name.';
                }
                field(Default; Default)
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

