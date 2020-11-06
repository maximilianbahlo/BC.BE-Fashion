/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407722 "Phys. Inventory Journal Ext" extends "Phys. Inventory Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
            field("Serial No."; "Serial No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Serial No.';
            }
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot No.';
            }
        }
    }

    actions
    {
        addafter(CalculateInventory)
        {
            action(CalcBinInventory)
            {
                ApplicationArea = All;
                Caption = '&Lagerbestand berechnen - Stellplatzgeführt & gesteuerte Einlagerung';
                Tooltip = 'Calculate Inventory';
                Image = CalculateBinReplenishment;
                Promoted = true;
                PromotedCategory = Process;
                Scope = Repeater;

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "WHS Post Mgt.";
                begin
                    Clear(WHSPostMgt_LC);
                    WHSPostMgt_LC.FillInvJournalLineFromAdjBins(Rec);
                end;
            }
        }

        addafter(CalculateCountingPeriod)
        {
            action("Record Phys. Inventory")
            {
                ApplicationArea = All;
                Caption = 'Record Phys. Inventory';
                Tooltip = 'Record Phys. Inventory';
                Image = PhysicalInventoryLedger;
                Visible = false;

                trigger OnAction()
                var
                    PhysInvRecordingScanform_LP: Page "Phys. Inv. Recording Barcode";
                begin
                    PhysInvRecordingScanform_LP.SetFormParameters("Journal Template Name", "Journal Batch Name", true, '', 0, false, '', false);
                    PhysInvRecordingScanform_LP.Run();
                end;
            }
        }

        addafter(Print)
        {
            action("Phys. Inventory Diff. List")
            {
                ApplicationArea = All;
                Caption = 'Phys. Inventory Diff. List';
                Tooltip = 'Phys. Inventory Diff. List';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PhysInventoryDiffList_LR: Report "Phys. Inventory Diff. List";
                begin
                    PhysInventoryDiffList_LR.SetRec(Rec);
                    PhysInventoryDiffList_LR.RunModal();
                    Clear(PhysInventoryDiffList_LR);
                end;
            }
            action("Inventory List")
            {
                ApplicationArea = All;
                Caption = 'Inventory List';
                Tooltip = 'Inventory List';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemJournalBatch_LT: Record "Item Journal Batch";
                begin
                    ItemJournalBatch_LT.SetFilter("Journal Template Name", "Journal Template Name");
                    ItemJournalBatch_LT.SetFilter(Name, "Journal Batch Name");
                    Report.RunModal(Report::"Phys. Inventory List Fashion", true, true, ItemJournalBatch_LT);
                end;
            }
            action("Inventory List Location / Item Category")
            {
                ApplicationArea = All;
                Caption = 'Inventory List Location / Item Category';
                Tooltip = 'Inventory List Location / Item Category';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PhysInvListLocItemCat_LR: Report "Phys. Inv. List Loc./Item Cat.";
                begin
                    PhysInvListLocItemCat_LR.SetRec(Rec);
                    PhysInvListLocItemCat_LR.RunModal();
                    Clear(PhysInvListLocItemCat_LR);
                end;
            }
        }
    }
}
