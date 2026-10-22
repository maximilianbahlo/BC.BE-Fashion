/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
codeunit 5594070 "BET FN Value Added Serv. Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Value Added Serv. Ass." = rid,
        tabledata "BET FN Value Added Serv. Group" = r,
        tabledata "BET FN Value Added Serv.GrLine" = r,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Purchase Header" = r,
        tabledata "Sales Header" = r,
        tabledata "Vendor" = r;

    procedure CustomerOnAfterValidateValueAddedServiceGroup(var Customer_PT: Record Customer; var xCustomer_PT: Record Customer; CurrFieldNo_P: Integer)
    var
        ValueAddedServiceGroup_LT: Record "BET FN Value Added Serv. Group";
        RecRef_LRR: RecordRef;
    begin
        if (xCustomer_PT."BET FN Value Added ServGr. Cod" <> '') and
            (Customer_PT."BET FN Value Added ServGr. Cod" <> xCustomer_PT."BET FN Value Added ServGr. Cod")
        then begin
            ValueAddedServiceGroup_LT.Get(xCustomer_PT."BET FN Value Added ServGr. Cod");
            if not Customer_PT.IsTemporary() then begin
                Clear(RecRef_LRR);
                RecRef_LRR.GetTable(Customer_PT);
                DetachValueAddedServicesFromGroup(ValueAddedServiceGroup_LT, RecRef_LRR);
            end;
        end;

        if Customer_PT."BET FN Value Added ServGr. Cod" <> '' then begin
            ValueAddedServiceGroup_LT.Get(Customer_PT."BET FN Value Added ServGr. Cod");
            if not Customer_PT.IsTemporary() then begin
                Clear(RecRef_LRR);
                RecRef_LRR.GetTable(Customer_PT);
                AttachValueAddedServicesFromGroup(ValueAddedServiceGroup_LT, RecRef_LRR);
            end;
        end;
    end;

    procedure EditValueAddedServices(RecRef_PRR: RecordRef; DocumentColumnsVisible_P: Boolean; IsMasterData_P: Boolean)
    var
        ValueAddedServicesAssigned_LP: Page "BET FN Value Added Serv. Ass.";
    begin
        ValueAddedServicesAssigned_LP.SetParameters(DocumentColumnsVisible_P, IsMasterData_P);
        ValueAddedServicesAssigned_LP.EditValueAddedServices(RecRef_PRR);
        ValueAddedServicesAssigned_LP.Run();
    end;

    procedure InsertValueAddedServices(DstRecRef_PRR: RecordRef; Unconditionally_P: Boolean; FieldNo_P: Integer)
    var
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Vendor_LT: Record Vendor;
        SrcRecRef_LRR: RecordRef;
        IsHandled: Boolean;
    begin
        OnBeforeInsertValueAddedService(DstRecRef_PRR, IsHandled);
        if IsHandled then
            exit;

        case DstRecRef_PRR.Number() of
            36:
                begin
                    DstRecRef_PRR.SetTable(SalesHeader_LT);
                    case FieldNo_P of
                        SalesHeader_LT.FieldNo("Sell-to Customer No."):
                            begin
                                if not Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.") then
                                    exit;
                                SrcRecRef_LRR.GetTable(Customer_LT);
                            end;
                        else
                            exit;
                    end;
                end;
            38:
                begin
                    DstRecRef_PRR.SetTable(PurchaseHeader_LT);
                    case FieldNo_P of
                        PurchaseHeader_LT.FieldNo("Buy-from Vendor No."):
                            begin
                                if not Vendor_LT.Get(PurchaseHeader_LT."Buy-from Vendor No.") then
                                    exit;
                                SrcRecRef_LRR.GetTable(Vendor_LT);
                            end;
                        else
                            exit;
                    end;
                end;
            37:
                begin
                    DstRecRef_PRR.SetTable(SalesLine_LT);
                    case FieldNo_P of
                        SalesLine_LT.FieldNo("No."):      //No.
                            if SalesLine_LT."No." <> '' then
                                case SalesLine_LT.Type of
                                    SalesLine_LT.Type::Item:
                                        begin
                                            if not Item_LT.Get(SalesLine_LT."No.") then
                                                exit;
                                            SrcRecRef_LRR.GetTable(Item_LT);
                                        end;
                                    else
                                        exit;
                                end
                            else
                                exit;
                        SalesLine_LT.FieldNo("Sell-to Customer No."):
                            if SalesLine_LT."Sell-to Customer No." <> '' then begin
                                if not Customer_LT.Get(SalesLine_LT."Sell-to Customer No.") then
                                    exit;
                                SrcRecRef_LRR.GetTable(Customer_LT);
                            end else
                                exit;
                        else
                            exit;
                    end;
                    SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
                end;
            39:
                begin
                    DstRecRef_PRR.SetTable(PurchaseLine_LT);
                    case FieldNo_P of
                        PurchaseLine_LT.FieldNo("No."):      //No.
                            if PurchaseLine_LT."No." <> '' then
                                case PurchaseLine_LT.Type of
                                    PurchaseLine_LT.Type::Item:
                                        begin
                                            if not Item_LT.Get(PurchaseLine_LT."No.") then
                                                exit;
                                            SrcRecRef_LRR.GetTable(Item_LT);
                                        end;
                                    else
                                        exit;
                                end;
                        PurchaseLine_LT.FieldNo("Buy-from Vendor No."):
                            if PurchaseLine_LT."Buy-from Vendor No." <> '' then begin
                                if not Vendor_LT.Get(PurchaseLine_LT."Buy-from Vendor No.") then
                                    exit;
                                SrcRecRef_LRR.GetTable(Vendor_LT);
                            end;
                        else
                            exit;
                    end;
                    PurchaseHeader_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.");
                end else
                        exit;
        end;

        if CheckVASExists(SrcRecRef_LRR) then
            AttachValueAddedService(SrcRecRef_LRR, DstRecRef_PRR, Unconditionally_P);

        OnAfterInsertValueAddedService(SrcRecRef_LRR, DstRecRef_PRR, Unconditionally_P, FieldNo_P);
    end;

    procedure AttachValueAddedService(SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; Unconditionally_P: Boolean)
    var
        DstValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
        SrcValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        EditRecordedServices_Qst: Label 'There are already services recorded. Do you want to edit these services?';
        EditServices_Qst: Label 'Do you want to edit the services?';
        OverwriteRecords_Qst: Label 'There are already services recorded. Do you want to overwrite these services?';
    begin
        OnBeforeAttachValueAddedService(SrcRecRef_PRR, DstRecRef_PRR, Unconditionally_P, IsHandled);
        if IsHandled then
            exit;


        //Quellmehrwertdienste abfiltern
        if not IsVASInFilter(SrcValueAddedServicesAssigned_LT, SrcRecRef_PRR, DstRecRef_PRR) then begin
            if not Unconditionally_P then
                // Message(CreateFailureMessage(SrcArray_L));
                if CheckVASExists(DstRecRef_PRR) then
                    if ConfirmManagement.GetResponse(EditRecordedServices_Qst, true) then
                        EditValueAddedServices(DstRecRef_PRR, false, false);
            exit;
        end;

        if CheckVASExists(DstRecRef_PRR) then
            if not Unconditionally_P then begin
                if ConfirmManagement.GetResponse(OverwriteRecords_Qst, false) then
                    DeleteValueAddedService(DstRecRef_PRR, SrcRecRef_PRR.Number());
            end else
                DeleteValueAddedService(DstRecRef_PRR, SrcRecRef_PRR.Number());

        repeat
            DstValueAddedServicesAssigned_LT.Init();
            DstValueAddedServicesAssigned_LT.TransferFields(SrcValueAddedServicesAssigned_LT);
            DstValueAddedServicesAssigned_LT."Entry No." := 0;
            if SrcValueAddedServicesAssigned_LT."Master Data" then begin
                DstValueAddedServicesAssigned_LT."Origin Master Table No." := SrcRecRef_PRR.Number();
                DstValueAddedServicesAssigned_LT."Origin Source SystemId" := SrcRecRef_PRR.Field(SrcRecRef_PRR.SystemIdNo()).Value();
                DstValueAddedServicesAssigned_LT.SetSourceNoFields(DstRecRef_PRR);
            end;
            DstValueAddedServicesAssigned_LT.SetSource(DstRecRef_PRR, false);
            DstValueAddedServicesAssigned_LT.Insert(true);
        until SrcValueAddedServicesAssigned_LT.Next() = 0;

        if not Unconditionally_P then
            if ConfirmManagement.GetResponse(EditServices_Qst, true) then
                EditValueAddedServices(DstRecRef_PRR, false, false);

        OnAfterAttachValueAddedService(SrcRecRef_PRR, DstRecRef_PRR, Unconditionally_P);
    end;

    procedure AttachValueAddedServicesFromGroup(ValueAddedServiceGroup_PT: Record "BET FN Value Added Serv. Group"; RecRef_PRR: RecordRef)
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
        ValueAddedServiceGroupLine_LT: Record "BET FN Value Added Serv.GrLine";
    begin
        ValueAddedServiceGroupLine_LT.Reset();
        ValueAddedServiceGroupLine_LT.SetRange("VAS Group Code", ValueAddedServiceGroup_PT.Code);
        if ValueAddedServiceGroupLine_LT.Find('-') then
            repeat
                ValueAddedServicesAssigned_LT.Init();
                ValueAddedServicesAssigned_LT."Entry No." := 0;
                ValueAddedServicesAssigned_LT.SetSource(RecRef_PRR, true);
                ValueAddedServicesAssigned_LT.Validate("Value Added Service Code", ValueAddedServiceGroupLine_LT."Value Added Service Code");
                ValueAddedServicesAssigned_LT.Sequence := ValueAddedServiceGroupLine_LT.Sequence;
                ValueAddedServicesAssigned_LT."VAS Group Code" := ValueAddedServiceGroupLine_LT."VAS Group Code";
                ValueAddedServicesAssigned_LT.Insert(true);
            until ValueAddedServiceGroupLine_LT.Next() = 0;
    end;

    procedure DetachValueAddedServicesFromGroup(ValueAddedServiceGroup_PT: Record "BET FN Value Added Serv. Group"; RecRef_PRR: RecordRef)
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
    begin
        ValueAddedServicesAssigned_LT.Reset();
        ValueAddedServicesAssigned_LT.SetRange("Master Data", true);
        ValueAddedServicesAssigned_LT.SetRange("Source Table", RecRef_PRR.Number());
        ValueAddedServicesAssigned_LT.SetRange("Source SystemId", RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value());
        ValueAddedServicesAssigned_LT.SetRange("VAS Group Code", ValueAddedServiceGroup_PT.Code);
        if not ValueAddedServicesAssigned_LT.IsEmpty() then
            ValueAddedServicesAssigned_LT.DeleteAll();
    end;

    procedure GetTempVASFromFilter(var TempVASAssigned_PT: Record "BET FN Value Added Serv. Ass."; SourceTable_P: Integer; SourceSystemId_P: Guid)
    begin
        TempVASAssigned_PT.DeleteAll();
        AddVASToTemp(TempVASAssigned_PT, SourceTable_P, SourceSystemId_P);
    end;

    local procedure AddVASToTemp(var TempVASAssigned_PT: Record "BET FN Value Added Serv. Ass."; SourceTable_P: Integer; SourceSystemId_P: Guid)
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
    begin
        ValueAddedServicesAssigned_LT.Reset();
        ValueAddedServicesAssigned_LT.SetCurrentKey("Source Table", "Source SystemId");
        ValueAddedServicesAssigned_LT.SetRange("Source Table", SourceTable_P);
        ValueAddedServicesAssigned_LT.SetRange("Source SystemId", SourceSystemId_P);
        if ValueAddedServicesAssigned_LT.Find('-') then
            repeat
                if not TempVASAssigned_PT.Get(ValueAddedServicesAssigned_LT."Entry No.") then begin
                    TempVASAssigned_PT.Init();
                    TempVASAssigned_PT := ValueAddedServicesAssigned_LT;
                    TempVASAssigned_PT.Insert();
                end;
            until ValueAddedServicesAssigned_LT.Next() = 0;
    end;

    procedure CheckVASExists(RecRef_PRR: RecordRef): Boolean
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
    begin
        //Test, ob Mehrwertdienste schon vorhanden
        ValueAddedServicesAssigned_LT.Reset();
        ValueAddedServicesAssigned_LT.SetCurrentKey("Source Table", "Source SystemId");
        ValueAddedServicesAssigned_LT.SetRange("Source Table", RecRef_PRR.Number());
        ValueAddedServicesAssigned_LT.SetRange("Source SystemId", RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value());
        ValueAddedServicesAssigned_LT.SetRange(Disabled, false);
        exit(not ValueAddedServicesAssigned_LT.IsEmpty());
    end;

    procedure IsVASInFilter(var ValueAddedServicesAssigned_PT: Record "BET FN Value Added Serv. Ass."; SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef): Boolean
    begin
        //Quellmehrwertdienste abfiltern
        ValueAddedServicesAssigned_PT.Reset();
        ValueAddedServicesAssigned_PT.SetCurrentKey("Source Table", "Source SystemId");
        ValueAddedServicesAssigned_PT.SetRange("Source Table", SrcRecRef_PRR.Number());
        ValueAddedServicesAssigned_PT.SetRange("Source SystemId", SrcRecRef_PRR.Field(SrcRecRef_PRR.SystemIdNo()).Value());

        case DstRecRef_PRR.Number() of
            Database::"Sales Header":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Document);
            Database::"Sales Line":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Position);
            Database::"Purchase Header":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Document);
            Database::"Purchase Line":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Position);
            Database::"Warehouse Shipment Header":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Document);
            Database::"Warehouse Shipment Line":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Position);
            Database::"Posted Whse. Shipment Header":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Document);
            Database::"Posted Whse. Shipment Line":
                ValueAddedServicesAssigned_PT.SetRange("VAS Applies-To", ValueAddedServicesAssigned_PT."VAS Applies-To"::Position);
            else
                exit(false);
        end;

        OnBeforeExitIsVASInFilter(ValueAddedServicesAssigned_PT, SrcRecRef_PRR, DstRecRef_PRR);
        exit(ValueAddedServicesAssigned_PT.FindSet(false));
    end;

    procedure DeleteValueAddedService(RecRef_PRR: RecordRef; OriginallyTableNo_P: Integer)
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
    begin
        //Löschen vorhandener Mehrwertdienste
        ValueAddedServicesAssigned_LT.Reset();
        ValueAddedServicesAssigned_LT.SetCurrentKey("Source Table", "Source SystemId");
        ValueAddedServicesAssigned_LT.SetRange("Source Table", RecRef_PRR.Number());
        ValueAddedServicesAssigned_LT.SetRange("Source SystemId", RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value());
        if OriginallyTableNo_P <> 0 then
            ValueAddedServicesAssigned_LT.SetRange("Origin Master Table No.", OriginallyTableNo_P);

        if not ValueAddedServicesAssigned_LT.IsEmpty() then
            ValueAddedServicesAssigned_LT.DeleteAll(true);
    end;

    procedure CreateFailureMessage(RecRef_PRR: RecordRef) FailureMessage: Text
    var
        FailureMessage_Err: Label 'For %1 are no texts recorded', Comment = '%1 = ';
    begin
        FailureMessage := StrSubstNo(FailureMessage_Err, RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value());
    end;

    procedure TraceRecordInsert(RecRef_PRR: RecordRef; Unconditionally_P: Boolean; FieldNo_P: Integer)
    begin
        InsertValueAddedServices(RecRef_PRR, Unconditionally_P, FieldNo_P);
    end;

    procedure TraceRecordChange(xRecRef_PRR: RecordRef; RecRef_PRR: RecordRef; FieldNo_P: Integer; Unconditionally_P: Boolean; OriginallyTableNo_P: Integer)
    var
        FieldRef: FieldRef;
        xFieldRef: FieldRef;
    begin
        FieldRef := RecRef_PRR.Field(FieldNo_P);
        xFieldRef := xRecRef_PRR.Field(FieldNo_P);

        if FieldRef.Value() <> xFieldRef.Value() then begin
            DeleteValueAddedService(RecRef_PRR, OriginallyTableNo_P);
            InsertValueAddedServices(RecRef_PRR, Unconditionally_P, FieldNo_P);
        end;
    end;

    procedure TraceRecordDelete(RecRef_PRR: RecordRef)
    begin
        DeleteValueAddedService(RecRef_PRR, 0);
    end;

    procedure TraceSalesLineOnInsert(SalesLine_PT: Record "Sales Line")
    var
        RecRef_LRR: RecordRef;
    begin
        if not (SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::Order, SalesLine_PT."Document Type"::"Return Order"]) then
            exit;

        RecRef_LRR.GetTable(SalesLine_PT);
        TraceRecordInsert(RecRef_LRR, true, SalesLine_PT.FieldNo("Sell-to Customer No."));
        TraceRecordInsert(RecRef_LRR, true, SalesLine_PT.FieldNo("No."));
    end;

    procedure TraceSalesLineOnDelete(SalesLine_PT: Record "Sales Line")
    var
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(SalesLine_PT);
        TraceRecordDelete(RecRef_LRR);
    end;

    procedure TraceSalesLineValidates(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line"; FieldNo_P: Integer)
    var
        SalesLineCheck: Record "Sales Line";
        RecRef_LRR: RecordRef;
        xRecRef_LRR: RecordRef;
    begin
        if not (SalesLine_PT."Document Type" in [SalesLine_PT."Document Type"::Order, SalesLine_PT."Document Type"::"Return Order"]) then
            exit;

        if SalesLineCheck.GetBySystemId(SalesLine_PT.SystemId) then begin
            RecRef_LRR.GetTable(SalesLine_PT);
            xRecRef_LRR.GetTable(xSalesLine_PT);
            case xSalesLine_PT.Type of
                xSalesLine_PT.Type::Item:
                    if FieldNo_P = SalesLine_PT.FieldNo("No.") then begin
                        TraceRecordChange(xRecRef_LRR, RecRef_LRR, SalesLine_PT.FieldNo("Sell-to Customer No."), true, Database::Customer);
                        TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::Item);
                    end;
            end;
        end;
    end;

    procedure TraceSalesHeaderOnInsert(var SalesHeader_PT: Record "Sales Header")
    var
        RecRef_LRR: RecordRef;
    begin
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"]) then
            exit;

        RecRef_LRR.GetTable(SalesHeader_PT);
        TraceRecordInsert(RecRef_LRR, true, SalesHeader_PT.FieldNo("Sell-to Customer No."));
    end;

    procedure TraceSalesHeaderOnDelete(var SalesHeader_PT: Record "Sales Header")
    var
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(SalesHeader_PT);
        TraceRecordDelete(RecRef_LRR);
    end;

    procedure TraceSalesHeaderValidates(var SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; FieldNo_P: Integer)
    var
        RecRef_LRR: RecordRef;
        xRecRef_LRR: RecordRef;
    begin
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"]) then
            exit;

        if SalesHeader_PT."No." <> '' then begin
            RecRef_LRR.GetTable(SalesHeader_PT);
            xRecRef_LRR.GetTable(xSalesHeader_PT);
            TraceRecordChange(xRecRef_LRR, RecRef_LRR, FieldNo_P, true, Database::Customer);
        end;
    end;

    procedure TraceSalesHeaderOnCopyDocument(var SalesHeader_PT: Record "Sales Header")
    var
        RecRef_LRR: RecordRef;
    begin
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::"Return Order"]) then
            exit;

        RecRef_LRR.GetTable(SalesHeader_PT);
        DeleteValueAddedService(RecRef_LRR, Database::Customer);
        TraceRecordInsert(RecRef_LRR, true, SalesHeader_PT.FieldNo("Sell-to Customer No."));
    end;

    procedure TraceWhseShptHeaderOnDelete(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(WarehouseShipmentHeader_PT);
        TraceRecordDelete(RecRef_LRR);
    end;

    procedure TraceWhseShptLineOnDelete(WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(WarehouseShipmentLine_PT);
        TraceRecordDelete(RecRef_LRR);
    end;

    procedure VASSalesHeader2WhseShptHeader(var SalesHeader_PT: Record "Sales Header"; var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        DstRecRef_LRR: RecordRef;
        SrcRecRef_LRR: RecordRef;
    begin
        SrcRecRef_LRR.GetTable(SalesHeader_PT);
        DstRecRef_LRR.GetTable(WhseShptHeader_PT);

        AttachValueAddedService(SrcRecRef_LRR, DstRecRef_LRR, true);
    end;

    procedure VASSalesLine2WhseShptLine(var SalesLine_PT: Record "Sales Line"; var WhseShptLine_PT: Record "Warehouse Shipment Line")
    var
        DstRecRef_LRR: RecordRef;
        SrcRecRef_LRR: RecordRef;
    begin
        SrcRecRef_LRR.GetTable(SalesLine_PT);
        DstRecRef_LRR.GetTable(WhseShptLine_PT);

        AttachValueAddedService(SrcRecRef_LRR, DstRecRef_LRR, true);
    end;

    procedure VASWhseShptHeader2PostedWhseShptHeader(var WhseShptHeader_PT: Record "Warehouse Shipment Header"; var PostedWhseShptHeader_PT: Record "Posted Whse. Shipment Header")
    var
        DstRecRef_LRR: RecordRef;
        SrcRecRef_LRR: RecordRef;
    begin
        SrcRecRef_LRR.GetTable(WhseShptHeader_PT);
        DstRecRef_LRR.GetTable(PostedWhseShptHeader_PT);

        AttachValueAddedService(SrcRecRef_LRR, DstRecRef_LRR, true);
    end;

    procedure VASWhseShptLine2PostedWhseShptLine(var WhseShptLine_PT: Record "Warehouse Shipment Line"; var PostedWhseShptLine_PT: Record "Posted Whse. Shipment Line")
    var
        DstRecRef_LRR: RecordRef;
        SrcRecRef_LRR: RecordRef;
    begin
        SrcRecRef_LRR.GetTable(WhseShptLine_PT);
        DstRecRef_LRR.GetTable(PostedWhseShptLine_PT);

        AttachValueAddedService(SrcRecRef_LRR, DstRecRef_LRR, true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertValueAddedService(DstRecRef_PRR: RecordRef; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertValueAddedService(SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; Unconditionally_P: Boolean; FieldNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAttachValueAddedService(SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; var Unconditionally: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAttachValueAddedService(SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef; Unconditionally_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExitIsVASInFilter(var ValueAddedServicesAssigned_PT: Record "BET FN Value Added Serv. Ass."; SrcRecRef_PRR: RecordRef; DstRecRef_PRR: RecordRef)
    begin
    end;
}

