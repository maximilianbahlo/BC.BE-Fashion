/// <summary>
/// [price-management]
/// Modules:
/// </summary>
codeunit 5079258 "BET FN Price Notification Mgt"
{
    Access = Internal;
    Permissions = tabledata "BET FN Price Notif. Entry" = rm,
                  tabledata "Item" = r,
                  tabledata "Location" = r;

    procedure SwitchPriceNotificationStatus(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary)
    begin
        if TempBETFNPriceNotifBuffer."Line Type" = TempBETFNPriceNotifBuffer."Line Type"::Location then
            exit;

        case TempBETFNPriceNotifBuffer.Status of
            TempBETFNPriceNotifBuffer.Status::Open:
                begin
                    TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Completed;
                    SwitchStatus(TempBETFNPriceNotifBuffer, true);
                end;
            TempBETFNPriceNotifBuffer.Status::Completed:
                begin
                    TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Open;
                    SwitchStatus(TempBETFNPriceNotifBuffer, false);
                end;
        end;
    end;

    local procedure SwitchStatus(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; Complete: Boolean)
    var
        CurrentEntryNo: Integer;
    begin
        if TempBETFNPriceNotifBuffer.IsEmpty() then
            exit;

        CurrentEntryNo := TempBETFNPriceNotifBuffer."Entry No.";

        case TempBETFNPriceNotifBuffer."Line Type" of
            TempBETFNPriceNotifBuffer."Line Type"::Location:
                ; // Location is a grouping header only, no status action
            TempBETFNPriceNotifBuffer."Line Type"::"Price Management":
                begin
                    TempBETFNPriceNotifBuffer.SetRange("Location Code", TempBETFNPriceNotifBuffer."Location Code");
                    TempBETFNPriceNotifBuffer.SetRange("Document No.", TempBETFNPriceNotifBuffer."Document No.");

                    if Complete then begin
                        TempBETFNPriceNotifBuffer.ModifyAll(Status, TempBETFNPriceNotifBuffer.Status::Completed);
                        CompleteOpenPriceNotifEntry(TempBETFNPriceNotifBuffer, TempBETFNPriceNotifBuffer.Status::Completed);
                    end else begin
                        TempBETFNPriceNotifBuffer.ModifyAll(Status, TempBETFNPriceNotifBuffer.Status::Open);
                        CompleteOpenPriceNotifEntry(TempBETFNPriceNotifBuffer, TempBETFNPriceNotifBuffer.Status::Open);
                    end;

                    TempBETFNPriceNotifBuffer.Reset();
                end;
            TempBETFNPriceNotifBuffer."Line Type"::Item:
                begin
                    if Complete then begin
                        TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Completed;
                        CompleteOpenPriceNotifEntryItem(TempBETFNPriceNotifBuffer, TempBETFNPriceNotifBuffer.Status::Completed);
                    end else begin
                        TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Open;
                        CompleteOpenPriceNotifEntryItem(TempBETFNPriceNotifBuffer, TempBETFNPriceNotifBuffer.Status::Open);
                    end;
                    TempBETFNPriceNotifBuffer.Modify();
                    CompleteOpenPriceMgt(TempBETFNPriceNotifBuffer, Complete);
                end;
        end;

        TempBETFNPriceNotifBuffer.Reset();
        TempBETFNPriceNotifBuffer.Get(CurrentEntryNo);
    end;

    local procedure CompleteOpenPriceNotifEntry(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; Status: Enum "BET FN Price Mgt Status")
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
    begin
        TempBETFNPriceNotifBuffer.SetRange("Line Type", TempBETFNPriceNotifBuffer."Line Type"::Item);
        if TempBETFNPriceNotifBuffer.FindSet(true) then
            repeat
                BETFNPriceNotifEntry.ReadIsolation(BETFNPriceNotifEntry.ReadIsolation::UpdLock);
                BETFNPriceNotifEntry.Get(TempBETFNPriceNotifBuffer."Source Entry No.");
                BETFNPriceNotifEntry.Status := Status;
                BETFNPriceNotifEntry.Modify();
            until TempBETFNPriceNotifBuffer.Next() = 0;
    end;

    local procedure CompleteOpenPriceNotifEntryItem(TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; Status: Enum "BET FN Price Mgt Status")
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
    begin
        BETFNPriceNotifEntry.ReadIsolation(BETFNPriceNotifEntry.ReadIsolation::UpdLock);
        if BETFNPriceNotifEntry.Get(TempBETFNPriceNotifBuffer."Source Entry No.") then begin
            BETFNPriceNotifEntry.Status := Status;
            BETFNPriceNotifEntry.Modify();
        end;
    end;

    local procedure CompleteOpenPriceMgt(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; Complete: Boolean)
    begin
        TempBETFNPriceNotifBuffer.SetRange("Location Code", TempBETFNPriceNotifBuffer."Location Code");
        TempBETFNPriceNotifBuffer.SetRange("Document No.", TempBETFNPriceNotifBuffer."Document No.");
        TempBETFNPriceNotifBuffer.SetRange("Line Type", TempBETFNPriceNotifBuffer."Line Type"::Item);
        if Complete then
            TempBETFNPriceNotifBuffer.SetRange(Status, TempBETFNPriceNotifBuffer.Status::Open)
        else
            TempBETFNPriceNotifBuffer.SetRange(Status, TempBETFNPriceNotifBuffer.Status::Completed);

        if TempBETFNPriceNotifBuffer.IsEmpty() then begin
            TempBETFNPriceNotifBuffer.SetRange("Line Type", TempBETFNPriceNotifBuffer."Line Type"::"Price Management");
            TempBETFNPriceNotifBuffer.SetRange(Status);
            if TempBETFNPriceNotifBuffer.FindLast() then begin
                if Complete then
                    TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Completed
                else
                    TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Open;
                TempBETFNPriceNotifBuffer.Modify();
            end;
        end;

        TempBETFNPriceNotifBuffer.Reset();
    end;

    [Obsolete('#50692 Pending removal - use LoadPriceNotifPage instead (will be removed in [30.5])', '28.5')]
    procedure LoadPriceNotificationPage(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; LocationFilter: Code[10]; Filtered: Boolean; StatusFilter: Enum "BET FN Price Mgt Status")
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        BETFNPriceNotifEntry2: Record "BET FN Price Notif. Entry";
        ItemVariab: Record Item;
        Location: Record Location;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        xLocationCode: Code[10];
        xDocumentNo: Code[20];
        EntryNo: Integer;
        GettingPriceNotificationsLbl: Label 'Getting Price Notifications...';
    begin
        if not TempBETFNPriceNotifBuffer.IsTemporary() then
            exit;

        TempBETFNPriceNotifBuffer.DeleteAll();

        if LocationFilter = '' then
            LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);

        BETFNPriceNotifEntry.Reset();
        BETFNPriceNotifEntry.SetCurrentKey("Location Code", "Document No.", "Item No.", "Colour Code");
        BETFNPriceNotifEntry.SetRange("Location Code", LocationFilter);
        if Filtered then
            BETFNPriceNotifEntry.SetRange(Status, StatusFilter);
        OnAfterSetFilterOnBETFNPriceNotifEntry(BETFNPriceNotifEntry);

        if BETFNPriceNotifEntry.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNPriceNotifEntry.Count(), GettingPriceNotificationsLbl);
            xDocumentNo := '';
            xLocationCode := '';
            EntryNo := 0;
            repeat
                BETFNDialogMgt.UpdateDialog(0);

                if xLocationCode <> BETFNPriceNotifEntry."Location Code" then begin
                    TempBETFNPriceNotifBuffer.Init();
                    TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                    EntryNo += 1;
                    TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::Location;
                    TempBETFNPriceNotifBuffer.Indentation := 1;
                    Location.Get(BETFNPriceNotifEntry."Location Code");
                    TempBETFNPriceNotifBuffer.Description := Location.Name;
                    TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertLocationLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                    TempBETFNPriceNotifBuffer.Insert();
                end;

                if (xDocumentNo <> BETFNPriceNotifEntry."Document No.") or (xLocationCode <> BETFNPriceNotifEntry."Location Code") then begin
                    TempBETFNPriceNotifBuffer.Init();
                    TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                    EntryNo += 1;
                    TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::"Price Management";
                    TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Document No.";
                    TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."Document No." := BETFNPriceNotifEntry."Document No.";
                    TempBETFNPriceNotifBuffer.Indentation := 2;
                    BETFNPriceNotifEntry2.Reset();
                    BETFNPriceNotifEntry2.SetRange("Document No.", BETFNPriceNotifEntry."Document No.");
                    BETFNPriceNotifEntry2.SetRange("Location Code", BETFNPriceNotifEntry."Location Code");
                    BETFNPriceNotifEntry2.SetRange(Status, BETFNPriceNotifEntry2.Status::Open);

                    if BETFNPriceNotifEntry2.IsEmpty() then
                        TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Completed;

                    TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertPriceMgtLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                    TempBETFNPriceNotifBuffer.Insert();
                end;

                TempBETFNPriceNotifBuffer.Init();
                TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                EntryNo += 1;
                TempBETFNPriceNotifBuffer."Source Entry No." := BETFNPriceNotifEntry."Entry No.";
                TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::Item;
                TempBETFNPriceNotifBuffer.Indentation := 3;
                TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Item No.";
                TempBETFNPriceNotifBuffer."Document No." := BETFNPriceNotifEntry."Document No.";
                TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                TempBETFNPriceNotifBuffer."Item No." := BETFNPriceNotifEntry."Item No.";
                TempBETFNPriceNotifBuffer."Colour Code" := BETFNPriceNotifEntry."Colour Code";
                TempBETFNPriceNotifBuffer.Inventory := BETFNPriceNotifEntry.Inventory;
                TempBETFNPriceNotifBuffer."Transfer Inventory" := BETFNPriceNotifEntry."Transfer Inventory";
                TempBETFNPriceNotifBuffer."Current Gross Sales Price" := BETFNPriceNotifEntry."Current Gross Sales Price";
                TempBETFNPriceNotifBuffer."New Gross Sales Price" := BETFNPriceNotifEntry."New Gross Sales Price";
                TempBETFNPriceNotifBuffer.Status := BETFNPriceNotifEntry.Status;
                ItemVariab.Get(BETFNPriceNotifEntry."Item No.");
                TempBETFNPriceNotifBuffer.Description := ItemVariab.Description;
                TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                OnBeforeInsertItemLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                TempBETFNPriceNotifBuffer.Insert();

                xDocumentNo := BETFNPriceNotifEntry."Document No.";
                xLocationCode := BETFNPriceNotifEntry."Location Code";
            until BETFNPriceNotifEntry.Next() = 0;
        end;

        BETFNDialogMgt.CloseDialog();

        TempBETFNPriceNotifBuffer.Reset();
        if not TempBETFNPriceNotifBuffer.IsEmpty() then
            TempBETFNPriceNotifBuffer.FindSet();
    end;

    procedure LoadPriceNotifPage(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; LocationFilter: Code[10]; Filtered: Boolean; StatusFilter: Enum "BET FN Price Mgt Status"; ReductionDateFilter: Text)
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        BETFNPriceNotifEntry2: Record "BET FN Price Notif. Entry";
        ItemVariab: Record Item;
        Location: Record Location;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        xLocationCode: Code[10];
        xDocumentNo: Code[20];
        EntryNo: Integer;
        GettingPriceNotificationsLbl: Label 'Getting Price Notifications...';
    begin
        if not TempBETFNPriceNotifBuffer.IsTemporary() then
            exit;

        TempBETFNPriceNotifBuffer.DeleteAll();

        if LocationFilter = '' then
            LocationFilter := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);

        BETFNPriceNotifEntry.Reset();
        BETFNPriceNotifEntry.SetCurrentKey("Location Code", "Document No.", "Item No.", "Colour Code");
        BETFNPriceNotifEntry.SetRange("Location Code", LocationFilter);
        BETFNPriceNotifEntry.SetFilter("Reduction Date", ReductionDateFilter);
        if Filtered then
            BETFNPriceNotifEntry.SetRange(Status, StatusFilter);
        OnAfterSetFilterOnBETFNPriceNotifEntry(BETFNPriceNotifEntry);

        if BETFNPriceNotifEntry.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNPriceNotifEntry.Count(), GettingPriceNotificationsLbl);
            xDocumentNo := '';
            xLocationCode := '';
            EntryNo := 0;
            repeat
                BETFNDialogMgt.UpdateDialog(0);

                if xLocationCode <> BETFNPriceNotifEntry."Location Code" then begin
                    TempBETFNPriceNotifBuffer.Init();
                    TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                    EntryNo += 1;
                    TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::Location;
                    TempBETFNPriceNotifBuffer.Indentation := 1;
                    Location.Get(BETFNPriceNotifEntry."Location Code");
                    TempBETFNPriceNotifBuffer.Description := Location.Name;
                    TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertLocationLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                    TempBETFNPriceNotifBuffer.Insert();
                end;

                if (xDocumentNo <> BETFNPriceNotifEntry."Document No.") or (xLocationCode <> BETFNPriceNotifEntry."Location Code") then begin
                    TempBETFNPriceNotifBuffer.Init();
                    TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                    EntryNo += 1;
                    TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::"Price Management";
                    TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Document No.";
                    TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                    TempBETFNPriceNotifBuffer."Document No." := BETFNPriceNotifEntry."Document No.";
                    TempBETFNPriceNotifBuffer.Indentation := 2;
                    BETFNPriceNotifEntry2.Reset();
                    BETFNPriceNotifEntry2.SetRange("Document No.", BETFNPriceNotifEntry."Document No.");
                    BETFNPriceNotifEntry2.SetRange("Location Code", BETFNPriceNotifEntry."Location Code");
                    BETFNPriceNotifEntry2.SetRange(Status, BETFNPriceNotifEntry2.Status::Open);

                    if BETFNPriceNotifEntry2.IsEmpty() then
                        TempBETFNPriceNotifBuffer.Status := TempBETFNPriceNotifBuffer.Status::Completed;

                    TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                    OnBeforeInsertPriceMgtLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                    TempBETFNPriceNotifBuffer.Insert();
                end;

                TempBETFNPriceNotifBuffer.Init();
                TempBETFNPriceNotifBuffer."Entry No." := EntryNo;
                EntryNo += 1;
                TempBETFNPriceNotifBuffer."Source Entry No." := BETFNPriceNotifEntry."Entry No.";
                TempBETFNPriceNotifBuffer."Line Type" := TempBETFNPriceNotifBuffer."Line Type"::Item;
                TempBETFNPriceNotifBuffer.Indentation := 3;
                TempBETFNPriceNotifBuffer."No." := BETFNPriceNotifEntry."Item No.";
                TempBETFNPriceNotifBuffer."Document No." := BETFNPriceNotifEntry."Document No.";
                TempBETFNPriceNotifBuffer."Location Code" := BETFNPriceNotifEntry."Location Code";
                TempBETFNPriceNotifBuffer."Item No." := BETFNPriceNotifEntry."Item No.";
                TempBETFNPriceNotifBuffer."Colour Code" := BETFNPriceNotifEntry."Colour Code";
                TempBETFNPriceNotifBuffer.Inventory := BETFNPriceNotifEntry.Inventory;
                TempBETFNPriceNotifBuffer."Transfer Inventory" := BETFNPriceNotifEntry."Transfer Inventory";
                TempBETFNPriceNotifBuffer."Current Gross Sales Price" := BETFNPriceNotifEntry."Current Gross Sales Price";
                TempBETFNPriceNotifBuffer."New Gross Sales Price" := BETFNPriceNotifEntry."New Gross Sales Price";
                TempBETFNPriceNotifBuffer.Status := BETFNPriceNotifEntry.Status;
                ItemVariab.Get(BETFNPriceNotifEntry."Item No.");
                TempBETFNPriceNotifBuffer.Description := ItemVariab.Description;
                TempBETFNPriceNotifBuffer."Reduction Date" := BETFNPriceNotifEntry."Reduction Date";
                OnBeforeInsertItemLine(TempBETFNPriceNotifBuffer, BETFNPriceNotifEntry);
                TempBETFNPriceNotifBuffer.Insert();

                xDocumentNo := BETFNPriceNotifEntry."Document No.";
                xLocationCode := BETFNPriceNotifEntry."Location Code";
            until BETFNPriceNotifEntry.Next() = 0;
        end;

        BETFNDialogMgt.CloseDialog();

        TempBETFNPriceNotifBuffer.Reset();
        if not TempBETFNPriceNotifBuffer.IsEmpty() then
            TempBETFNPriceNotifBuffer.FindSet();
    end;

    procedure CreatePrintJobsForLocation(var TempBETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary)
    var
        TempPrintBuffer: Record "BET FN Price Notif. Buffer" temporary;
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        CurrentLocationCode: Code[10];
        CurrentEntryNo: Integer;
    begin
        CurrentLocationCode := TempBETFNPriceNotifBuffer."Location Code";
        CurrentEntryNo := TempBETFNPriceNotifBuffer."Entry No.";

        TempBETFNPriceNotifBuffer.SetRange("Location Code", CurrentLocationCode);
        TempBETFNPriceNotifBuffer.SetRange("Line Type", TempBETFNPriceNotifBuffer."Line Type"::Item);
        if TempBETFNPriceNotifBuffer.FindSet() then
            repeat
                TempPrintBuffer.Init();
                TempPrintBuffer.TransferFields(TempBETFNPriceNotifBuffer);
                TempPrintBuffer.Insert();
            until TempBETFNPriceNotifBuffer.Next() = 0;

        TempBETFNPriceNotifBuffer.Reset();
        TempBETFNPriceNotifBuffer.Get(CurrentEntryNo);

        BETFNLabelPrintJobMgt.CreateMultiplePrintJobsFromPriceNotifications(TempPrintBuffer);
    end;

    [InternalEvent(false)]
    local procedure OnAfterSetFilterOnBETFNPriceNotifEntry(var BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [InternalEvent(false)]
    local procedure OnBeforeInsertLocationLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [InternalEvent(false)]
    local procedure OnBeforeInsertPriceMgtLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;

    [InternalEvent(false)]
    local procedure OnBeforeInsertItemLine(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer" temporary; BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry")
    begin
    end;
}
