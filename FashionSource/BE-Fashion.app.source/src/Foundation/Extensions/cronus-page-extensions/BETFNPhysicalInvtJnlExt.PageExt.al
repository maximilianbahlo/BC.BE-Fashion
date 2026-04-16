/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407722 "BET FN Physical Invt Jnl Ext" extends "Phys. Inventory Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Serial No."; Rec."Serial No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Serial No.';
            }
            field("BET FN Lot No."; Rec."Lot No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot No.';
            }
        }

        addafter("Gen. Bus. Posting Group")
        {
            field("BET FN Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Posting Group.';
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(CalculateInventory)
        {
            action("BET FN CalcBinInventory")
            {
                ApplicationArea = All;
                Caption = 'Calculate Inventory - mandatory bins  directed put-away';
                ToolTip = 'Calculate Inventory';
                Image = CalculateBinReplenishment;
                Scope = Repeater;
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;

                trigger OnAction()
                var
                    WHSPostMgt_LC: Codeunit "BET FN Whse Posting Mgt";
                begin
                    Clear(WHSPostMgt_LC);
                    //WHSPostMgt_LC.FillInvJournalLineFromAdjBins(Rec);
                end;
            }
        }

        addafter(CalculateCountingPeriod)
        {
            action("BET FN Record Physical Inventory")
            {
                ApplicationArea = All;
                Caption = 'Record Phys. Inventory';
                ToolTip = 'Record Phys. Inventory';
                Image = PhysicalInventoryLedger;
                Visible = false;

                trigger OnAction()
                var
                    PhysInvRecordingScanform_LP: Page "BET FN Phys Invt Rcdg Barc";
                begin
                    PhysInvRecordingScanform_LP.SetFormParameters(Rec."Journal Template Name", Rec."Journal Batch Name", true, '', 0, false, '', false);
                    PhysInvRecordingScanform_LP.Run();
                end;
            }
        }

        addafter(Print)
        {
            action("BET FN Physical Inventory Difference List")
            {
                ApplicationArea = All;
                Caption = 'Phys. Inventory Diff. List';
                ToolTip = 'Shows the physical inventory difference list for the current journal.';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()
                var
                    PhysInventoryDiffList_LR: Report "BET FN Physical Invt Diff Lt";
                begin
                    PhysInventoryDiffList_LR.SetRec(Rec);
                    PhysInventoryDiffList_LR.RunModal();
                    Clear(PhysInventoryDiffList_LR);
                end;
            }
            action("BET FN Inventory List")
            {
                ApplicationArea = All;
                Caption = 'Inventory List';
                ToolTip = 'Inventory List';
                Ellipsis = true;
                Image = Print;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
                ObsoleteTag = '27.5';


                trigger OnAction()
                var
                    ItemJournalBatch_LT: Record "Item Journal Batch";
                begin
                    ItemJournalBatch_LT.SetFilter("Journal Template Name", Rec."Journal Template Name");
                    ItemJournalBatch_LT.SetFilter(Name, Rec."Journal Batch Name");
                    Report.RunModal(Report::"BET FN Physical Invt Lt FN", true, true, ItemJournalBatch_LT);
                end;
            }
            action("BET FN Inventory List Location Item Category")
            {
                ApplicationArea = All;
                Caption = 'Inventory List Location / Item Category';
                ToolTip = 'Inventory List Location / Item Category';
                Ellipsis = true;
                Image = Print;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
                ObsoleteTag = '27.5';

                trigger OnAction()
                var
                    PhysInvListLocItemCat_LR: Report "BET FN Phys Invt Loc Item Cat";
                begin
                    PhysInvListLocItemCat_LR.SetRec(Rec);
                    PhysInvListLocItemCat_LR.RunModal();
                    Clear(PhysInvListLocItemCat_LR);
                end;
            }
        }
        addlast(Category_Process)
        {
#pragma warning disable AL0432
            actionref("BET FN CalcBinInventory_Promoted"; "BET FN CalcBinInventory")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47924 - Not useful anymore since BC14';
                ObsoleteTag = '27.4';
                Visible = false;
            }
#pragma warning restore AL0432
            actionref("BET FN Physical Inventory Difference List_Promoted"; "BET FN Physical Inventory Difference List")
            {
            }
#pragma warning disable AL0432
            actionref("BET FN Inventory List_Promoted"; "BET FN Inventory List")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
                ObsoleteTag = '27.5';
                Visible = false;

            }
#pragma warning disable AL0432
            actionref("BET FN Inventory List Location Item Category_Promoted"; "BET FN Inventory List Location Item Category")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47994 Pending removal - not used anymore (will be removed in version 30.5)';
                ObsoleteTag = '27.5';
                Visible = false;
            }
        }
    }
}
