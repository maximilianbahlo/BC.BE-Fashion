page 5232706 "Control Lines WWS"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    Caption = 'Control Lines WWS';
    Editable = false;
    PageType = List;
    SourceTable = "Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Company)
                {
                }
                field("S. Shpt. Shipped Not Invoiced"; "S. Shpt. Shipped Not Invoiced")
                {
                }
                field("P. Rcpt. Received Not Invoiced"; "P. Rcpt. Received Not Invoiced")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                Image = Recalculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CreateWWSControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "Control Line Company Setup";
            }
        }
    }

    trigger OnOpenPage()
    begin
        CreateWWSControlLines(Rec, true);
    end;
}

