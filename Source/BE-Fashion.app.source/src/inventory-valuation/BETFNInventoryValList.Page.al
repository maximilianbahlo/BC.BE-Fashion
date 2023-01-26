/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594080 "BET FN Inventory Val. List"
{
    // version FN,LB

    Caption = 'Inventory Valuation List';
    CardPageID = "BET FN Inventory Val.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Inventory Val. Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                }
                field(AgingType; Rec."Aging Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Aging Type.';
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(CreatedBy; Rec."Created by")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by.';
                }
                field(ReferenceSeason; Rec."Reference Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reference Season.';
                }
                field(ReferenceDate; Rec."Reference Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reference Date.';
                }
                field(PostedByDate; Rec."Posted by Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Posted by Date.';
                }
                field(JournalCreated; Rec."Journal Created")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Journal Created.';
                }
                field(RevaluationPosted; Rec."Revaluation Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Revaluation Posted.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Inventory.';
                }
                field(TotalDeprAmountExp; Rec."Total Depr. Amount (Exp.)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Reduction Amount (Exp.).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079216; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079217; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Inventory Valuation")
            {
                Caption = 'Inventory Valuation';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    ApplicationArea = All;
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

