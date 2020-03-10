pageextension 5407722 "Phys. Inventory Journal Ext" extends "Phys. Inventory Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
            field("Serial No."; "Serial No.")
            {
            }
            field("Lot No."; "Lot No.")
            {
            }
        }
    }

    actions
    {
        addafter(CalculateInventory)
        {
            action(CalcBinInventory)
            {
                Caption = '&Lagerbestand berechnen - Stellplatzgeführt & gesteuerte Einlagerung';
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
                Caption = 'Record Phys. Inventory';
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
                Caption = 'Phys. Inventory Diff. List';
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
                Caption = 'Inventory List';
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
                Caption = 'Inventory List Location / Item Category';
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
