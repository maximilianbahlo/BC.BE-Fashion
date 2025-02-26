/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
page 5407793 "BET FN Factories Assigned"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Factories Assigned';
    PageType = List;
    SourceTable = "BET FN Factories Assigned";
    Extensible = true;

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
                field("Factory No."; Rec."Factory No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                }
                field(Default; Rec.Default)
                {
                }
                field(Certified; Rec.Certified)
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

