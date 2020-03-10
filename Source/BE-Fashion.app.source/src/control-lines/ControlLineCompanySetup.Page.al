page 5232704 "Control Line Company Setup"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU
    // #807 BE.Terna FL 20.03.17 Feld 15

    Caption = 'Controll Line Company Setup';
    PageType = List;
    SourceTable = "Control Line Company Setup";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Company Name"; "Company Name")
                {
                    Editable = false;
                }
                field("Show in EDI Control Center"; "Show in EDI Control Center")
                {
                }
                field("Show in IC Control Center"; "Show in IC Control Center")
                {
                }
                field("Show in Job Que Contol Center"; "Show in Job Que Contol Center")
                {
                }
                field("Show in WWS Control Center"; "Show in WWS Control Center")
                {
                }
                field("Show in POS Control Center"; "Show in POS Control Center")
                {
                }
                field("Show in FICO Control Center"; "Show in FICO Control Center")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        InitTable();
    end;
}

