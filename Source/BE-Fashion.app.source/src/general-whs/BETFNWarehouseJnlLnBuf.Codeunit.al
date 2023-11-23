/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
codeunit 5079417 "BET FN Warehouse Jnl Ln Buf"
{
    // Single Instance Lagerplatzbuchung
    // 
    // beterna SKe 06.06.2019 - erstellt.

    SingleInstance = true;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    var
        BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        ItemUnitOfMeasure_GT: Record "Item Unit of Measure";
        TempWhseJnlLine_GTT: Record "Warehouse Journal Line" temporary;
        TempWhseJournalLine_GTT: Record "Warehouse Journal Line" temporary;
        GotBEWarehouseSetup_G: Boolean;
        GotFashionSetup_G: Boolean;
        ItemEntryRelationCreated_G: Boolean;

    procedure FashionWhsePostingForWhseShipment_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; var TempHandlingSpecification: Record "Tracking Specification"; var IsPosted: Boolean)
    var
        Location_LT: Record Location;
        TempWhseJnlLine2_LTT: Record "Warehouse Journal Line" temporary;
        TempWhseJnlLine_LTT: Record "Warehouse Journal Line" temporary;
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WMSMgt_LC: Codeunit "WMS Management";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte Whse Buchung: Buffer füllen für WA-Buchung. Aufruf erfolgt in Sales-Post
        // Analog "Whse.-Post Shipment" PostWhseJnlLine()
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsPosted := false;
            exit;
        end;

        IsPosted := true;

        Location_LT.Get(PostedWhseShptLine."Location Code");
        if Location_LT."Bin Mandatory" then begin
            CreateWhseJnlLineForWhseShipment_FN(TempWhseJnlLine_LTT, PostedWhseShptLine);
            WMSMgt_LC.CheckWhseJnlLine(TempWhseJnlLine_LTT, 0, 0, false);

            ItemTrackingMgt_LC.SplitWhseJnlLine(TempWhseJnlLine_LTT, TempWhseJnlLine2_LTT, TempHandlingSpecification, false);
            if TempWhseJnlLine2_LTT.Find('-') then
                TempWhseJournalLine_GTT.Reset();
            if TempWhseJournalLine_GTT.FindLast() then
                NextLineNo_L := TempWhseJournalLine_GTT."Line No." + 10000
            else
                NextLineNo_L := 10000;
            repeat
                TempWhseJournalLine_GTT := TempWhseJnlLine2_LTT;
                TempWhseJournalLine_GTT."Line No." := NextLineNo_L;
                NextLineNo_L := NextLineNo_L + 10000;
                TempWhseJournalLine_GTT.Insert();
            until TempWhseJnlLine2_LTT.Next() = 0;
        end;
    end;

    local procedure CreateWhseJnlLineForWhseShipment_FN(var WhseJnlLine: Record "Warehouse Journal Line"; PostedWhseShptLine: Record "Posted Whse. Shipment Line")
    var
        SourceCodeSetup: Record "Source Code Setup";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // beterna SKe 13.06.2019
        // Analog" Whse.-Post Shipment" CreateWhseJnlLine()
        WhseJnlLine.Init();
        WhseJnlLine."Entry Type" := WhseJnlLine."Entry Type"::"Negative Adjmt.";
        WhseJnlLine."Location Code" := PostedWhseShptLine."Location Code";
        WhseJnlLine."From Zone Code" := PostedWhseShptLine."Zone Code";
        WhseJnlLine."From Bin Code" := PostedWhseShptLine."Bin Code";
        WhseJnlLine."Item No." := PostedWhseShptLine."Item No.";
        WhseJnlLine.Description := PostedWhseShptLine.Description;
        WhseJnlLine."Qty. (Absolute)" := PostedWhseShptLine.Quantity;
        WhseJnlLine."Qty. (Absolute, Base)" := PostedWhseShptLine."Qty. (Base)";
        WhseJnlLine."User ID" := BETFNHelpersGeneral.ReturnUserId();
        WhseJnlLine."Variant Code" := PostedWhseShptLine."Variant Code";
        WhseJnlLine."Unit of Measure Code" := PostedWhseShptLine."Unit of Measure Code";
        WhseJnlLine."Qty. per Unit of Measure" := PostedWhseShptLine."Qty. per Unit of Measure";
        WhseJnlLine.SetSource(PostedWhseShptLine."Source Type", PostedWhseShptLine."Source Subtype", PostedWhseShptLine."Source No.", PostedWhseShptLine."Source Line No.", 0);
        WhseJnlLine."Source Document" := PostedWhseShptLine."Source Document";
        WhseJnlLine.SetWhseDocument(WhseJnlLine."Whse. Document Type"::Shipment, PostedWhseShptLine."No.", PostedWhseShptLine."Line No.");
        GetItemUnitOfMeasure_FN(PostedWhseShptLine."Item No.", PostedWhseShptLine."Unit of Measure Code");
        WhseJnlLine.Cubage := WhseJnlLine."Qty. (Absolute)" * ItemUnitOfMeasure_GT.Cubage;
        WhseJnlLine.Weight := WhseJnlLine."Qty. (Absolute)" * ItemUnitOfMeasure_GT.Weight;
        WhseJnlLine."Reference No." := PostedWhseShptLine."Posted Source No.";
        WhseJnlLine."Registering Date" := PostedWhseShptLine."Posting Date";
        //WhseJnlLine."Registering No. Series" := WhseShptHeader."Shipping No. Series";
        SourceCodeSetup.Get();
        case PostedWhseShptLine."Source Document" of
            PostedWhseShptLine."Source Document"::"Purchase Order":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup.Purchases;
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rcpt.";
                end;
            PostedWhseShptLine."Source Document"::"Sales Order":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup.Sales;
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Shipment";
                end;
            PostedWhseShptLine."Source Document"::"Service Order":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup."Service Management";
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Shipment";
                end;
            PostedWhseShptLine."Source Document"::"Purchase Return Order":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup.Purchases;
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rtrn. Shipment";
                end;
            PostedWhseShptLine."Source Document"::"Sales Return Order":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup.Sales;
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted Rtrn. Rcpt.";
                end;
            PostedWhseShptLine."Source Document"::"Outbound Transfer":
                begin
                    WhseJnlLine."Source Code" := SourceCodeSetup.Transfer;
                    WhseJnlLine."Reference Document" := WhseJnlLine."Reference Document"::"Posted T. Shipment";
                end;
        end;

        // analog COD5763 CreateWhseJnlLine():
        BETFNWhsePostShptFuncs.FillFNFieldsOnWarehouseJournalLine(WhseJnlLine, PostedWhseShptLine);
    end;

    local procedure GetItemUnitOfMeasure_FN(ItemNo: Code[20]; UOMCode: Code[10])
    begin
        if (ItemUnitOfMeasure_GT."Item No." <> ItemNo) or
           (ItemUnitOfMeasure_GT.Code <> UOMCode)
        then
            if not ItemUnitOfMeasure_GT.Get(ItemNo, UOMCode) then
                ItemUnitOfMeasure_GT.Init();
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    procedure FashionWhsePostingForWhseReceive_FN(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; var TempTrackingSpecification_PTT: Record "Tracking Specification" temporary; var IsHandled_P: Boolean)
    var
        Location_LT: Record Location;
        WhseJnlLine2_LT: Record "Warehouse Journal Line";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        NextLineNo_L: Integer;
    begin
