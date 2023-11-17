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
                field("Factory No."; Rec."Factory No.")
                {
                    ToolTip = 'Specifies the Factory No.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ToolTip = 'Specifies the Factory Name.';
                }
                field(Default; Rec.Default)
                {
                    ToolTip = 'Specifies default factory.';
                }
                field(Certified; Rec.Certified)
                {
                    ToolTip = 'Specifies if the factory is certified.';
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

