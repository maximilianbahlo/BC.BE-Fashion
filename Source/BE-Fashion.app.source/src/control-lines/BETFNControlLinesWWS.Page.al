/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232706 "BET FN Control Lines WWS"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU

    ApplicationArea = All;
    Caption = 'Control Lines WWS';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("S. Shpt. Shipped Not Invoiced"; Rec."S. Shpt. Shipped Not Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Shipments that are shipped and not invoiced.';
                }
                field("P. Rcpt. Received Not Invoiced"; Rec."P. Rcpt. Received Not Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Receipts that are received and not invoiced.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update View")
            {
                ApplicationArea = All;
                Caption = 'Update View';
                Tooltip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateWWSControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(navigation)
        {
            action("Controll Line Company Setup")
            {
                ApplicationArea = All;
                Caption = 'Controll Line Company Setup';
                Tooltip = 'Controll Line Company Setup';
                Image = SetupLines;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.CreateWWSControlLines(Rec, true);
    end;
}

