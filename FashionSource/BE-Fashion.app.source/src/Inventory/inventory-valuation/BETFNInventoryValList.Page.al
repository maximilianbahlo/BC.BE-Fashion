/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594080 "BET FN Inventory Val. List"
{
    AccessByPermission = tabledata "BET FN Inventory Val. Header" = r;
    Caption = 'Inventory Valuation List';
    CardPageId = "BET FN Inventory Val.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Inventory Val. Header";
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(AgingType; Rec."Aging Type")
                {
                }
                field(CreationDate; Rec."Creation Date")
                {
                }
                field(CreatedBy; Rec."Created by")
                {
                }
                field(ReferenceSeason; Rec."Reference Season")
                {
                }
                field(ReferenceDate; Rec."Reference Date")
                {
                }
                field(PostedByDate; Rec."Posted by Date")
                {
                }
                field(JournalCreated; Rec."Journal Created")
                {
                }
                field(RevaluationPosted; Rec."Revaluation Posted")
                {
                }
                field(Inventory; Rec.Inventory)
                {
                }
                field(TotalDeprAmountExp; Rec."Total Depr. Amount (Exp.)")
                {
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