#pragma warning disable AL0432
        // beterna SKe 14.06.2019
        // Nachgelagerte Whse Buchung: Buffer füllen für WA-Buchung. Aufruf erfolgt in Purch-Post
        // Analog "Whse.-Post Receipt" PostWhseJnlLine()
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsHandled_P := false;
            exit;
        end;

        IsHandled_P := true;

        Location_LT.Get(PostedWhseReceiptLine_PT."Location Code");
        InsertWhseItemEntryRelation_FN(PostedWhseReceiptHeader_PT, PostedWhseReceiptLine_PT, TempTrackingSpecification_PTT);

        if Location_LT."Bin Mandatory" then begin
            InsertTempWhseJnlLine_FN(PostedWhseReceiptLine_PT);

            TempWhseJnlLine_GTT.Get('', '', PostedWhseReceiptLine_PT."Location Code", PostedWhseReceiptLine_PT."Line No.");
            TempWhseJnlLine_GTT."Line No." := 0;
            TempWhseJnlLine_GTT."Reference No." := PostedWhseReceiptLine_PT."Posted Source No.";
            TempWhseJnlLine_GTT."Registering Date" := PostedWhseReceiptLine_PT."Posting Date";
            TempWhseJnlLine_GTT."Whse. Document Type" := TempWhseJnlLine_GTT."Whse. Document Type"::Receipt;
            TempWhseJnlLine_GTT."Whse. Document No." := PostedWhseReceiptLine_PT."No.";
            TempWhseJnlLine_GTT."Whse. Document Line No." := PostedWhseReceiptLine_PT."Line No.";
            TempWhseJnlLine_GTT."Registering No. Series" := PostedWhseReceiptHeader_PT."No. Series";
            OnBeforeRegisterWhseJnlLines(TempWhseJnlLine_GTT, PostedWhseReceiptHeader_PT, PostedWhseReceiptLine_PT);

            ItemTrackingMgt_LC.SplitWhseJnlLine(TempWhseJnlLine_GTT, WhseJnlLine2_LT, TempTrackingSpecification_PTT, false);
            if WhseJnlLine2_LT.Find('-') then
                TempWhseJournalLine_GTT.Reset();
            if TempWhseJournalLine_GTT.FindLast() then
                NextLineNo_L := TempWhseJournalLine_GTT."Line No." + 10000
            else
                NextLineNo_L := 10000;
            repeat
                TempWhseJournalLine_GTT := WhseJnlLine2_LT;
                TempWhseJournalLine_GTT."Line No." := NextLineNo_L;
                NextLineNo_L := NextLineNo_L + 10000;
                TempWhseJournalLine_GTT.Insert();
            until WhseJnlLine2_LT.Next() = 0;
        end;


        TempWhseJnlLine_GTT.Reset();
        TempWhseJnlLine_GTT.DeleteAll();
