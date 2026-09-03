/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5407530 "BET FN Physical Inventory Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Physical Inventory Mgt" = rmd,
        tabledata "BET FN Physical Invt D Arch" = ri,
        tabledata "Item Journal Batch" = rd,
        tabledata "Item Journal Line" = rm,
        tabledata "Item Reference" = r,
        tabledata "Location" = r,
        tabledata "Phys. Invt. Comment Line" = d,
        tabledata "Phys. Invt. Order Header" = rmid,
        tabledata "Phys. Invt. Order Line" = rid,
        tabledata "Phys. Invt. Record Header" = rimd,
        tabledata "Phys. Invt. Record Line" = rim,
        tabledata "Pstd. Phys. Invt. Order Hdr" = r,
        tabledata "Pstd. Phys. Invt. Record Hdr" = r,
        tabledata "Purch. Rcpt. Line" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        CalcQtyExpected: Boolean;
        CalledByScheduler_G: Boolean;
        HideDialog_G: Boolean;
        DifferenceDocumentLineAndDocumentNoErr: Label '%1 in Document Line differs from %1 in Document Header', Comment = '%1';
        ErrorInLinesErr: Label 'Error in lines.', MaxLength = 250;
        ToBeClarifiedErr: Label 'Zu klären';
        FileHasAlreadyBeenImportedErr: Label 'The file has already been imported. (Phys. Invt. document no. : %1, Phys. Invt. Recording no.: %2).', Comment = '%1 %2';
        OpenFileFailedErr: Label 'Open File failed';

    [Obsolete('#49100: Obsolete - no longer needed', '28.1')]
    procedure CreateJournalLine(var PhysInventoryMgtLine_PT: Record "BET FN Physical Inventory Mgt"; CreateSinglePhysInventory_P: Boolean)
    // var
    //     PhysInventoryMgtLine_LT: Record "Phys. Inventory Management";
    //     Text001_L: Label 'Es gibt nichts zu errichten.';
    //     ItemJournalBatch_LT: Record "Item Journal Batch";
    //     ItemJournalTemplate_LT: Record "Item Journal Template";
    //     ItemJnlLine_LTT: Record "Item Journal Line" temporary;
    //     ItemJnlLine_LT: Record "Item Journal Line";
    //     Item_LT: Record Item;
    //     FashionSetup_LT: Record "Fashion Setup";
    //     NoSeries: Codeunit "No. Series";
    //     CalcInventory_LR: Report "Calculate Inventory";
    //     Text002_L: Label 'Inventur %1 am %2';
    //     BatchName_L: Code[10];
    //     NoSeries_L: Code[10];
    //     DocumentNo_L: Code[10];
    //     PhysInventoryDate_L: Date;
    //     Text003_L: Label 'Bestandsabgleich in %1 am %2';
    //     PartialPhysInventory_L: Boolean;
    //     Created_L: Boolean;
    //     Text004_L: Label 'Es ist bereits eine Inventur für Lagerort %1 errichtet. (%2 %3, %4 %5, %6 %7)\\';
    //     PostingDatePhysInvCreated_L: Text[30];
    //     BatchNamePhysInvCreated_L: Code[10];
    //     Text005_L: Label 'Weitere Inventuren können erst nach Abschluss dieser Inventur errichtet werden.';
    begin
        Error(ToBeClarifiedErr);
        /*
        PhysInventoryMgtLine_LT.Reset();
        PhysInventoryMgtLine_LT.COPYFILTERS(PhysInventoryMgtLine_PT);
        if CreateSinglePhysInventory_P then begin
          PhysInventoryMgtLine_LT.Get(PhysInventoryMgtLine_PT."Location Code",
                                      PhysInventoryMgtLine_PT."Phys. Inventory Date",
                                      PhysInventoryMgtLine_PT."Phys. Inventory Date Precision",
                                      PhysInventoryMgtLine_PT."Phys. Inventory Type");
          PhysInventoryMgtLine_LT.SetRecFilter();
        end;
        PhysInventoryMgtLine_LT.SetRange("Phys. Inventory Date Confirmed",true);
        PhysInventoryMgtLine_LT.SetRange("Journal Created",false);
        if PhysInventoryMgtLine_LT.FindSet(true,false) then begin
          repeat
            Clear(Created_L);
            Created_L := TestPhysInventoryCreated(PhysInventoryMgtLine_LT,BatchNamePhysInvCreated_L,PostingDatePhysInvCreated_L);
            if not Created_L then begin
              FashionSetup_LT.Get();
              FashionSetup_LT.TestField("Phys. Inventory Nos.");
              FashionSetup_LT.TestField("Inventory Adjustment Nos.");
              FashionSetup_LT.TestField("Phys. Inventory Doc. Nos.");
              Clear(BatchName_L);
              Clear(PartialPhysInventory_L);
              Clear(DocumentNo_L);
              Clear(NoSeries_L);
              if PhysInventoryMgtLine_LT."Document No." = '' then begin
                NoSeries.AreRelated(FashionSetup_LT."Phys. Inventory Doc. Nos.", '');
              end else
                DocumentNo_L := PhysInventoryMgtLine_PT."Document No.";
        
              if (PhysInventoryMgtLine_PT."Phys. Inventory Type" =
                  PhysInventoryMgtLine_PT."Phys. Inventory Type"::"Inventory Adjustment") AND
                 ((PhysInventoryMgtLine_LT."Brand Filter" <> '') OR
                 (PhysInventoryMgtLine_LT."Purchasing Area Filter" <> '') OR
                 (PhysInventoryMgtLine_LT."Purchasing Group Filter" <> '') OR
                 {!!(PhysInventoryMgtLine_LT."Dispo Area Filter" <> '') OR
                 (PhysInventoryMgtLine_LT."Dispo Group Filter" <> '') OR}
                 (PhysInventoryMgtLine_LT."Item Filter" <> ''))
              then begin
                PartialPhysInventory_L := true;
                BatchName_L := NoSeries.GetNextNo(FashionSetup_LT."Inventory Adjustment Nos.",0D,false);
              end else
                BatchName_L := NoSeries.GetNextNo(FashionSetup_LT."Phys. Inventory Nos.",0D,false);
        
              ItemJournalTemplate_LT.Get(PhysInventoryMgtLine_LT."Journal Template Name");
              if not ItemJournalBatch_LT.Get(PhysInventoryMgtLine_LT."Journal Template Name",BatchName_L) then begin
                ItemJournalBatch_LT.Init();
                ItemJournalBatch_LT."Journal Template Name" := PhysInventoryMgtLine_LT."Journal Template Name";
                Clear(BatchName_L);
                Clear(NoSeries_L);
                if PartialPhysInventory_L then begin
                  NoSeries.AreRelated(FashionSetup_LT."Inventory Adjustment Nos.", '');
                end else
                  NoSeries.AreRelated(FashionSetup_LT."Phys. Inventory Nos.", '');
                ItemJournalBatch_LT.Name := BatchName_L;
                ItemJournalBatch_LT.Insert(true);
        
                if PartialPhysInventory_L then begin
                  ItemJournalBatch_LT.Description := StrSubstNo(Text003_L,PhysInventoryMgtLine_LT."Location Code",
                                                                PhysInventoryMgtLine_LT."Phys. Inventory Date");
                end else
                  ItemJournalBatch_LT.Description := StrSubstNo(Text002_L,PhysInventoryMgtLine_LT."Location Code",
                                                                PhysInventoryMgtLine_LT."Phys. Inventory Date");
                ItemJournalBatch_LT."No. Series" := '';
                ItemJournalBatch_LT."Template Type" := ItemJournalBatch_LT."Template Type"::"Phys. Inventory";
                ItemJournalBatch_LT.Modify();
              end;
        
              ItemJnlLine_LTT.Reset();
              ItemJnlLine_LTT.SetRange("Journal Template Name",ItemJournalBatch_LT."Journal Template Name");
              ItemJnlLine_LTT.SetRange("Journal Batch Name",ItemJournalBatch_LT.Name);
              if not ItemJnlLine_LTT.FindFirst() then begin
                ItemJnlLine_LTT.Init();
                ItemJnlLine_LTT."Journal Template Name" := ItemJournalBatch_LT."Journal Template Name";
                ItemJnlLine_LTT."Journal Batch Name" := ItemJournalBatch_LT.Name;
                ItemJnlLine_LTT.Insert();
              end;
        
              Commit();
              Clear(CalcInventory_LR);
              Clear(PhysInventoryDate_L);
              Item_LT.Reset();
              if PartialPhysInventory_L then begin
                if PhysInventoryMgtLine_LT."Brand Filter" <> '' then begin
                  Item_LT.SetCurrentKey(Brand);
                  Item_LT.SetFilter(Brand,PhysInventoryMgtLine_LT."Brand Filter");
                end;
        
                if PhysInventoryMgtLine_LT."Purchasing Area Filter" <> '' then
                  Item_LT.SetFilter(FDim1,PhysInventoryMgtLine_LT."Purchasing Area Filter");
        
                if PhysInventoryMgtLine_LT."Purchasing Group Filter" <> '' then
                  Item_LT.SetFilter(FDim2,PhysInventoryMgtLine_LT."Purchasing Group Filter");
        
                //!!
                {if PhysInventoryMgtLine_LT."Dispo Area Filter" <> '' then
                  Item_LT.SetFilter(FDim3,PhysInventoryMgtLine_LT."Dispo Area Filter");
        
                if PhysInventoryMgtLine_LT."Dispo Group Filter" <> '' then
                  Item_LT.SetFilter(FDim4,PhysInventoryMgtLine_LT."Dispo Group Filter");
                }
        
                if PhysInventoryMgtLine_LT."Item Filter" <> '' then
                  Item_LT.SetFilter("No.",PhysInventoryMgtLine_LT."Item Filter");
              end;
              Item_LT.SetFilter("Location Filter",PhysInventoryMgtLine_LT."Location Code");
              case PhysInventoryMgtLine_LT."Phys. Inventory Date Precision" of
                PhysInventoryMgtLine_LT."Phys. Inventory Date Precision"::Morning:
                  PhysInventoryDate_L := PhysInventoryMgtLine_LT."Phys. Inventory Date" - 1;
                else
                  PhysInventoryDate_L := PhysInventoryMgtLine_LT."Phys. Inventory Date";
              end;
              Item_LT.SetFilter("Date Filter",'..%1',PhysInventoryDate_L);
              CalcInventory_LR.SetItemJnlLine(ItemJnlLine_LTT);
              CalcInventory_LR.InitializeRequest(PhysInventoryDate_L,
                                                 DocumentNo_L,
                                                 false);
              CalcInventory_LR.SetTableView(Item_LT);
              CalcInventory_LR.USEREQUESTPAGE(false);
              CalcInventory_LR.RunModal();
        
              ItemJnlLine_LT.Reset();
              ItemJnlLine_LT.SetRange("Journal Template Name",ItemJournalBatch_LT."Journal Template Name");
              ItemJnlLine_LT.SetRange("Journal Batch Name",ItemJournalBatch_LT.Name);
              if not ItemJnlLine_LT.IsEmpty() then begin
                PhysInventoryMgtLine_LT."Journal Batch Name" := BatchName_L;
                PhysInventoryMgtLine_LT."Journal Created" := true;
                PhysInventoryMgtLine_LT."No. Series" := NoSeries_L;
                if PhysInventoryMgtLine_LT."Document No." = '' then begin
                  PhysInventoryMgtLine_LT."Document No." := DocumentNo_L;
                  PhysInventoryMgtLine_LT."Document No. Series" := FashionSetup_LT."Phys. Inventory Doc. Nos.";
                end;
                PhysInventoryMgtLine_LT.Modify();
              end;
            end else begin
              if CreateSinglePhysInventory_P then
                Message(StrSubstNo(Text004_L,PhysInventoryMgtLine_LT."Location Code",
                                             PhysInventoryMgtLine_LT.FieldCaption("Journal Template Name"),
                                             PhysInventoryMgtLine_LT."Journal Template Name",
                                             PhysInventoryMgtLine_LT.FieldCaption("Journal Batch Name"),
                                             BatchNamePhysInvCreated_L,
                                             PhysInventoryMgtLine_LT.FieldCaption("Phys. Inventory Date"),
                                             PostingDatePhysInvCreated_L) + Text005_L);
            end;
          until PhysInventoryMgtLine_LT.Next() = 0;
        end else begin
          Message(Text001_L);
          exit;
        end;
        */

    end;

    [Obsolete('#49100: Obsolete - no longer needed', '28.1')]
    procedure CreatePhysInvTransit(var PhysInventoryMgtLine_PT: Record "BET FN Physical Inventory Mgt")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PhysInventoryMgtLine_LT: Record "BET FN Physical Inventory Mgt";
        TransferRoute_LT: Record "Transfer Route";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Central Warehouse Retail" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Central Warehouse Retail"));

        if TransferRoute_LT.Get(FashionSetup_LT."Central Warehouse Retail", PhysInventoryMgtLine_PT."Location Code") and
           (TransferRoute_LT."In-Transit Code" <> '') then begin
            PhysInventoryMgtLine_LT.Reset();
            if not PhysInventoryMgtLine_LT.Get(TransferRoute_LT."In-Transit Code",
                                               PhysInventoryMgtLine_PT."Phys. Inventory Date",
                                               PhysInventoryMgtLine_PT."Phys. Inventory Date Precision",
                                               PhysInventoryMgtLine_PT."Phys. Inventory Type")
            then begin
                PhysInventoryMgtLine_LT.Init();
                PhysInventoryMgtLine_LT.Validate("Location Code", TransferRoute_LT."In-Transit Code");
                PhysInventoryMgtLine_LT."Phys. Inventory Date" := PhysInventoryMgtLine_PT."Phys. Inventory Date";
                PhysInventoryMgtLine_LT."Phys. Inventory Date Precision" := PhysInventoryMgtLine_PT."Phys. Inventory Date Precision";
                PhysInventoryMgtLine_LT."Phys. Inventory Type" := PhysInventoryMgtLine_PT."Phys. Inventory Type"::"Phys. Inventory";
                PhysInventoryMgtLine_LT.Insert(true);

                PhysInventoryMgtLine_LT."Phys. Inventory Date Confirmed" := true;
                PhysInventoryMgtLine_LT.Modify();
            end;
        end;
    end;

    procedure TestPhysInventoryCreated(var PhysInventoryMgtLine_PT: Record "BET FN Physical Inventory Mgt"; var JnlBatchName_P: Code[10]; var PostingDate_P: Text[30]): Boolean
    var
        PhysInventoryMgt_LT: Record "BET FN Physical Inventory Mgt";
        ItemJnlLine_LT: Record "Item Journal Line";
    begin
        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetCurrentKey("Journal Template Name", "Journal Batch Name", "Location Code");
        ItemJnlLine_LT.SetRange("Journal Template Name", PhysInventoryMgtLine_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Location Code", PhysInventoryMgtLine_PT."Location Code");
        if ItemJnlLine_LT.FindFirst() then begin
            Clear(JnlBatchName_P);
            Clear(PostingDate_P);

            JnlBatchName_P := ItemJnlLine_LT."Journal Batch Name";

            PhysInventoryMgt_LT.Reset();
            PhysInventoryMgt_LT.SetCurrentKey("Journal Template Name", "Journal Batch Name", "Document No.", "Location Code");
            PhysInventoryMgt_LT.SetRange("Journal Template Name", ItemJnlLine_LT."Journal Template Name");
            PhysInventoryMgt_LT.SetRange("Journal Batch Name", ItemJnlLine_LT."Journal Batch Name");
            PhysInventoryMgt_LT.SetRange("Document No.", ItemJnlLine_LT."Document No.");
            PhysInventoryMgt_LT.SetRange("Location Code", PhysInventoryMgtLine_PT."Location Code");
            if PhysInventoryMgt_LT.FindFirst() then
                case PhysInventoryMgt_LT."Phys. Inventory Date Precision" of
                    PhysInventoryMgt_LT."Phys. Inventory Date Precision"::Morning:
                        PostingDate_P := Format(PhysInventoryMgt_LT."Phys. Inventory Date") + 'M';
                    PhysInventoryMgt_LT."Phys. Inventory Date Precision"::Evening:
                        PostingDate_P := Format(PhysInventoryMgt_LT."Phys. Inventory Date") + 'A';
                    else
                        PostingDate_P := Format(PhysInventoryMgt_LT."Phys. Inventory Date");
                end
            else
                PostingDate_P := Format(ItemJnlLine_LT."Posting Date");
            exit(true);
        end;
    end;

    procedure ArchivePhysInventoryDate(var PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt")
    var
        PhysInventoryDateArchive_LT: Record "BET FN Physical Invt D Arch";
        NextEntryNo_L: Integer;
    begin
        PhysInventoryDateArchive_LT.Reset();

        PhysInventoryDateArchive_LT.ReadIsolation := PhysInventoryDateArchive_LT.ReadIsolation::UpdLock;

        if PhysInventoryDateArchive_LT.FindLast() then
            NextEntryNo_L := PhysInventoryDateArchive_LT."Entry No.";

        PhysInventoryDateArchive_LT.Init();
        PhysInventoryDateArchive_LT.TransferFields(PhysInventoryMgt_PT);
        PhysInventoryDateArchive_LT."Entry No." := NextEntryNo_L + 1;
        PhysInventoryDateArchive_LT.Insert();

        PhysInventoryMgt_PT.Delete(true);
    end;

    procedure PostItemJnlByBatch(var PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt"; PostAll_P: Boolean)
    var
        PhysInventoryMgt_LT: Record "BET FN Physical Inventory Mgt";
        Location_LT: Record Location;
        NothingToPostErr: Label 'There is nothing to post.';
    begin
        PhysInventoryMgt_LT.Reset();
        if not PostAll_P then begin
            PhysInventoryMgt_PT.TestField("Phys. Inventory Posted", false);
            PhysInventoryMgt_PT.TestField("Phys. Inventory Date Confirmed", true);
            PhysInventoryMgt_PT.TestField("Journal Created", true);
            if not PhysInventoryMgt_PT."In-Transit" then
                PhysInventoryMgt_PT.TestField("POS Data imported", true);
            PhysInventoryMgt_PT.TestField("Phys. Inventory Checked", true);

            PhysInventoryMgt_LT := PhysInventoryMgt_PT;
            PhysInventoryMgt_LT.SetRecFilter();
        end else begin
            PhysInventoryMgt_LT.SetRange("Phys. Inventory Date Confirmed", true);
            PhysInventoryMgt_LT.SetRange("Phys. Inventory Posted", false);
            PhysInventoryMgt_LT.SetRange("Journal Created", true);
            PhysInventoryMgt_LT.SetRange("POS Data imported", true);
            PhysInventoryMgt_LT.SetRange("Phys. Inventory Checked", true);
        end;

        if PhysInventoryMgt_LT.FindSet(true) then
            repeat
                Location_LT.Reset();
                Location_LT.Get(PhysInventoryMgt_PT."Location Code");

                if PhysInventoryMgt_PT."In-Transit" then
                    PhysInventoryMgt_PT.TestField("Qty. In-Transit Calculated");

                PostItemJnl(PhysInventoryMgt_LT);
            until PhysInventoryMgt_LT.Next() = 0
        else
            Message(NothingToPostErr);
    end;

    procedure PostItemJnl(var PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt")
    var
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemJnlPost_LC: Codeunit "Item Jnl.-Post";
    begin
        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", PhysInventoryMgt_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", PhysInventoryMgt_PT."Journal Batch Name");
        if ItemJnlLine_LT.FindFirst() then begin

            Clear(ItemJnlPost_LC);
            // ItemJnlPost_LC.SetHideDialog(true);
            ItemJnlPost_LC.Run(ItemJnlLine_LT);

            if not CalledByScheduler_G and PhysInventoryMgt_PT."To Post by Scheduler" then
                PhysInventoryMgt_PT."To Post by Scheduler" := false;

            ItemJnlLine_LT.Reset();
            ItemJnlLine_LT.SetRange("Journal Template Name", PhysInventoryMgt_PT."Journal Template Name");
            ItemJnlLine_LT.SetRange("Journal Batch Name", PhysInventoryMgt_PT."Journal Batch Name");
            ItemJnlLine_LT.SetFilter("Item No.", '<>%1', '');

            if ItemJnlLine_LT.IsEmpty() then begin
                PhysInventoryMgt_PT."Phys. Inventory Posted" := true;
                PhysInventoryMgt_PT.Modify();
            end else begin
                PhysInventoryMgt_PT."Has Error" := true;
                PhysInventoryMgt_PT.Modify();
            end;
        end;
    end;

    procedure UpdateDocumentNo(var PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt"; Transit_P: Boolean)
    var
        ItemJnlBatch_LT: Record "Item Journal Batch";
        ItemJnlLine_LT: Record "Item Journal Line";
        NoSeries: Codeunit "No. Series";
        NextDocNo_L: Code[20];
    begin
        ItemJnlBatch_LT.Get(PhysInventoryMgt_PT."Journal Template Name", PhysInventoryMgt_PT."Journal Batch Name");
        NextDocNo_L := NoSeries.GetNextNo(ItemJnlBatch_LT."No. Series", PhysInventoryMgt_PT."Phys. Inventory Date", false);
        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", PhysInventoryMgt_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", PhysInventoryMgt_PT."Journal Batch Name");
        if ItemJnlLine_LT.FindSet(true) then
            ItemJnlLine_LT.ModifyAll("Document No.", NextDocNo_L);

        PhysInventoryMgt_PT."Document No." := NextDocNo_L;
        PhysInventoryMgt_PT.Modify();
    end;

    procedure UpdateTransitQuantities(PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt")
    // var
    //     FashionSetup_LT: Record "Fashion Setup";
    //     ItemJnlLine_LT: Record "Item Journal Line";
    //     ValueEntry_LT: Record "Value Entry";
    //     PhysInventoryMgt_LT: Record "Phys. Inventory Management";
    //     TransferHeader_LT: Record "Transfer Header";
    //     Window_L: Dialog;
    //     Counter_L: Integer;
    //     Total_L: Integer;
    //     ToDate_L: Date;
    //     Text001_L: Label 'Berechne Transitmenge:';
    begin
        /*USC...
        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name",PhysInventoryMgt_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name",PhysInventoryMgt_PT."Journal Batch Name");
        ItemJnlLine_LT.SetRange("Location Code",PhysInventoryMgt_PT."Location Code");
        if ItemJnlLine_LT.FindSet(true,false) then begin
          FashionSetup_LT.Get();
        
          Window_L.Open(Text001_L + ' @1@@@@@@@@@@');
          Total_L := ItemJnlLine_LT.Count();
          repeat
            if ItemJnlLine_LT."Transfer Order No." <> '' then begin
              if TransferHeader_LT.Get(ItemJnlLine_LT."Transfer Order No.") then
                ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",ItemJnlLine_LT."Qty. (Calculated)")
              else
                ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",0);
              ItemJnlLine_LT.Modify();
            end;
        
            {statt:
            if FashionSetup_LT."Transit Inventory Exclusion" > 0 then begin
              Clear(ToDate_L);
              ToDate_L := ItemJnlLine_LT."Posting Date" - (FashionSetup_LT."Transit Inventory Exclusion" * 7);
              ValueEntry_LT.Reset();
              ValueEntry_LT.SetCurrentKey("Item No.","Variant Code","Colour Code","Size Run Code",Size,"Item Ledger Entry Type",
                                          "Location Code","Entry Type","Posting Date","Drop Shipment",Positive);
              ValueEntry_LT.SetRange("Item No.",ItemJnlLine_LT."Item No.");
              ValueEntry_LT.SetRange("Variant Code",ItemJnlLine_LT."Variant Code");
              ValueEntry_LT.SetRange("Location Code",ItemJnlLine_LT."Location Code");
              ValueEntry_LT.SetRange("Posting Date",ToDate_L,ItemJnlLine_LT."Posting Date");
              if not ValueEntry_LT.IsEmpty() then begin
                if ItemJnlLine_LT."Qty. (Calculated)" > 0 then
                  ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",ItemJnlLine_LT."Qty. (Calculated)")
                else
                  ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",0);
                ItemJnlLine_LT.Modify();
              end else begin
                // Keine Bewegung innerhalb des Zeitraums (Differenz ausbuchen)
                ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",0);
                ItemJnlLine_LT.Modify();
              end;
            end else begin
              if ItemJnlLine_LT."Qty. (Calculated)" > 0 then
                ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",ItemJnlLine_LT."Qty. (Calculated)")
              else
                ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)",0);
              ItemJnlLine_LT.Modify();
            end;
            }
        
            Counter_L += 1;
            Window_L.Update(1,Round(Counter_L / Total_L * 10000,1));
          until ItemJnlLine_LT.Next() = 0;
        
          PhysInventoryMgt_LT := PhysInventoryMgt_PT;
          PhysInventoryMgt_LT."Qty. In-Transit Calculated" := true;
          PhysInventoryMgt_LT.Modify();
        end;
        */

    end;

    procedure UpdateSelectionLocQuantities(PhysInventoryMgt_PT: Record "BET FN Physical Inventory Mgt")
    var
        ItemJnlLine_LT: Record "Item Journal Line";
    begin
        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", PhysInventoryMgt_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", PhysInventoryMgt_PT."Journal Batch Name");
        ItemJnlLine_LT.SetRange("Location Code", PhysInventoryMgt_PT."Location Code");
        if ItemJnlLine_LT.FindSet(true) then
            repeat
                if ItemJnlLine_LT."Qty. (Calculated)" > 0 then
                    ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)", ItemJnlLine_LT."Qty. (Calculated)")
                else
                    ItemJnlLine_LT.Validate("Qty. (Phys. Inventory)", 0);
                ItemJnlLine_LT.Modify();
            until ItemJnlLine_LT.Next() = 0;
    end;

    procedure CalcPhysInventoryRate(var PhysInvMgt_PT: Record "BET FN Physical Inventory Mgt")
    // var
    //     PhysInventoryMgt_LT: Record "Phys. Inventory Management";
    //     PhysInventoryMgtArchive_LT: Record "Phys. Inventory Date Archive";
    //     ValueEntry_LT: Record "Value Entry";
    //     AccountingPeriod_LT: Record "Accounting Period";
    //     Location_LT: Record Location;
    //     FashionSetup_LT: Record "Fashion Setup";
    //     StartingDate_L: Date;
    //     DevianceSalesValue_L: Decimal;
    //     DeviancePurchValue_L: Decimal;
    //     Turnover_L: Decimal;
    //     Text001_L: Label 'Berechne Inventurquote';
    //     PurchTurnover_L: Decimal;
    //     HistDevianceSalesValue_L: Decimal;
    //     HistDeviancePurchValue_L: Decimal;
    //     HistTurnover_L: Decimal;
    //     HistPurchTurnover_L: Decimal;
    //     TotalDevianceSalesValue_L: Decimal;
    //     TotalDeviancePurchValue_L: Decimal;
    //     TotalTurnover_L: Decimal;
    //     TotalPurchTurnover_L: Decimal;
    //     Calculation_L: Decimal;
    //     PhysInvLoss_L: Decimal;
    //     PhysInvLossSales_L: Decimal;
    //     Modified_L: Boolean;
    //     Window_L: Dialog;
    begin
        /*USC..
        Window_L.Open(Text001_L);
        
        PhysInvMgt_PT."Realized Calculation" := 0;
        PhysInvMgt_PT."Phys. Inventory Loss (Purch.)" := 0;
        PhysInvMgt_PT."Turnover (Cost Amount)" := 0;
        PhysInvMgt_PT."Turnover (Gross Sales Amount)" := 0;
        PhysInvMgt_PT."Deviance Amount (Cost Amount)" := 0;
        PhysInvMgt_PT."Deviance Amount (Gross Sales)" := 0;
        PhysInvMgt_PT."Valuation Starting Date" := 0D;
        PhysInvMgt_PT."Valuation Ending Date" := 0D;
        PhysInvMgt_PT."Phys. Inventory Loss (Sales)" := 0;
        PhysInvMgt_PT."Phys. Inventory Rate (Purch.)" := 0;
        
        PhysInventoryMgt_LT.Reset();
        PhysInventoryMgt_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
        PhysInventoryMgt_LT.SetFilter("Phys. Inventory Date",'<%1',PhysInvMgt_PT."Phys. Inventory Date");
        PhysInventoryMgt_LT.SetRange("Phys. Inventory Type",PhysInventoryMgt_LT."Phys. Inventory Type"::"Phys. Inventory");
        PhysInventoryMgt_LT.SetRange("Phys. Inventory Posted",true);
        if PhysInventoryMgt_LT.FindLast() then begin
          if PhysInventoryMgt_LT."Phys. Inventory Date Precision" = PhysInventoryMgt_LT."Phys. Inventory Date Precision"::Evening then
            StartingDate_L := PhysInventoryMgt_LT."Phys. Inventory Date" + 1  //JF FD 18.08.09
          else
            StartingDate_L := PhysInventoryMgt_LT."Phys. Inventory Date";
        end else begin
          PhysInventoryMgtArchive_LT.Reset();
          PhysInventoryMgtArchive_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
          PhysInventoryMgtArchive_LT.SetFilter("Phys. Inventory Date",'<%1',PhysInvMgt_PT."Phys. Inventory Date");
          PhysInventoryMgtArchive_LT.SetRange("Phys. Inventory Type",PhysInventoryMgtArchive_LT."Phys. Inventory Type"::"Phys. Inventory");
          PhysInventoryMgtArchive_LT.SetRange("Phys. Inventory Posted",true);
          if PhysInventoryMgtArchive_LT.FindLast() then begin
            if PhysInventoryMgtArchive_LT."Phys. Inventory Date Precision" =
               PhysInventoryMgtArchive_LT."Phys. Inventory Date Precision"::Evening
            then
              StartingDate_L := PhysInventoryMgtArchive_LT."Phys. Inventory Date" + 1
            else
              StartingDate_L := PhysInventoryMgtArchive_LT."Phys. Inventory Date";
          end else begin
            Location_LT.Reset();
            Location_LT.Get(PhysInvMgt_PT."Location Code");
            case PhysInvMgt_PT."Phys. Inventory Date Precision" of
              PhysInvMgt_PT."Phys. Inventory Date Precision"::" ",
              PhysInvMgt_PT."Phys. Inventory Date Precision"::Evening:
                BEGIN
                  {USC..
                  if (Location_LT."Inventory Date" <> 0D) AND
                     (Location_LT."Inventory Date" < PhysInvMgt_PT."Phys. Inventory Date")
                  then
                    StartingDate_L := Location_LT."Inventory Date" + 1
                  else
                    }
                    StartingDate_L := 0D;
                end;
              PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning:
                BEGIN
                  {USC...
                  if (Location_LT."Inventory Date" <> 0D) AND
                     (Location_LT."Inventory Date" < (PhysInvMgt_PT."Phys. Inventory Date" - 1))
                  then
                    StartingDate_L := Location_LT."Inventory Date" + 1
                  else
                    }
                    StartingDate_L := 0D;
                end;
            end;
          end;
        end;
        
        {statt:
        AccountingPeriod_LT.Reset();
        AccountingPeriod_LT.SetFilter("Starting Date",'<=%1',PhysInvMgt_PT."Phys. Inventory Date");
        AccountingPeriod_LT.SetRange("New Fiscal Year",true);
        if AccountingPeriod_LT.FindLast() then
          StartingDate_L := AccountingPeriod_LT."Starting Date";
        }
        
        {!!
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Historical Data Use Until Date");
        
        if StartingDate_L <= FashionSetup_LT."Historical Data Use Until Date" then begin
          HistoricalData_LT.Reset();
          HistoricalData_LT.SetCurrentKey("Location Code","Item Ledger Entry Type","Posting Date",Inventory);
          HistoricalData_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
          HistoricalData_LT.SetRange(Inventory,true);
          if PhysInvMgt_PT."Phys. Inventory Date Precision" = PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning then
            HistoricalData_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date" - 1)
          else
            HistoricalData_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date");
          if not HistoricalData_LT.IsEmpty() then begin
            HistoricalData_LT.CalcSums("Inventory Value Sales (LCY)","Cost Amount (Actual)");
            HistDevianceSalesValue_L := HistoricalData_LT."Inventory Value Sales (LCY)";
            HistDeviancePurchValue_L := HistoricalData_LT."Cost Amount (Actual)";
          end;
        
          HistoricalData_LT.Reset();
          HistoricalData_LT.SetCurrentKey("Location Code","Item Ledger Entry Type","Posting Date",Inventory);
          HistoricalData_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
          HistoricalData_LT.SetRange("Item Ledger Entry Type",HistoricalData_LT."Item Ledger Entry Type"::"1");
          HistoricalData_LT.SetRange(Inventory,false);
          if PhysInvMgt_PT."Phys. Inventory Date Precision" = PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning then
            HistoricalData_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date" - 1)
          else
            HistoricalData_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date");
          if not HistoricalData_LT.IsEmpty() then begin
            HistoricalData_LT.CalcSums("Gross Sales Amount (LCY)","Cost Amount (Actual)");
            HistTurnover_L := - HistoricalData_LT."Gross Sales Amount (LCY)";
            HistPurchTurnover_L := - HistoricalData_LT."Cost Amount (Actual)";
          end;
        end;
        }
        
        ValueEntry_LT.Reset();
        //ValueEntry_LT.SetCurrentKey("Item No.","Location Code","Posting Date","Item Ledger Entry Type","Phys. Inventory");
        ValueEntry_LT.SetCurrentKey("Location Code","Posting Date","Item Ledger Entry Type","Phys. Inventory"); //JF FD 09.03.10
        ValueEntry_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
        ValueEntry_LT.SetRange("Phys. Inventory",true);
        if PhysInvMgt_PT."Phys. Inventory Date Precision" = PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning then
          ValueEntry_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date" - 1)
        else
          ValueEntry_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date");
        if not ValueEntry_LT.IsEmpty() then begin
          ValueEntry_LT.CalcSums("Inventory Value Sales (LCY)","Cost Amount (LCY)");
          DevianceSalesValue_L := ValueEntry_LT."Inventory Value Sales (LCY)";
          DeviancePurchValue_L := ValueEntry_LT."Cost Amount (LCY)";
        end;
        
        ValueEntry_LT.Reset();
        //ValueEntry_LT.SetCurrentKey("Item No.","Location Code","Posting Date","Item Ledger Entry Type","Phys. Inventory");
        ValueEntry_LT.SetCurrentKey("Location Code","Posting Date","Item Ledger Entry Type","Phys. Inventory"); //JF FD 09.03.10
        ValueEntry_LT.SetRange("Location Code",PhysInvMgt_PT."Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type",ValueEntry_LT."Item Ledger Entry Type"::Sale);
        ValueEntry_LT.SetRange("Phys. Inventory",false);
        if PhysInvMgt_PT."Phys. Inventory Date Precision" = PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning then
          ValueEntry_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date" - 1)
        else
          ValueEntry_LT.SetRange("Posting Date",StartingDate_L,PhysInvMgt_PT."Phys. Inventory Date");
        if not ValueEntry_LT.IsEmpty() then begin
          ValueEntry_LT.CalcSums("Realized Gross Sales Amount","Cost Amount (LCY)");
          Turnover_L := - ValueEntry_LT."Realized Gross Sales Amount";
          PurchTurnover_L := - ValueEntry_LT."Cost Amount (LCY)";
        end;
        
        TotalTurnover_L := Turnover_L + HistTurnover_L;
        TotalDevianceSalesValue_L := DevianceSalesValue_L + HistDevianceSalesValue_L;
        TotalPurchTurnover_L := PurchTurnover_L + HistPurchTurnover_L;
        TotalDeviancePurchValue_L := DeviancePurchValue_L + HistDeviancePurchValue_L;
        
        if TotalTurnover_L <> 0 then
          Calculation_L := (TotalTurnover_L - TotalPurchTurnover_L) / TotalTurnover_L * 100;
        PhysInvLoss_L := TotalDeviancePurchValue_L / (100 - Calculation_L) * 100;
        PhysInvLossSales_L := TotalDevianceSalesValue_L / (100 - Calculation_L) * 100;
        
        PhysInvMgt_PT."Realized Calculation" := Calculation_L;
        PhysInvMgt_PT."Phys. Inventory Loss (Purch.)" := PhysInvLoss_L;
        PhysInvMgt_PT."Turnover (Cost Amount)" := TotalPurchTurnover_L;
        PhysInvMgt_PT."Turnover (Gross Sales Amount)" := TotalTurnover_L;
        PhysInvMgt_PT."Deviance Amount (Cost Amount)" := TotalDeviancePurchValue_L;
        PhysInvMgt_PT."Deviance Amount (Gross Sales)" := TotalDevianceSalesValue_L;
        PhysInvMgt_PT."Valuation Starting Date" := StartingDate_L;
        if PhysInvMgt_PT."Phys. Inventory Date Precision" = PhysInvMgt_PT."Phys. Inventory Date Precision"::Morning then
          PhysInvMgt_PT."Valuation Ending Date" := PhysInvMgt_PT."Phys. Inventory Date" - 1
        else
          PhysInvMgt_PT."Valuation Ending Date" := PhysInvMgt_PT."Phys. Inventory Date";
        
        PhysInvMgt_PT."Phys. Inventory Loss (Sales)" := PhysInvLossSales_L;
        if TotalTurnover_L <> 0 then
          PhysInvMgt_PT."Phys. Inventory Rate (Purch.)" := PhysInvLoss_L / TotalTurnover_L * 100;
        PhysInvMgt_PT.Modify();
        
        Window_L.Close();
        */

    end;

    procedure SetCalledByScheduler()
    begin
        CalledByScheduler_G := true;
    end;

    procedure CreatePhysInventoryOrderFromInvMgtBatch()
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        Window_LD: Dialog;
        CreateOrderForLbl: Label 'Create Order for: \\';
        OnLbl: Label 'on ';
        TextTxt: Label '%3%1: #%2##################', Comment = '%1 %2 %3';
    begin
        PhysInventoryManagement_LT.Reset();
        PhysInventoryManagement_LT.SetRange("Journal Created", false);
        PhysInventoryManagement_LT.SetRange("Phys. Inventory Date Confirmed", true);
        PhysInventoryManagement_LT.SetFilter("Location Code", '<>%1', '');
        PhysInventoryManagement_LT.SetRange("Phys. Inventory Date", 0D, WorkDate() - 1);
        if PhysInventoryManagement_LT.FindSet(true) then begin
            HideDialog_G := true;
            if GuiAllowed() then
                Window_LD.Open(CreateOrderForLbl +
                               StrSubstNo(TextTxt, PhysInventoryManagement_LT.FieldCaption("Location Code"), 1, '') + '\\' +
                               StrSubstNo(TextTxt, PhysInventoryManagement_LT.FieldCaption("Phys. Inventory Date"), 2, OnLbl));

            repeat
                if GuiAllowed() then begin
                    Window_LD.Update(1, PhysInventoryManagement_LT."Location Code");
                    Window_LD.Update(2, PhysInventoryManagement_LT."Phys. Inventory Date");
                end;
                CreatePhysInventoryOrderFromInvMgt(PhysInventoryManagement_LT);
            until PhysInventoryManagement_LT.Next() = 0;

            HideDialog_G := false;
            if GuiAllowed() then
                Window_LD.Close();
        end;
    end;

    procedure CreatePhysInventoryOrderFromInvMgt(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        CalcPhysInvtOrderLines_LR: Report "Calc. Phys. Invt. Order Lines";
        CalcPhysInvtOrderLinesWithQuery: Report "BET FN CalcPhysInvtOrderLines";
        // CreationDate_L: Date;
        PhysInvtOrderForLocationAlreadyExistsMsg: Label 'There is already an existing phys. inventory order for location %1.', Comment = '%1';
    begin
        // if PhysInventoryManagement_PT."Phys. Inventory Date Precision" = PhysInventoryManagement_PT."Phys. Inventory Date Precision"::Morning then
        //     CreationDate_L := PhysInventoryManagement_PT."Phys. Inventory Date" - 1
        // else
        //     CreationDate_L := PhysInventoryManagement_PT."Phys. Inventory Date";
        // if WorkDate() <= CreationDate_L then begin
        //     if GuiAllowed() and (HideDialog_G = false) then
        //         Message(StrSubstNo(PhysInvtHasToBeCreatedForLocationMsg, PhysInventoryManagement_PT."Location Code", CreationDate_L + 1));
        //     exit;
        // end;

        PhysInventoryManagement_PT.TestField("Phys. Inventory Date");
        PhysInventoryManagement_PT.TestField("Phys. Inventory Date Confirmed", true);
        if CheckIfInventoryOrderExist(PhysInventoryManagement_PT) then begin
            if GuiAllowed() and (HideDialog_G = false) then
                Message(PhysInvtOrderForLocationAlreadyExistsMsg, PhysInventoryManagement_PT."Location Code");
            exit;
        end;

        PhysInventoryOrderHeader_LT.Init();
        PhysInventoryOrderHeader_LT."No." := '';
        PhysInventoryOrderHeader_LT.Insert(true);

        PhysInventoryOrderHeader_LT."Location Code" := PhysInventoryManagement_PT."Location Code";
        if PhysInventoryManagement_PT."Phys. Inventory Date Precision" = PhysInventoryManagement_PT."Phys. Inventory Date Precision"::Morning then
            PhysInventoryOrderHeader_LT."Posting Date" := PhysInventoryManagement_PT."Phys. Inventory Date" - 1
        else
            PhysInventoryOrderHeader_LT."Posting Date" := PhysInventoryManagement_PT."Phys. Inventory Date";
        PhysInventoryOrderHeader_LT."Order Date" := WorkDate();
        PhysInventoryOrderHeader_LT."BET FN Crtd By Phys Invt Mgt" := true;
        PhysInventoryOrderHeader_LT.Modify(true);

        if PhysInventoryManagement_PT."Phys. Inventory Type" = PhysInventoryManagement_PT."Phys. Inventory Type"::"Phys. Inventory" then
            if not GetFnSetupUsePhysInventoryQuery() then begin
                Clear(CalcPhysInvtOrderLines_LR);
                CalcPhysInvtOrderLines_LR.SetHideValidationDialog(HideDialog_G);
                CalcPhysInvtOrderLines_LR.SetPhysInvtOrderHeader(PhysInventoryOrderHeader_LT);
                CalcPhysInvtOrderLines_LR.InitializeRequest(false, true); // statt SetCalcExpectedQty_FN(true);
                CalcPhysInvtOrderLines_LR.UseRequestPage := false;
                CalcPhysInvtOrderLines_LR.Run();
            end else begin
                Clear(CalcPhysInvtOrderLinesWithQuery);
                CalcPhysInvtOrderLinesWithQuery.SetHideValidationDialog(HideDialog_G);
                CalcPhysInvtOrderLinesWithQuery.SetPhysInvtOrderHeader(PhysInventoryOrderHeader_LT);
                CalcPhysInvtOrderLinesWithQuery.InitializeRequest(false, true);
                CalcPhysInvtOrderLinesWithQuery.UseRequestPage := false;
                CalcPhysInvtOrderLinesWithQuery.Run();
            end;

        PhysInventoryOrderLine_LT.Reset();
        PhysInventoryOrderLine_LT.SetRange("Document No.", PhysInventoryOrderHeader_LT."No.");
        if not PhysInventoryOrderLine_LT.IsEmpty() then
            PhysInventoryOrderLine_LT.CalcSums("Qty. Expected (Base)");


        PhysInventoryManagement_LT.Get(PhysInventoryManagement_PT."Location Code", PhysInventoryManagement_PT."Phys. Inventory Date", PhysInventoryManagement_PT."Phys. Inventory Date Precision", PhysInventoryManagement_PT."Phys. Inventory Type");
        PhysInventoryManagement_LT."Document No." := PhysInventoryOrderHeader_LT."No.";
        PhysInventoryManagement_LT."Journal Created" := true;
        PhysInventoryManagement_LT.Modify();
    end;

    procedure CheckIfInventoryOrderExist(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt"): Boolean
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        PhysInventoryOrderHeader_LT.Reset();
        PhysInventoryOrderHeader_LT.SetRange(Status, PhysInventoryOrderHeader_LT.Status::Open);
        PhysInventoryOrderHeader_LT.SetRange("Location Code", PhysInventoryManagement_PT."Location Code");
        exit(not PhysInventoryOrderHeader_LT.IsEmpty());
    end;

    procedure DeletePhysInvtOrderByInvtMgt(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt")
    var
        PhysInventoryCommentLine_LT: Record "Phys. Invt. Comment Line";
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PstdPhysInvtRecordHdr_LT: Record "Pstd. Phys. Invt. Record Hdr";
        ExistingForErr: Label '%1 existing for %2 %3.', Comment = '%1 %2 %3';
    begin
        PhysInventoryOrderHeader_LT.Reset();
        PhysInventoryOrderHeader_LT.SetRange("No.", PhysInventoryManagement_PT."Document No.");
        if PhysInventoryOrderHeader_LT.FindFirst() then begin
            PhysInventoryOrderHeader_LT.TestField(Status, PhysInventoryOrderHeader_LT.Status::Open);

            PstdPhysInvtRecordHdr_LT.Reset();
            PstdPhysInvtRecordHdr_LT.SetRange("Order No.", PhysInventoryOrderHeader_LT."No.");
            if not PstdPhysInvtRecordHdr_LT.IsEmpty() then
                Error(ExistingForErr, PstdPhysInvtRecordHdr_LT.TableCaption(), PhysInventoryOrderHeader_LT.TableCaption(), PhysInventoryOrderHeader_LT."No.");

            PhysInventoryOrderLine_LT.Reset();
            PhysInventoryOrderLine_LT.SetRange("Document No.", PhysInventoryOrderHeader_LT."No.");
            PhysInventoryOrderLine_LT.DeleteAll(true);

            PhysInventoryCommentLine_LT.Reset();
            PhysInventoryCommentLine_LT.SetRange("Document Type", PhysInventoryCommentLine_LT."Document Type"::Order);
            PhysInventoryCommentLine_LT.SetRange("Order No.", PhysInventoryOrderHeader_LT."No.");
            PhysInventoryCommentLine_LT.SetRange("Recording No.", 0);
            PhysInventoryCommentLine_LT.DeleteAll();

            PhysInvtRecordingHeader_LT.Reset();
            PhysInvtRecordingHeader_LT.SetRange("Order No.", PhysInventoryOrderHeader_LT."No.");
            PhysInvtRecordingHeader_LT.DeleteAll(true);

            PhysInventoryOrderHeader_LT.Delete();
        end;
    end;

    procedure DeletePhysInvtMgtByInvtOrder(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInventoryManagement_LT: Record "BET FN Physical Inventory Mgt";
        ItemJournalBatch_LT: Record "Item Journal Batch";
    begin
        PhysInventoryManagement_LT.Reset();
        PhysInventoryManagement_LT.SetRange("Document No.", PhysInventoryOrderHeader_PT."No.");

        if PhysInventoryManagement_LT.FindSet(true) then begin
            PhysInventoryManagement_LT.TestField("Phys. Inventory Posted", false);
            if ItemJournalBatch_LT.Get(PhysInventoryManagement_LT."Journal Template Name", PhysInventoryManagement_LT."Journal Batch Name") then
                ItemJournalBatch_LT.Delete(true);
            PhysInventoryManagement_LT.Delete();
        end;
    end;

    procedure OpenPhysInvtOrder(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt")
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInventoryOrder_LP: Page "Physical Inventory Order";
        PhysInventoryNotCreatedMsg: Label 'Phys. Inventory Order not created.';
    begin
        if not PhysInventoryManagement_PT."Journal Created" then begin
            Message(PhysInventoryNotCreatedMsg);
            exit;
        end;

        if PhysInventoryOrderHeader_LT.Get(PhysInventoryManagement_PT."Document No.") then begin
            PhysInventoryOrderHeader_LT.SetRecFilter();
            Clear(PhysInventoryOrder_LP);
            PhysInventoryOrder_LP.SetTableView(PhysInventoryOrderHeader_LT);
            PhysInventoryOrder_LP.Run();
        end;
    end;

    procedure CalcInventoryDeviances(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt")
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PstdPhysInvtOrderHdr_LT: Record "Pstd. Phys. Invt. Order Hdr";
        TempPhysInventoryDeviances_LP: Page "BET FN Physical Inventory Devs";
        NoInventoryDocumentCreatedMsg: Label 'No inventory order has been created.';
    begin
        if not PhysInventoryManagement_PT."Journal Created" then begin
            Message(NoInventoryDocumentCreatedMsg);
            exit;
        end;

        if not PhysInventoryManagement_PT."Phys. Inventory Posted" then
            PhysInventoryOrderHeader_LT.Get(PhysInventoryManagement_PT."Document No.")
        else
            PstdPhysInvtOrderHdr_LT.Get(PhysInventoryManagement_PT."Document No.");

        Clear(TempPhysInventoryDeviances_LP);
        TempPhysInventoryDeviances_LP.SetSourceTypeAndDocFast(PhysInventoryOrderHeader_LT, PstdPhysInvtOrderHdr_LT, 1);
        TempPhysInventoryDeviances_LP.Run();
    end;

    procedure CreateManualNewPhysInvRecording(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"): Integer
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
    begin
        PhysInvtRecordingHeader_LT.Reset();
        PhysInvtRecordingHeader_LT.Init();
        PhysInvtRecordingHeader_LT."Order No." := PhysInventoryOrderHeader_PT."No.";
        PhysInvtRecordingHeader_LT."Date Recorded" := WorkDate();
        PhysInvtRecordingHeader_LT."Allow Recording Without Order" := true;
        PhysInvtRecordingHeader_LT.Insert(true);

        exit(PhysInvtRecordingHeader_LT."Recording No.");
    end;

    procedure CreateAndOpenManualRecording(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        RecordingNo_L: Integer;
    begin
        PhysInvtOrderHeader_LT := PhysInvtOrderHeader;
        PhysInvtOrderHeader_LT.SetRecFilter();

        RecordingNo_L := CreateManualNewPhysInvRecording(PhysInvtOrderHeader);
        if RecordingNo_L > 0 then
            if PhysInvtRecordingHeader_LT.Get(PhysInvtOrderHeader."No.", RecordingNo_L) then begin
                PhysInvtRecordingHeader_LT.SetRecFilter();
                Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
            end;
    end;

    procedure StartImportFile(var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
    begin
        Clear(PhysInvtRecordingHeader_LT);
        ImportPhysInventoryFile('', false, false, true, true, PhysInventoryOrderHeader_PT, PhysInvtRecordingHeader_LT);
    end;

    procedure OpenLastPhysInvRecording(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
    begin
        PhysInvtRecordingHeader_LT.Reset();
        PhysInvtRecordingHeader_LT.SetRange("Order No.", PhysInvtOrderHeader."No.");
        if PhysInvtRecordingHeader_LT.FindLast() then
            Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
    end;

    procedure ImportRecordingLines(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header")
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        PhysInvtRecordHeader.TestField("Order No.");
        PhysInventoryOrderHeader_LT.Get(PhysInvtRecordHeader."Order No.");
        ImportPhysInventoryFile('', false, false, false, false, PhysInventoryOrderHeader_LT, PhysInvtRecordHeader);
        exit;
    end;

    procedure ImportPhysInventoryFile(FileName_P: Text; EraseFileAfterProcessing_P: Boolean; WithoutGUI_P: Boolean; ThrowError_P: Boolean; CreateNewRecording_P: Boolean; var PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header")
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FileName_L: Text;
    begin
        //FileManagement_LC.BLOBImportWithFilter(TempBlob_LC, '', '', FileName_P, '');
        FileName_L := BLOBImportWithFilter_FN(TempBlob_LC, '', '', FileName_P, 'csv,txt');
        if FileName_L = '' then
            exit;
        ReadPhysInventoryFile(FileName_L, CreateNewRecording_P, PhysInvtOrderHeader_PT, PhysInvtRecordingHeader_PT, TempBlob_LC);
    end;

    procedure BLOBImportWithFilter_FN(var TempBlob: Codeunit "Temp Blob"; DialogCaption: Text; Name: Text; FileFilter: Text; ExtFilter: Text): Text
    var
        FileManagement_LC: Codeunit "File Management";
        UploadResult: Boolean;
        NVInStream: InStream;
        NVOutStream: OutStream;
        ErrorMessage: ErrorInfo;
    begin
        // ExtFilter examples: 'csv,txt' if you only accept *.csv and *.txt or '*.*' if you accept any extensions
        ClearLastError();

        // There is no way to check if NVInStream is null before using it after calling the
        // UPLOADINTOSTREAM therefore if result is false this is the only way we can throw the error.
        UploadResult := UploadIntoStream(DialogCaption, '', FileFilter, Name, NVInStream);
        if UploadResult then
            FileManagement_LC.ValidateFileExtension(Name, ExtFilter);
        if UploadResult then begin
            TempBlob.CreateOutStream(NVOutStream);
            CopyStream(NVOutStream, NVInStream);
            exit(Name);
        end;
        ErrorMessage.Message := GetLastErrorText();
        if ErrorMessage.Message() <> '' then
            Error(ErrorMessage);

        exit('');
    end;

    procedure ReadPhysInventoryFile(FileName_P: Text; CreateNewRecording_P: Boolean; PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; TempBlob_PC: Codeunit "Temp Blob")
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HeaderCreated_L: Boolean;
        ConstSeparator_L: Code[1];
        LocationCode_L: Code[10];
        PhysInventoryDate_L: Code[10];
        PhysInventoryTime_L: Code[10];
        QtyCount_L: Code[10];
        RespEmployee_L: Code[20];
        ShelfBinCode_L: Code[10];
        GTIN: Code[50];
        Date_L: Date;
        InStream_L: InStream;
        Counter_L: Integer;
        NextLineNo_L: Integer;
        ImportFileTxt: Label 'Import File.';
        StringRead_L: Text;
        StringReadSmall: Text;
        IsHandled: Boolean;
    begin
        if not CheckIfAlreadyImported(FileName_P) then
            exit;

        Clear(Counter_L);
        if not TempBlob_PC.HasValue() then
            Error(OpenFileFailedErr);

        ConstSeparator_L := ';';

        TempBlob_PC.CreateInStream(InStream_L, TextEncoding::UTF8);
        while not InStream_L.EOS() do begin
            InStream_L.ReadText(StringRead_L);
            Counter_L += 1;
        end;

        DialogMgt_LC.OpenDialog(Counter_L, ImportFileTxt);

        HeaderCreated_L := not CreateNewRecording_P;
        if HeaderCreated_L then begin
            PhysInvtRecordingHeader_LT.Get(PhysInvtRecordingHeader_PT."Order No.", PhysInvtRecordingHeader_PT."Recording No.");
            PhysInvtRecordingHeader_LT."Allow Recording Without Order" := true;
            PhysInvtRecordingHeader_LT."BET FN File Name" := CopyStr(FileName_P, 1, 50);
            PhysInvtRecordingHeader_LT."BET FN Import From File" := true;
            NextLineNo_L := GetLastPhysInvtRecordLineNo(PhysInvtRecordingHeader_LT);
        end;

        Clear(LocationCode_L);
        Clear(GTIN);
        Clear(QtyCount_L);
        Clear(PhysInventoryDate_L);
        Clear(PhysInventoryTime_L);
        Clear(RespEmployee_L);
        Clear(ShelfBinCode_L);
        Clear(InStream_L);

        TempBlob_PC.CreateInStream(InStream_L, TextEncoding::UTF8);

        while not InStream_L.EOS() do begin
            DialogMgt_LC.UpdateDialog(0);
            InStream_L.ReadText(StringRead_L);

            if StringRead_L <> '' then begin
                OnBeforePhysInvGetImportValues(PhysInventoryOrderHeader_PT, PhysInvtRecordingHeader_LT, PhysInvtRecordLine, StringRead_L, ConstSeparator_L, HeaderCreated_L, FileName_P, NextLineNo_L, IsHandled);
                if not IsHandled then begin
                    StringReadSmall := CopyStr(StringRead_L, 1, 1024);
                    LocationCode_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, MaxStrLen(PhysInvtRecordingHeader_LT."Location Code"));
                    GTIN := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, MaxStrLen(PhysInvtRecordLine."BET FN GTIN Code"));
                    QtyCount_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, MaxStrLen(PhysInvtRecordLine."BET FN Quantity Phys Invt File"));
                    PhysInventoryDate_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, 10);
                    PhysInventoryTime_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, 10);
                    RespEmployee_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, MaxStrLen(PhysInvtRecordLine."Person Recorded"));
                    ShelfBinCode_L := CopyStr(EDIMgt_LC.GetNextEDIToken(StringReadSmall, ConstSeparator_L), 1, MaxStrLen(PhysInvtRecordLine."BET FN Inventory Zone"));

                    if not HeaderCreated_L then begin
                        Date_L := 0D;
                        CreateNewPhysInvRecording(FileName_P, PhysInventoryOrderHeader_PT, PhysInvtRecordingHeader_LT, Date_L, ShelfBinCode_L, LocationCode_L);
                        HeaderCreated_L := true;
                    end;

                    CreateNewPhysInvRecordLineGTIN(GTIN, QtyCount_L, ShelfBinCode_L, LocationCode_L, RespEmployee_L, PhysInvtRecordingHeader_LT, NextLineNo_L);
                end;
            end;
        end;

        DialogMgt_LC.CloseDialog();

        //Einlesen ist beendet, Daten sind im System
        Commit(); // persist the imported recording lines before validating the recording header
        CheckInventoryRecordingHeader(PhysInvtRecordingHeader_LT);
    end;

    procedure CreateNewPhysInvRecording(FileName_P: Text; PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; Date_P: Date; ShelfBinCode_P: Code[10]; LocationCode_P: Code[10])
    begin
        PhysInvtRecordingHeader_PT.Reset();
        PhysInvtRecordingHeader_PT.Init();
        PhysInvtRecordingHeader_PT."Order No." := PhysInventoryOrderHeader_PT."No.";
        PhysInvtRecordingHeader_PT."Recording No." := 0;
        PhysInvtRecordingHeader_PT.Insert(true);

        PhysInvtRecordingHeader_PT."Date Recorded" := Date_P;
        PhysInvtRecordingHeader_PT."Allow Recording Without Order" := true;
        PhysInvtRecordingHeader_PT."BET FN File Name" := CopyStr(FileName_P, 1, 50);
        PhysInvtRecordingHeader_PT."Location Code" := PhysInventoryOrderHeader_PT."Location Code";
        PhysInvtRecordingHeader_PT."BET FN Inventory Zone" := ShelfBinCode_P;
        PhysInvtRecordingHeader_PT.Modify(true);
    end;

    [Obsolete('#38553: replaced by CreateNewPhysInvRecordLineGTIN. Switch to the new procedure immediately.', '26.3')]
    procedure CreateNewPhysInvRecordLineEAN(EAN_P: Code[20]; QtyCount_P: Code[10]; ShelfBinCode_P: Code[10]; LocationCode_P: Code[10]; RespEmployee_P: Code[20]; PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; var NextLineNo_P: Integer)
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
    begin
        PhysInvtRecordingLine_LT.Init();
        PhysInvtRecordingLine_LT."Order No." := PhysInvtRecordingHeader_PT."Order No.";
        PhysInvtRecordingLine_LT."Recording No." := PhysInvtRecordingHeader_PT."Recording No.";
        PhysInvtRecordingLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P += 100;

        PhysInvtRecordingLine_LT."BET FN EAN Code Phys Invt File" := EAN_P;
        PhysInvtRecordingLine_LT."BET FN Loc Code Phys Invt File" := LocationCode_P;
        PhysInvtRecordingLine_LT."BET FN Quantity Phys Invt File" := QtyCount_P;
        PhysInvtRecordingLine_LT."BET FN Inventory Zone" := ShelfBinCode_P;
        PhysInvtRecordingLine_LT."Person Recorded" := RespEmployee_P;

        PhysInvtRecordingLine_LT."BET FN Import Type" := PhysInvtRecordingLine_LT."BET FN Import Type"::"Import File";

        PhysInvtRecordingLine_LT.Insert();
    end;

    procedure CreateNewPhysInvRecordLineGTIN(GTIN: Code[50]; QtyCount: Code[10]; ShelfBinCode: Code[10]; LocationCode: Code[10]; RespEmployee: Code[20]; PhysInvtRecordingHeader: Record "Phys. Invt. Record Header"; var NextLineNo: Integer)
    var
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
    begin
        PhysInvtRecordLine.Init();
        PhysInvtRecordLine."Order No." := PhysInvtRecordingHeader."Order No.";
        PhysInvtRecordLine."Recording No." := PhysInvtRecordingHeader."Recording No.";
        PhysInvtRecordLine."Line No." := NextLineNo;
        NextLineNo += 100;

        PhysInvtRecordLine."BET FN GTIN Code Phys Inv File" := GTIN;
        PhysInvtRecordLine."BET FN Loc Code Phys Invt File" := LocationCode;
        PhysInvtRecordLine."BET FN Quantity Phys Invt File" := QtyCount;
        PhysInvtRecordLine."BET FN Inventory Zone" := ShelfBinCode;
        PhysInvtRecordLine."Person Recorded" := RespEmployee;

        PhysInvtRecordLine."BET FN Import Type" := PhysInvtRecordLine."BET FN Import Type"::"Import File";

        PhysInvtRecordLine.Insert();
    end;


    procedure GetLastPhysInvtRecordLineNo(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"): Integer
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
    begin
        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        if PhysInvtRecordingLine_LT.FindLast() then
            exit(PhysInvtRecordingLine_LT."Line No." + 10000);
        exit(10000);
    end;

    procedure CheckIfAlreadyImported(FileName_P: Text): Boolean
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PostedPhysInvtRecHeader_LT: Record "Pstd. Phys. Invt. Record Hdr";
        ConfirmManagement: Codeunit "Confirm Management";
        FileMgt_LC: Codeunit "File Management";
    begin
        PhysInvtRecordingHeader_LT.Reset();
        PhysInvtRecordingHeader_LT.SetRange("BET FN File Name", FileMgt_LC.GetFileName(FileName_P));
        if PhysInvtRecordingHeader_LT.FindFirst() then
            if not ConfirmManagement.GetResponse(StrSubstNo(FileHasAlreadyBeenImportedErr, PhysInvtRecordingHeader_LT."Order No.", PhysInvtRecordingHeader_LT."Recording No."), true) then
                exit(false);

        PostedPhysInvtRecHeader_LT.Reset();
        PostedPhysInvtRecHeader_LT.SetRange("BET FN File Name", FileMgt_LC.GetFileName(FileName_P));
        if PostedPhysInvtRecHeader_LT.FindFirst() then
            if not ConfirmManagement.GetResponse(StrSubstNo(FileHasAlreadyBeenImportedErr, PostedPhysInvtRecHeader_LT."Order No.", PostedPhysInvtRecHeader_LT."Recording No."), true) then
                exit(false);

        exit(true);
    end;

    procedure CheckInventoryRecordingHeader(var PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"): Boolean
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HasAtLeastOneError_L: Boolean;
        CheckDocumentLbl: Label 'Check Document';
    begin
        PhysInvtRecordingHeader_PT."BET FN Has Error" := false;
        PhysInvtRecordingHeader_PT."BET FN Error Text" := '';
        HasAtLeastOneError_L := false;

        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        PhysInvtRecordingLine_LT.SetFilter("BET FN Import Type", '%1|%2', PhysInvtRecordingLine_LT."BET FN Import Type"::"Import File",
                                                                 PhysInvtRecordingLine_LT."BET FN Import Type"::INVRPT);
        if PhysInvtRecordingLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(PhysInvtRecordingLine_LT.Count(), CheckDocumentLbl);
            repeat
                if not CheckInventoryRecordingLine(PhysInvtRecordingHeader_PT, PhysInvtRecordingLine_LT) then
                    HasAtLeastOneError_L := true;
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);
            until PhysInvtRecordingLine_LT.Next() = 0;
            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;

        if HasAtLeastOneError_L then begin
            PhysInvtRecordingHeader_PT."BET FN Has Error" := true;
            PhysInvtRecordingHeader_PT."BET FN Error Text" := ErrorInLinesErr;
        end;

        PhysInvtRecordingHeader_PT.Modify();
        Commit(); // persist the header error status before returning the validation result
        exit(PhysInvtRecordingHeader_PT."BET FN Has Error");
    end;

    procedure CheckInventoryRecordingLine(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; var PhysInvtRecordingLine_PT: Record "Phys. Invt. Record Line"): Boolean
    var
        ItemReference: Record "Item Reference";
        Location_LT: Record Location;
        DecimalBuffer_L: Decimal;
        IsHandled: Boolean;
        DoExitFalse: Boolean;
    begin
        PhysInvtRecordingLine_PT."BET FN Has Error" := false;
        PhysInvtRecordingLine_PT."BET FN Error Text" := '';

        OnBeforeCheckInventoryRecordingLine(PhysInvtRecordingHeader_PT, PhysInvtRecordingLine_PT, DoExitFalse);
        if DoExitFalse then
            exit(false);

        IsHandled := false;
        OnBeforeCheckLocationCode(PhysInvtRecordingHeader_PT, PhysInvtRecordingLine_PT, IsHandled);
        if not IsHandled then
            //1. Überprüfung Location Code
            if not Location_LT.Get(PhysInvtRecordingLine_PT."BET FN Loc Code Phys Invt File") then begin
                PhysInvtRecordingLine_PT."BET FN Has Error" := true;
                PhysInvtRecordingLine_PT."BET FN Error Text" := AddErrorText(PhysInvtRecordingLine_PT."BET FN Error Text", CopyStr(PhysInvtRecordingLine_PT.FieldCaption("Location Code"), 1, 250));
                PhysInvtRecordingLine_PT.Modify();
                exit(false);
            end else begin
                PhysInvtRecordingLine_PT."Location Code" := PhysInvtRecordingLine_PT."BET FN Loc Code Phys Invt File";
                if PhysInvtRecordingLine_PT."Location Code" <> PhysInvtRecordingHeader_PT."Location Code" then begin
                    PhysInvtRecordingLine_PT."BET FN Has Error" := true;
                    PhysInvtRecordingLine_PT."BET FN Error Text" := AddErrorText(PhysInvtRecordingLine_PT."BET FN Error Text", StrSubstNo(DifferenceDocumentLineAndDocumentNoErr, PhysInvtRecordingLine_PT.FieldCaption("Location Code")));
                    PhysInvtRecordingLine_PT.Modify();
                    exit(false);
                end;
            end;

        //2. GTIN prüfen
        IsHandled := false;
        OnCheckInventoryRecordingLineBeforeCheckGtin(PhysInvtRecordingHeader_PT, PhysInvtRecordingLine_PT, IsHandled);
        if not IsHandled then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", PhysInvtRecordingLine_PT."BET FN GTIN Code Phys Inv File");
            if not ItemReference.FindFirst() then begin
                PhysInvtRecordingLine_PT."BET FN Has Error" := true;
                PhysInvtRecordingLine_PT."BET FN Error Text" := AddErrorText(PhysInvtRecordingLine_PT."BET FN Error Text", CopyStr(PhysInvtRecordingLine_PT.FieldCaption("BET FN GTIN Code Phys Inv File"), 1, 250));
                PhysInvtRecordingLine_PT.Modify();
                exit(false);
            end else begin
                PhysInvtRecordingLine_PT.Validate("Item No.", ItemReference."Item No.");
                PhysInvtRecordingLine_PT.Validate("Variant Code", ItemReference."Variant Code");
            end;
        end;

        //3. Überprüfung der Menge
        if not Evaluate(DecimalBuffer_L, PhysInvtRecordingLine_PT."BET FN Quantity Phys Invt File") then begin
            PhysInvtRecordingLine_PT."BET FN Has Error" := true;
            PhysInvtRecordingLine_PT."BET FN Error Text" := AddErrorText(PhysInvtRecordingLine_PT."BET FN Error Text", CopyStr(PhysInvtRecordingLine_PT.FieldCaption(Quantity), 1, 250));
            PhysInvtRecordingLine_PT.Modify();
            exit(false);
        end else
            PhysInvtRecordingLine_PT.Validate(Quantity, DecimalBuffer_L);
        PhysInvtRecordingLine_PT.Modify();
        exit(true);
    end;

    procedure AddErrorText(CurrentErrorText_P: Text[250]; TextToAdd_P: Text[250]) NewErrorText_R: Text[250]
    begin
        NewErrorText_R := CopyStr(CurrentErrorText_P + ',' + TextToAdd_P, 1, MaxStrLen(NewErrorText_R));
        exit(NewErrorText_R)
    end;

    procedure CreatePhysInvRecFromReceipt(ReceiptNo_P: Code[20]; PhysInvOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvRecHeader_PT: Record "Phys. Invt. Record Header"; LocationCode_P: Code[10])
    var
        PstPhysInvRecHeader_LT: Record "Pstd. Phys. Invt. Record Hdr";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        Dialog: Dialog;
        LineNo_L: Integer;
        CreateHeaderLbl: Label 'create header';
        CreatePhysInvtRecordingLbl: Label 'Create phys. inventory recording...\#1#################', Comment = '%1';
        FromReceiptLbl: Label 'from receipt %1', Comment = '%1';
        LineLbl: Label 'line';
        ReceiptHasAlreadyBeenCopiedErr: Label 'The receipt %1 for location %2 has already been copied in recording %3.', Comment = '%1 %2 %3';
    begin
        PurchRcptLine_LT.SetRange("Document No.", ReceiptNo_P);
        PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
        PurchRcptLine_LT.SetRange("Location Code", LocationCode_P);
        if PurchRcptLine_LT.IsEmpty() then
            exit;

        Clear(PhysInvRecHeader_PT);
        PhysInvRecHeader_PT.SetCurrentKey("BET FN Source No", "Location Code", "BET FN Source Type");
        PhysInvRecHeader_PT.SetRange("BET FN Source Type", 121);
        PhysInvRecHeader_PT.SetRange("BET FN Source No", ReceiptNo_P);
        PhysInvRecHeader_PT.SetRange("Location Code", LocationCode_P);
        if not PhysInvRecHeader_PT.IsEmpty() then begin
            PhysInvRecHeader_PT.FindFirst();
            Error(ReceiptHasAlreadyBeenCopiedErr, ReceiptNo_P, LocationCode_P,
                  PhysInvRecHeader_PT."Order No." + '-' +
                  Format(PhysInvRecHeader_PT."Recording No."));
        end;

        PstPhysInvRecHeader_LT.SetCurrentKey("BET FN Source No", "Location Code", "BET FN Source Type");
        PstPhysInvRecHeader_LT.SetRange("BET FN Source Type", 121);
        PstPhysInvRecHeader_LT.SetRange("BET FN Source No", ReceiptNo_P);
        PstPhysInvRecHeader_LT.SetRange("Location Code", LocationCode_P);
        if not PstPhysInvRecHeader_LT.IsEmpty() then begin
            PstPhysInvRecHeader_LT.FindFirst();
            Error(ReceiptHasAlreadyBeenCopiedErr, ReceiptNo_P, LocationCode_P,
                  PstPhysInvRecHeader_LT."Order No." + '-' +
                  Format(PstPhysInvRecHeader_LT."Recording No."));
        end;

        if not HideDialog_G then begin
            Dialog.Open(CreatePhysInvtRecordingLbl);
            Dialog.Update(1, CreateHeaderLbl);
        end;

        Clear(PhysInvRecHeader_PT);
        PhysInvRecHeader_PT.Init();
        PhysInvRecHeader_PT."Order No." := PhysInvOrderHeader_PT."No.";
        PhysInvRecHeader_PT.Insert(true);

        PhysInvRecHeader_PT."Date Recorded" := WorkDate();
        PhysInvRecHeader_PT."Time Recorded" := Time();
        PhysInvRecHeader_PT."Location Code" := LocationCode_P;
        PhysInvRecHeader_PT."BET FN Source Type" := 121;
        // Purch. Rcpt. Line
        PhysInvRecHeader_PT."BET FN Source No" := ReceiptNo_P;
        PhysInvRecHeader_PT.Description := CopyStr(StrSubstNo(FromReceiptLbl, ReceiptNo_P), 1, MaxStrLen(PhysInvRecHeader_PT.Description));
        PhysInvRecHeader_PT."Allow Recording Without Order" := true;
        PhysInvRecHeader_PT.Modify(); //(true);

        PurchRcptLine_LT.SetRange("Document No.", ReceiptNo_P);
        PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
        PurchRcptLine_LT.SetRange("Location Code", LocationCode_P);
        if PurchRcptLine_LT.FindSet() then
            repeat
                if not HideDialog_G then
                    Dialog.Update(1, LineLbl + ' ' + Format(PurchRcptLine_LT."Line No."));
                CreatePhysInvRecLineFromRcptLine(PhysInvRecHeader_PT, PurchRcptLine_LT, LineNo_L);
            until PurchRcptLine_LT.Next() = 0;

        if not HideDialog_G then
            Dialog.Close();
    end;

    procedure CreatePhysInvRecLineFromRcptLine(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var LineNo_P: Integer)
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
    begin
        if (PurchRcptLine_PT.Type <> PurchRcptLine_PT.Type::Item) or
           (PurchRcptLine_PT."No." = '') or
           (PurchRcptLine_PT.Quantity = 0) then
            exit;

        LineNo_P += 10000;
        PhysInvtRecordingLine_LT.Init();
        PhysInvtRecordingLine_LT."Order No." := PhysInvtRecordingHeader_PT."Order No.";
        PhysInvtRecordingLine_LT."Recording No." := PhysInvtRecordingHeader_PT."Recording No.";
        PhysInvtRecordingLine_LT."Line No." := LineNo_P;
        PhysInvtRecordingLine_LT."Person Recorded" := CopyStr(BETFNHelpersGeneral.ReturnUserId(), 1, 20);
        PhysInvtRecordingLine_LT."Location Code" := PurchRcptLine_PT."Location Code";
        PhysInvtRecordingLine_LT.Recorded := true;
        PhysInvtRecordingLine_LT.Validate(PhysInvtRecordingLine_LT."Item No.", PurchRcptLine_PT."No.");
        PhysInvtRecordingLine_LT.Validate(PhysInvtRecordingLine_LT."Variant Code", PurchRcptLine_PT."Variant Code");
        PhysInvtRecordingLine_LT.Validate(PhysInvtRecordingLine_LT."Unit of Measure Code", PurchRcptLine_PT."Unit of Measure Code");
        PhysInvtRecordingLine_LT.Validate(PhysInvtRecordingLine_LT.Quantity, PurchRcptLine_PT.Quantity);
        PhysInvtRecordingLine_LT."BET FN Source Type" := 121;
        PhysInvtRecordingLine_LT."BET FN Source No" := PurchRcptLine_PT."Document No.";
        PhysInvtRecordingLine_LT."BET FN Source Line No" := PurchRcptLine_PT."Line No.";
        PhysInvtRecordingLine_LT.Insert();

    end;

    procedure SetHideDialog(NewHideDialog_P: Boolean)
    begin
        HideDialog_G := NewHideDialog_P;
    end;

    internal procedure SetCalcQtyExpected(NewCalcQtyExpected: Boolean)
    begin
        CalcQtyExpected := NewCalcQtyExpected;
    end;

    procedure CalcPhysInvOrderByQuery(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var Item_PT: Record Item)
    var
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        ItemForList: Record Item;
        PhysInventoryItemLocation_LQ: Query "BET FN Phys Invt Item Location";
        TempItemList: List of [Code[20]];
        Dia_L: Dialog;
        NextLineNo_L: Integer;
        CalculateDeviancesLbl: Label 'Calculate Deviances #1#', Comment = '%1';
        QueryDataLbl: Label 'Query Data';
        ErrorText_L: Text[250];
        IsHandled: Boolean;
    begin
        // Berechnet die laut System vorh. Artikel und deren erw. Mengen
        IsHandled := false;
        OnBeforeCalcPhysInvOrderByQuery(PhysInventoryOrderHeader_PT, Item_PT, IsHandled);
        if IsHandled then
            exit;

        ItemForList.CopyFilters(Item_PT);
        ItemForList.SetLoadFields("No.");
        if ItemForList.FindSet() then
            repeat
                TempItemList.Add(ItemForList."No.");
            until ItemForList.Next() = 0;

        if TempItemList.Count() = 0 then
            exit;

        Clear(PhysInventoryItemLocation_LQ);
        PhysInventoryItemLocation_LQ.SetFilter(ItemNo_Filter, Item_PT.GetFilter("No."));
        PhysInventoryItemLocation_LQ.SetFilter(VariantCode_Filter, Item_PT.GetFilter("Variant Filter"));
        PhysInventoryItemLocation_LQ.SetFilter(ItemNo2_Filter, Item_PT.GetFilter("No. 2"));
        PhysInventoryItemLocation_LQ.SetFilter(ItemCategoryCode_Filter, Item_PT.GetFilter("Item Category Code"));
        PhysInventoryItemLocation_LQ.SetFilter(Blocked_Filter, Item_PT.GetFilter(Blocked));
        PhysInventoryItemLocation_LQ.SetFilter(VariantBlocked_Filter, Item_PT.GetFilter(Blocked));
        PhysInventoryItemLocation_LQ.SetRange(LocationCode_Filter, PhysInventoryOrderHeader_PT."Location Code");
        PhysInventoryItemLocation_LQ.SetRange(PostingDate_Filter, 0D, PhysInventoryOrderHeader_PT."Posting Date");
        PhysInventoryItemLocation_LQ.Open();

        PhysInventoryOrderLine_LT.Reset();
        PhysInventoryOrderLine_LT.SetRange("Document No.", PhysInventoryOrderHeader_PT."No.");
        if PhysInventoryOrderLine_LT.FindLast() then
            NextLineNo_L := PhysInventoryOrderLine_LT."Line No." + 100
        else
            NextLineNo_L := 100;

        if GuiAllowed() then begin
            Dia_L.Open(CalculateDeviancesLbl);
            Dia_L.Update(1, QueryDataLbl);
        end;

        while PhysInventoryItemLocation_LQ.Read() do begin
            if TempItemList.Contains(PhysInventoryItemLocation_LQ.ItemNo) then
                if (PhysInventoryItemLocation_LQ.ItemLedgerEntryQuantity <> 0)
                    and (PhysInventoryOrderHeader_PT.GetSamePhysInvtOrderLine(
                        PhysInventoryItemLocation_LQ.ItemNo,
                        PhysInventoryItemLocation_LQ.VariantCode,
                        PhysInventoryItemLocation_LQ.LocationCode,
                        '', //without bin code
                        ErrorText_L,
                        PhysInventoryOrderLine_LT) = 0)
                then
                    CreateNewPhysInvtOrderLine(PhysInventoryOrderHeader_PT, PhysInventoryItemLocation_LQ, NextLineNo_L);

            if GuiAllowed() then
                Dia_L.Update(1, PhysInventoryItemLocation_LQ.ItemNo2 + '-' + PhysInventoryItemLocation_LQ.Colour + '-' + PhysInventoryItemLocation_LQ.Size);
        end;

        CalcQtyExpected := false;
        if GuiAllowed() then
            Dia_L.Close();
    end;

    procedure CreateNewPhysInvtOrderLine(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInventoryItemLocation_PQ: Query "BET FN Phys Invt Item Location"; var NextLineNo_P: Integer)
    var
        PhysInvtOrderLine_LT: Record "Phys. Invt. Order Line";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
        SaveOnRecordingLines: Boolean;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateNewPhysInvtOrderLine(PhysInventoryOrderHeader_PT, PhysInventoryItemLocation_PQ, NextLineNo_P, IsHandled);
        if IsHandled then
            exit;

        PhysInvtOrderLine_LT.Init();
        PhysInvtOrderLine_LT."Document No." := PhysInventoryOrderHeader_PT."No.";
        PhysInvtOrderLine_LT."Line No." := NextLineNo_P;

        PhysInvtOrderLine_LT.Validate("Item No.", PhysInventoryItemLocation_PQ.ItemNo);
        PhysInvtOrderLine_LT.Validate("Variant Code", PhysInventoryItemLocation_PQ.VariantCode);
        PhysInvtOrderLine_LT.Validate("Location Code", PhysInventoryItemLocation_PQ.LocationCode);

        PhysInvtOrderLine_LT."Recorded Without Order" := false;
        PhysInvtOrderLine_LT.Validate("Qty. Expected (Base)", PhysInventoryItemLocation_PQ.ItemLedgerEntryQuantity);

        // Berechnung der Menge (basis), Postenart, Pos. Menge, Neg. Menge
        if PhysInvtOrderLine_LT."Qty. Recorded (Base)" - PhysInvtOrderLine_LT."Qty. Expected (Base)" >= 0 then begin
            PhysInvtOrderLine_LT."Entry Type" := PhysInvtOrderLine_LT."Entry Type"::"Positive Adjmt.";
            PhysInvtOrderLine_LT."Quantity (Base)" :=
              PhysInvtOrderLine_LT."Qty. Recorded (Base)" - PhysInvtOrderLine_LT."Qty. Expected (Base)";
            PhysInvtOrderLine_LT."Without Difference" := PhysInvtOrderLine_LT."Quantity (Base)" = 0;
        end else begin
            PhysInvtOrderLine_LT."Entry Type" := PhysInvtOrderLine_LT."Entry Type"::"Negative Adjmt.";
            PhysInvtOrderLine_LT."Quantity (Base)" :=
              PhysInvtOrderLine_LT."Qty. Expected (Base)" - PhysInvtOrderLine_LT."Qty. Recorded (Base)";
        end;

        if PhysInvtOrderLine_LT."Entry Type" = PhysInvtOrderLine_LT."Entry Type"::"Positive Adjmt." then
            PhysInvtOrderLine_LT."Pos. Qty. (Base)" := PhysInvtOrderLine_LT."Quantity (Base)"
        else
            PhysInvtOrderLine_LT."Neg. Qty. (Base)" := PhysInvtOrderLine_LT."Quantity (Base)";

        PhysInvtOrderLine_LT."Qty. Exp. Calculated" := true;
        SaveOnRecordingLines := PhysInvtOrderLine_LT."On Recording Lines";
        if not PhysInvtOrderLine_LT."On Recording Lines" then
            PhysInvtOrderLine_LT."On Recording Lines" := true; // to prevent TestField errors in PhysInvtOrderLine.CalcCosts
        PhysInvtOrderLine_LT.CalcCosts();
        if SaveOnRecordingLines <> PhysInvtOrderLine_LT."On Recording Lines" then
            PhysInvtOrderLine_LT."On Recording Lines" := SaveOnRecordingLines;
        DimensionManagement.AddDimSource(DimSource, Database::Item, PhysInvtOrderLine_LT."Item No.", true);
        PhysInvtOrderLine_LT.CreateDim(DimSource);
        PhysInvtOrderLine_LT.Insert(true);

        if CalcQtyExpected then
            PhysInvtOrderLine_LT.CalcQtyAndTrackLinesExpected();
        OnCreateNewPhysInvtOrderLineFromQuery_OnBeforePhysInvtOrderLineModify(PhysInvtOrderLine_LT, CalcQtyExpected);
        PhysInvtOrderLine_LT.Modify(false);
        NextLineNo_P += 100;
    end;

    procedure FillGenBusPostingGroup(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Gen. Bus. Posting Gr. P. Inv." <> '' then
            PhysInvtOrderHeader."Gen. Bus. Posting Group" := FashionSetup_LT."Gen. Bus. Posting Gr. P. Inv.";
    end;

    procedure CheckIfPhysInvtLineCalcIsAllowed(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        BETFNPhysicalInventoryMgt: Record "BET FN Physical Inventory Mgt";
        CreatedFromPhysInvMgtErr: Label 'The phys. inv. order was created from phys. inventory management as a inventory comparison. No lines are calculated.';
    begin
        // SKe 30.08.2021
        // Aus report 5880.
        if PhysInvtOrderHeader."BET FN Crtd By Phys Invt Mgt" then begin
            BETFNPhysicalInventoryMgt.Reset();
            BETFNPhysicalInventoryMgt.SetRange("Document No.", PhysInvtOrderHeader."No.");
            if not BETFNPhysicalInventoryMgt.FindFirst() and
               (BETFNPhysicalInventoryMgt."Phys. Inventory Type" <> BETFNPhysicalInventoryMgt."Phys. Inventory Type"::"Phys. Inventory")
            then
                Error(CreatedFromPhysInvMgtErr);
        end;
    end;

    internal procedure GetFnSetupUsePhysInventoryQuery(): Boolean
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if not FashionSetup.Get('') then
            Clear(FashionSetup);
        exit(FashionSetup."Use Phys. Inventory Query");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePhysInvGetImportValues(PhysInventoryOrderHeader: Record "Phys. Invt. Order Header"; var PhysInvtRecordingHeader: Record "Phys. Invt. Record Header"; PhysInvtRecordLine: Record "Phys. Invt. Record Line"; StringRead: Text; ConstSeparator: Code[1]; var HeaderCreated: Boolean; FileName: Text; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckLocationCode(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; var PhysInvtRecordingLine_PT: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38558: replaced by GetGTIN. Switch to event OnCheckInventoryRecordingLineBeforeCheckGtin immediately.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnCheckInventoryRecordingLineBeforeCheckEan(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; var PhysInvtRecordingLine_PT: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckInventoryRecordingLineBeforeCheckGtin(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; var PhysInvtRecordingLine_PT: Record "Phys. Invt. Record Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcPhysInvOrderByQuery(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var Item_PT: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckInventoryRecordingLine(PhysInvtRecordingHeader: Record "Phys. Invt. Record Header"; var PhysInvtRecordingLine: Record "Phys. Invt. Record Line"; var DoExitFalse: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewPhysInvtOrderLine(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInventoryItemLocation_PQ: Query "BET FN Phys Invt Item Location"; var NextLineNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateNewPhysInvtOrderLineFromQuery_OnBeforePhysInvtOrderLineModify(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; IsCalcQtyExpected: Boolean)
    begin
    end;

}

