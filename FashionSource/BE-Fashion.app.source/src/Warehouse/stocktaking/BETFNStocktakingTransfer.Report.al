/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079354 "BET FN Stocktaking Transfer"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Stocktaking Transfer';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Stock Shlf Prot Ent" = r,
                      tabledata "BET FN Stock Shlf Prot Hdr" = rm,
                      tabledata "Item Journal Batch" = r,
                      tabledata "Item Journal Line" = r;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(JournalTemplateName; JournalTemplateName_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Journal Template Name';
                        TableRelation = "Item Journal Template".Name where(Type = const("Phys. Inventory"));
                        ToolTip = 'Specifies the Journal Template Name.';
                    }
                    field(JournalBatchName; JournalBatchName_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Journal Batch Name';
                        ToolTip = 'Specifies the Journal Batch Name.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            ItemJournalBatch_GT.Reset();
                            ItemJournalBatch_GT.SetRange("Journal Template Name", JournalTemplateName_G);
                            if Page.RunModal(0, ItemJournalBatch_GT) = Action::LookupOK then
                                JournalBatchName_G := ItemJournalBatch_GT.Name;

                            ValidateJournalBatchName();
                        end;

                        trigger OnValidate()
                        begin
                            ValidateJournalBatchName();
                        end;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        TransferProtocolIntoJournal();
    end;

    var
        ItemJournalBatch_GT: Record "Item Journal Batch";
        JournalBatchName_G: Code[10];
        JournalTemplateName_G: Code[10];
        ProtocolNo_G: Code[20];

    procedure TransferProtocolIntoJournal()
    var
        StocktShelfProtocolEntry_LT: Record "BET FN Stock Shlf Prot Ent";
        StocktShelfProtocolHeader_LT: Record "BET FN Stock Shlf Prot Hdr";
        ItemJournalLine_LT: Record "Item Journal Line";
        PhysInvRecordingMgt_LC: Codeunit "BET FN Physical Invt Rcdg Mgt";
        Barcode_L: Code[20];
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
    begin
        ValidateJournalBatchName();

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", JournalTemplateName_G);
        ItemJournalLine_LT.SetRange("Journal Batch Name", JournalBatchName_G);
        ItemJournalLine_LT.SetRange("Phys. Inventory", true);
        if not ItemJournalLine_LT.FindFirst() then begin
            ItemJournalLine_LT.Init();
            ItemJournalLine_LT."Journal Template Name" := JournalTemplateName_G;
            ItemJournalLine_LT."Journal Batch Name" := JournalBatchName_G;
            ItemJournalLine_LT."Document No." := Format(WorkDate(), 6, '<Closing><Year><Month,2><Day,2>');
            ItemJournalLine_LT."Posting Date" := WorkDate();
        end;

        StocktShelfProtocolEntry_LT.Reset();
        StocktShelfProtocolEntry_LT.SetRange("Document No.", ProtocolNo_G);
        if StocktShelfProtocolEntry_LT.Find('-') then begin
            Count_L := StocktShelfProtocolEntry_LT.Count();
            Dialog_L.Open('@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            repeat
                case true of
                    StocktShelfProtocolEntry_LT."Serial No." <> '':
                        Barcode_L := StocktShelfProtocolEntry_LT."Serial No.";
                    StocktShelfProtocolEntry_LT."Lot No." <> '':
                        Barcode_L := StocktShelfProtocolEntry_LT."Lot No.";
                    StocktShelfProtocolEntry_LT."GTIN Code" <> '':
                        Barcode_L := CopyStr(StocktShelfProtocolEntry_LT."GTIN Code", 1, MaxStrLen(Barcode_L));
                    StocktShelfProtocolEntry_LT."Unknown Barcode" <> '':
                        Barcode_L := StocktShelfProtocolEntry_LT."Unknown Barcode";
                end;
                ItemJournalLine_LT."Location Code" := StocktShelfProtocolEntry_LT."Location Code";
                PhysInvRecordingMgt_LC.RecordIntoItemJournalLine(ItemJournalLine_LT, CopyStr(Barcode_L, 1, 18), StocktShelfProtocolEntry_LT.Quantity);
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until StocktShelfProtocolEntry_LT.Next() = 0;
        end;

        StocktShelfProtocolHeader_LT.Get(ProtocolNo_G);
        StocktShelfProtocolHeader_LT.Transferred := true;
        StocktShelfProtocolHeader_LT."Journal Template Name" := JournalTemplateName_G;
        StocktShelfProtocolHeader_LT."Journal Batch Name" := JournalBatchName_G;
        StocktShelfProtocolHeader_LT.Modify();
    end;

    procedure ValidateJournalBatchName()
    begin
        ItemJournalBatch_GT.Reset();
        ItemJournalBatch_GT.SetRange("Journal Template Name", JournalTemplateName_G);
        ItemJournalBatch_GT.SetRange(Name, JournalBatchName_G);
        ItemJournalBatch_GT.FindFirst();
    end;

    procedure SetReportParameters(ProtocolNo_P: Code[20])
    begin
        ProtocolNo_G := ProtocolNo_P;
    end;
}