#pragma warning restore AL0432
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    local procedure InsertWhseItemEntryRelation_FN(var PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header"; var PostedWhseRcptLine_PT: Record "Posted Whse. Receipt Line"; var TempWhseSplitSpecification_PT: Record "Tracking Specification" temporary)
    var
        TempWhseItemEntryRelation_LT: Record "Whse. Item Entry Relation" temporary;
        WhseItemEntryRelation_LT: Record "Whse. Item Entry Relation";
    begin
        // beterna SKe 14.06.2019
        // Analog "Whse.-Post Receipt" InsertWhseItemEntryRelation()
        if ItemEntryRelationCreated_G then begin
            if TempWhseItemEntryRelation_LT.Find('-') then begin
                repeat
                    WhseItemEntryRelation_LT := TempWhseItemEntryRelation_LT;
                    WhseItemEntryRelation_LT.SetSource(
                      Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader_PT."No.", PostedWhseRcptLine_PT."Line No.");
                    WhseItemEntryRelation_LT.Insert();
                until TempWhseItemEntryRelation_LT.Next() = 0;
                ItemEntryRelationCreated_G := false;
            end;
            exit;
        end;
        TempWhseSplitSpecification_PT.Reset();
        if TempWhseSplitSpecification_PT.Find('-') then
            repeat
                WhseItemEntryRelation_LT.InitFromTrackingSpec(TempWhseSplitSpecification_PT);
                WhseItemEntryRelation_LT.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader_PT."No.", PostedWhseRcptLine_PT."Line No.");
                WhseItemEntryRelation_LT.Insert();
            until TempWhseSplitSpecification_PT.Next() = 0;
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    local procedure InsertTempWhseJnlLine_FN(PostedWhseRcptLine_PT: Record "Posted Whse. Receipt Line")
    var
        WhseItemTrackingSetup: Record "Item Tracking Setup";
        Location: Record Location;
        SourceCodeSetup_LT: Record "Source Code Setup";
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
        ItemTrackingMgt_LC: Codeunit "Item Tracking Management";
        WMSMgt_LC: Codeunit "WMS Management";
    begin
