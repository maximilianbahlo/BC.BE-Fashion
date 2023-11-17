/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594080 "BET FN Inventory Val. List"
{
    // version FN,LB

    Caption = 'Inventory Valuation List';
    CardPageId = "BET FN Inventory Val.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Inventory Val. Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field(AgingType; Rec."Aging Type")
                {
                    ToolTip = 'Specifies the Aging Type.';
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(CreatedBy; Rec."Created by")
                {
                    ToolTip = 'Specifies the Created by.';
                }
                field(ReferenceSeason; Rec."Reference Season")
                {
                    ToolTip = 'Specifies the Reference Season.';
                }
                field(ReferenceDate; Rec."Reference Date")
                {
                    ToolTip = 'Specifies the Reference Date.';
                }
                field(PostedByDate; Rec."Posted by Date")
                {
                    ToolTip = 'Specifies the Posted by Date.';
                }
                field(JournalCreated; Rec."Journal Created")
                {
                    ToolTip = 'Specifies the Journal Created.';
                }
                field(RevaluationPosted; Rec."Revaluation Posted")
                {
                    ToolTip = 'Specifies the Revaluation Posted.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                }
                field(TotalDeprAmountExp; Rec."Total Depr. Amount (Exp.)")
                {
                    ToolTip = 'Specifies the Total Reduction Amount (Exp.).';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079216; Notes)
            {
            }
            systempart(Control5079217; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Inventory Valuation")
            {
                Caption = 'Inventory Valuation';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    ToolTip = 'Statistics';

                    trigger OnAction()
                    var
                        InventoryValBuffer_LP: Page "BET FN Inventory Val. Buffer";
                    begin
                        Clear(InventoryValBuffer_LP);
                        InventoryValBuffer_LP.SetSourceDoc(Rec);
                        InventoryValBuffer_LP.Run();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Statistics_Promoted; Statistics)
                {
                }
            }
        }
    }
}

