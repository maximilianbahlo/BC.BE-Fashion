page 5407792 "Agencies Assigned"
{
    // beterna FD 09.03.17  - #867 New object

    Caption = 'Agencies Assigned';
    PageType = List;
    SourceTable = "Agencies Assigned";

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
                field("Agency No."; "Agency No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agency Name"; "Agency Name")
                {
                }
                field(Default; Default)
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