#pragma warning disable AL0432
        // beterna SKe 14.06.2019
        // Analog "Whse.-Post Receipt" InsertTempWhseJnlLine()
        TempWhseJnlLine_GTT.Init();
        TempWhseJnlLine_GTT."Entry Type" := TempWhseJnlLine_GTT."Entry Type"::"Positive Adjmt.";
        TempWhseJnlLine_GTT."Line No." := PostedWhseRcptLine_PT."Line No.";
        TempWhseJnlLine_GTT."Location Code" := PostedWhseRcptLine_PT."Location Code";
        TempWhseJnlLine_GTT."To Zone Code" := PostedWhseRcptLine_PT."Zone Code";
        TempWhseJnlLine_GTT."To Bin Code" := PostedWhseRcptLine_PT."Bin Code";
        TempWhseJnlLine_GTT."Item No." := PostedWhseRcptLine_PT."Item No.";
        TempWhseJnlLine_GTT.Description := PostedWhseRcptLine_PT.Description;
        Location.Get(PostedWhseRcptLine_PT."Location Code");
        if Location."Directed Put-away and Pick" then begin
            TempWhseJnlLine_GTT."Qty. (Absolute)" := PostedWhseRcptLine_PT.Quantity;
            TempWhseJnlLine_GTT."Unit of Measure Code" := PostedWhseRcptLine_PT."Unit of Measure Code";
            TempWhseJnlLine_GTT."Qty. per Unit of Measure" := PostedWhseRcptLine_PT."Qty. per Unit of Measure";
            GetItemUnitOfMeasure_FN(PostedWhseRcptLine_PT."Item No.", PostedWhseRcptLine_PT."Unit of Measure Code");
            TempWhseJnlLine_GTT.Cubage := Abs(TempWhseJnlLine_GTT."Qty. (Absolute)") * ItemUnitOfMeasure_GT.Cubage;
            TempWhseJnlLine_GTT.Weight := Abs(TempWhseJnlLine_GTT."Qty. (Absolute)") * ItemUnitOfMeasure_GT.Weight;
        end else begin
            TempWhseJnlLine_GTT."Qty. (Absolute)" := PostedWhseRcptLine_PT."Qty. (Base)";
            TempWhseJnlLine_GTT."Unit of Measure Code" := WMSMgt_LC.GetBaseUOM(PostedWhseRcptLine_PT."Item No.");
            TempWhseJnlLine_GTT."Qty. per Unit of Measure" := 1;
        end;

        TempWhseJnlLine_GTT."Qty. (Absolute, Base)" := PostedWhseRcptLine_PT."Qty. (Base)";
        TempWhseJnlLine_GTT."User ID" := BETFNHelpersGeneral.ReturnUserId();
        TempWhseJnlLine_GTT."Variant Code" := PostedWhseRcptLine_PT."Variant Code";
        TempWhseJnlLine_GTT.SetSource(PostedWhseRcptLine_PT."Source Type", PostedWhseRcptLine_PT."Source Subtype", PostedWhseRcptLine_PT."Source No.", PostedWhseRcptLine_PT."Source Line No.", 0);
        TempWhseJnlLine_GTT."Source Document" := PostedWhseRcptLine_PT."Source Document";
        SourceCodeSetup_LT.Get();
        case PostedWhseRcptLine_PT."Source Document" of
            PostedWhseRcptLine_PT."Source Document"::"Purchase Order":
                begin
                    TempWhseJnlLine_GTT."Source Code" := SourceCodeSetup_LT.Purchases;
                    TempWhseJnlLine_GTT."Reference Document" :=
                      TempWhseJnlLine_GTT."Reference Document"::"Posted Rcpt.";
                end;
            PostedWhseRcptLine_PT."Source Document"::"Sales Order":
                begin
                    TempWhseJnlLine_GTT."Source Code" := SourceCodeSetup_LT.Sales;
                    TempWhseJnlLine_GTT."Reference Document" :=
                      TempWhseJnlLine_GTT."Reference Document"::"Posted Shipment";
                end;
            PostedWhseRcptLine_PT."Source Document"::"Purchase Return Order":
                begin
                    TempWhseJnlLine_GTT."Source Code" := SourceCodeSetup_LT.Purchases;
                    TempWhseJnlLine_GTT."Reference Document" :=
                      TempWhseJnlLine_GTT."Reference Document"::"Posted Rtrn. Shipment";
                end;
            PostedWhseRcptLine_PT."Source Document"::"Sales Return Order":
                begin
                    TempWhseJnlLine_GTT."Source Code" := SourceCodeSetup_LT.Sales;
                    TempWhseJnlLine_GTT."Reference Document" :=
                      TempWhseJnlLine_GTT."Reference Document"::"Posted Rtrn. Rcpt.";
                end;
            PostedWhseRcptLine_PT."Source Document"::"Inbound Transfer":
                begin
                    TempWhseJnlLine_GTT."Source Code" := SourceCodeSetup_LT.Transfer;
                    TempWhseJnlLine_GTT."Reference Document" :=
                      TempWhseJnlLine_GTT."Reference Document"::"Posted T. Receipt";
                end;
        end;

        // analog COD5760 CreateWhseJnlLine
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsOnWarehouseJournalLine(TempWhseJnlLine_GTT, PostedWhseRcptLine_PT);
        OnBeforeInsertTempWhseJnlLine(TempWhseJnlLine_GTT, PostedWhseRcptLine_PT);

        ItemTrackingMgt_LC.GetWhseItemTrkgSetup(PostedWhseRcptLine_PT."Item No.", WhseItemTrackingSetup);
        if WhseItemTrackingSetup."Serial No. Required" then
            PostedWhseRcptLine_PT.TestField("Qty. per Unit of Measure", 1);

        CheckWhseJnlLine(TempWhseJnlLine_GTT);
        TempWhseJnlLine_GTT.Insert();
