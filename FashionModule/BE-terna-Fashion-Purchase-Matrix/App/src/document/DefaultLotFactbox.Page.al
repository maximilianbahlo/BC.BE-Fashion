namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Inventory.Lot.Document;

page 5618872 "Default Lot Factbox"
{
    Caption = 'Default Lot Factbox';
    PageType = ListPart;
    Editable = false;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Default Lot Header";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Repeater)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Lot)
            {
                Caption = 'Show Default Lot';
                ToolTip = 'Show Default Lot.';
                RunObject = page "Default Lot Card";
                RunPageLink = "No." = field("No.");
                Image = LotInfo;
            }
        }
    }
}