/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
page 5407793 "BET FN Factories Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Factories Assigned';
    PageType = List;
    SourceTable = "BET FN Factories Assigned";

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
                field("Factory No."; Rec."Factory No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Factory No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Factory Name.';
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies default factory.';
                }
                field(Certified; Rec.Certified)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the factory is certified.';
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