#pragma warning restore AL0432
    end;

    local procedure CheckWhseJnlLine(var TempWhseJnlLine: Record "Warehouse Journal Line" temporary)
    var
        WMSMgt: Codeunit "WMS Management";
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        OnBeforeCheckWhseJnlLine(TempWhseJnlLine, IsHandled);
        if IsHandled then
            exit;
#pragma warning restore AL0432

        WMSMgt.CheckWhseJnlLine(TempWhseJnlLine, 0, 0, false);
    end;

    procedure FashionWhsePosting_FN(var TempWhseJnlLine_PTT: Record "Warehouse Journal Line" temporary; var TempWhseTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        NextLineNo_L: Integer;
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte Whse Buchung COD80
        GetBEWarehouseSetupSetup();
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then begin
            IsHandled := false;
            exit;
        end;

        IsHandled := true;

        TempWhseJournalLine_GTT.Reset();
        if TempWhseJournalLine_GTT.FindLast() then
            NextLineNo_L := TempWhseJournalLine_GTT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        TempWhseJournalLine_GTT := TempWhseJnlLine_PTT;
        TempWhseJournalLine_GTT."Line No." := NextLineNo_L;
        TempWhseJournalLine_GTT.Insert();
    end;

    procedure GetWhseJnlLinesFromBuffer_FN(var WarehouseJournalLine_PTT: Record "Warehouse Journal Line" temporary)
    begin
        // beterna SKe 06.06.2019
        // Globalen Buffer zurückgeben        
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then
            exit;

        TempWhseJournalLine_GTT.Reset();
        if TempWhseJournalLine_GTT.FindSet() then
            repeat
                WarehouseJournalLine_PTT := TempWhseJournalLine_GTT;
                WarehouseJournalLine_PTT.Insert();
            until TempWhseJournalLine_GTT.Next() = 0;
    end;

    local procedure GetFashionSetup()
    begin
        // beterna SKe 06.06.2019
        // Fashion Setup
        if not GotFashionSetup_G then begin
            FashionSetup_GT.Get();
            GotFashionSetup_G := true;
        end;
    end;

    local procedure GetBEWarehouseSetupSetup()
    begin
        // beterna SKe 06.06.2019
        // BE-Warehouse Setup
        if not GotBEWarehouseSetup_G then begin
            BEWarehouseSetup_GT.Get();
            GotBEWarehouseSetup_G := true;
        end;
    end;

    procedure ClearBuffer()
    begin
        // beterna SKe 07.06.2019
        // Clear global buffer
        if not BEWarehouseSetup_GT."Fashion Whse. Entry Posting" then
            exit;

        TempWhseJournalLine_GTT.Reset();
        TempWhseJournalLine_GTT.DeleteAll();

        TempWhseJnlLine_GTT.Reset();
        TempWhseJnlLine_GTT.DeleteAll();

        Clear(FashionSetup_GT);
        Clear(BEWarehouseSetup_GT);
        Clear(ItemUnitOfMeasure_GT);
        Clear(GotFashionSetup_G);
        Clear(GotBEWarehouseSetup_G);
        Clear(ItemEntryRelationCreated_G);
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseJnlLine(var TempWhseJnlLine: Record "Warehouse Journal Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTempWhseJnlLine(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    begin
    end;

    [Obsolete('replaced by C5407869', '21.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeRegisterWhseJnlLines(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    begin
    end;
}

