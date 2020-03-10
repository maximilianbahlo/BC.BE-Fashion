page 5407793 "Factories Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    Caption = 'Factories Assigned';
    PageType = List;
    SourceTable = "Factories Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Vendor No."; "Vendor No.")
                {
                    Visible = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Visible = false;
                }
                field("Factory No."; "Factory No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Factory Name"; "Factory Name")
                {
                }
                field(Default; Default)
                {
                }
                field(Certified; Certified)
                {
                }
            }
        }
        area(factboxes)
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

