namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

page 5618869 "Purchase Order Matrix Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Purchase Order Matrix Setup";
    Caption = 'Purchase Order Matrix Setup';
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Purch. Order Matrix Reset Type"; Rec."Purch. Order Matrix Reset Type")
                {
                }
                field("Store Distributions"; Rec."Store Distributions")
                {
                }
                field("Matrix Recording by Sliding"; Rec."Matrix Recording by Sliding")
                {
                }
            }
        }

        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ItemDistributionCreationTypes)
            {
                Caption = 'Item Distribution Creation Types';
                ApplicationArea = All;
                ToolTip = 'Open the Item Distribution Creation Types page.';
                Image = InsertAccount;
                RunObject = page "Item Distr. Creation Types";
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then
            Rec.Insert(false);
    end;
}