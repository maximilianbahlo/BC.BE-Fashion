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

    local procedure CheckWhseJnlLine(var TempWhseJnlLine: Record "Warehouse Journal Line" temporary)
    var
        WMSMgt: Codeunit "WMS Management";
    begin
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
}

