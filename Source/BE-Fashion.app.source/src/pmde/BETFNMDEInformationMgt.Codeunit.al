/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407680 "BET FN MDE Information Mgt"
{

    trigger OnRun()
    begin
    end;


    procedure GetMDEScanTitle(): Text[20]
    var
        Text001_L: Label 'Input/Scanfield';
    begin
        exit(Text001_L);
    end;


    procedure GetEANCaption(): Text
    var
        Text001_L: Label 'EAN';
    begin
        exit(Text001_L);
    end;


    procedure GetPickingCarriageCaption(): Text
    var
        Text001_L: Label 'Picking Carriage';
    begin
        exit(Text001_L);
    end;


    procedure LookUpLogisticDocument(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; InputBarcode_P: Text; Type_P: Option WarehouseShipment,WarehouseActivity): Boolean
    var
        Text001_L: Label 'Current Location is %1. Whse. Shipment %2 assigned to Location %3.';
    begin
        Clear(WarehouseActivityHeader_PT);
        Clear(WarehouseShipmentHeader_PT);
        case Type_P of
            Type_P::WarehouseActivity:
                LookUpWarehouseActivity(InputBarcode_P, WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
            Type_P::WarehouseShipment:
                LookUpWarehouseShipment(InputBarcode_P, WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
        end;

        exit(true);
    end;

    local procedure LookUpWarehouseActivity(InputBarcode_P: Text; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        WarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        DiffPickDocuments_L: Integer;
        NoOfDocumentsAllow_L: Integer;
        DocsCounter_L: Integer;
        EnoughDocs_L: Boolean;
    begin
        NoOfDocumentsAllow_L := 0; //all Anzeigen
        if InputBarcode_P <> '' then begin
            if not WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, InputBarcode_P) then
                exit(false);
        end else begin
            WarehouseActivityHeader_PT.Reset();
            WarehouseActivityHeader_PT.SetRange(Type, WarehouseActivityHeader_PT.Type::Pick);

            //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
            WarehouseActivityHeader_LTT.Reset();
            WarehouseActivityHeader_LTT.DeleteAll();
            Clear(DocsCounter_L);
            Clear(EnoughDocs_L);
            WarehouseActivityHeader_LTT.SetCurrentKey("BET FN MDE Sorting Sequence");

            //1. mir zugwiesen
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", UserId);
            MDEGeneralMgt_LC.CollectWhseActivityHeaders(WarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);
            //2. Leer
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", '');
            MDEGeneralMgt_LC.CollectWhseActivityHeaders(WarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);

            if not (PAGE.RunModal(PAGE::"BET FN MDE Warehouse Activ Lt", WarehouseActivityHeader_LTT) = ACTION::LookupOK) then begin
                Clear(WarehouseActivityHeader_PT);
                exit(false);
            end;
            WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_LTT.Type, WarehouseActivityHeader_LTT."No.");
            if WarehouseActivityHeader_PT."BET FN Whse Document No" <> '' then
                WarehouseShipmentHeader_PT.Get(WarehouseActivityHeader_PT."BET FN Whse Document No");
        end;
    end;

    local procedure LookUpWarehouseShipment(InputBarcode_P: Text; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        WarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
    begin
        if InputBarcode_P <> '' then begin
            if not WarehouseShipmentHeader_PT.Get(InputBarcode_P) then
                exit(false)
            else begin
                CheckAndChooseWhseActivityHeader(WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
            end;
        end else begin

            WarehouseShipmentHeader_PT.Reset();
            if not (PAGE.RunModal(PAGE::"Warehouse Shipment List", WarehouseShipmentHeader_PT) = ACTION::LookupOK) then begin
                Clear(WarehouseActivityHeader_PT);
                Clear(WarehouseActivityHeader_PT);
                exit(false);
            end;

            CheckAndChooseWhseActivityHeader(WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
        end;
    end;

    local procedure CheckAndChooseWhseActivityHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
    begin
        //Existiert nur ein Warehouse Activity, wenn nicht Auswählen lassen
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        if not WarehouseActivityLine_LT.FindFirst then
            exit;

        WarehouseActivityLine_LT.SetFilter("No.", '<>%1', WarehouseActivityLine_LT."No.");
        if WarehouseActivityLine_LT.IsEmpty() then begin
            WarehouseActivityLine_LT.SetRange("No.");
            WarehouseActivityLine_LT.FindFirst;
            WarehouseActivityHeader_PT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.");
            exit; // OK, nur ein Komm Beleg
        end;


        WarehouseActivityHeader_LTT.Reset();
        WarehouseActivityHeader_LTT.DeleteAll();

        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        WarehouseActivityLine_LT.FindSet();
        repeat
            if not WarehouseActivityHeader_LTT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.") then begin
                WarehouseActivityHeader_LTT.Init();
                WarehouseActivityHeader_LTT.Type := WarehouseActivityLine_LT."Activity Type";
                WarehouseActivityHeader_LTT."No." := WarehouseActivityLine_LT."No.";
                WarehouseActivityHeader_LTT.Insert();
            end;
        until WarehouseActivityLine_LT.Next() = 0;


        if not (PAGE.RunModal(PAGE::"BET FN MDE Warehouse Activ Lt", WarehouseActivityHeader_LTT) = ACTION::LookupOK) then begin
            Clear(WarehouseActivityHeader_PT);
            exit(false);
        end;

        WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_LTT.Type, WarehouseActivityHeader_LTT."No.");
        exit(true);
    end;


    procedure CalcValues(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var Quantity_P: Decimal; var OutstandingQuantity_P: Decimal; var ToPick_P: Decimal; var Picked_P: Decimal)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        GetQtyFromRegWhseActLine_LQ: Query "BET FN GetQtyFrmRegWhseActivLn";
    begin
        Clear(Quantity_P);
        Clear(OutstandingQuantity_P);
        Clear(ToPick_P);
        Clear(Picked_P);
        if WarehouseActivityHeader_PT."No." <> '' then begin
            WarehouseActivityLine_LT.Reset();
            WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
            WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
            WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
            WarehouseActivityLine_LT.CalcSums("Qty. Outstanding");

            Clear(GetQtyFromRegWhseActLine_LQ);
            GetQtyFromRegWhseActLine_LQ.SetRange(Whse_Activity_No, WarehouseActivityHeader_PT."No.");
            GetQtyFromRegWhseActLine_LQ.SetRange(Type, WarehouseActivityHeader_PT.Type);
            if GetQtyFromRegWhseActLine_LQ.Open() then
                GetQtyFromRegWhseActLine_LQ.Read;


            Quantity_P := WarehouseActivityLine_LT."Qty. Outstanding" + GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
            OutstandingQuantity_P := WarehouseActivityLine_LT."Qty. Outstanding";
            Picked_P := GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
            ToPick_P := Quantity_P - Picked_P;
        end else
            if WarehouseShipmentHeader_PT."No." <> '' then begin
                WarehouseShipmentLine_LT.Reset();
                WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
                WarehouseShipmentLine_LT.CalcSums(Quantity, "Qty. Outstanding", "Qty. Picked");

                Quantity_P := WarehouseShipmentLine_LT.Quantity;
                OutstandingQuantity_P := WarehouseShipmentLine_LT."Qty. Outstanding";
                Picked_P := WarehouseShipmentLine_LT."Qty. Picked";
                ToPick_P := WarehouseShipmentLine_LT."Qty. Outstanding" - Picked_P;
            end;
    end;


    procedure ShowCalcValueLines(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        //die berechneten Werte aus CalcValues auf POS Ebene anzeigen
        WarehouseActivityLine_LTT.Reset();
        WarehouseActivityLine_LTT.DeleteAll();

        if WarehouseActivityHeader_PT."No." <> '' then begin
            WarehouseActivityLine_LT.Reset();
            WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
            WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
            WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
            WarehouseActivityLine_LT.FindSet();
            repeat
                if not WarehouseActivityLine_LTT.Get(WarehouseActivityLine_LTT."Activity Type"::Pick, WarehouseActivityLine_LT."Whse. Document No.", WarehouseActivityLine_LT."Whse. Document Line No.") then begin
                    WarehouseActivityLine_LTT.Init();
                    WarehouseActivityLine_LTT.TransferFields(WarehouseActivityLine_LT);
                    WarehouseActivityLine_LTT."Activity Type" := WarehouseActivityLine_LTT."Activity Type"::Pick;
                    WarehouseActivityLine_LTT."No." := WarehouseActivityLine_LT."Whse. Document No.";
                    WarehouseActivityLine_LTT."Line No." := WarehouseActivityLine_LT."Whse. Document Line No.";
                    WarehouseActivityLine_LTT.Insert();
                    UpdateValues(WarehouseActivityLine_LTT);
                end;
            until WarehouseActivityLine_LT.Next() = 0;
        end else
            if WarehouseShipmentHeader_PT."No." <> '' then begin
                WarehouseShipmentLine_LT.Reset();
                WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
                WarehouseShipmentLine_LT.FindSet();
                repeat
                    if not WarehouseActivityLine_LTT.Get(WarehouseActivityLine_LTT."Activity Type"::Pick, WarehouseActivityLine_LT."Whse. Document No.", WarehouseActivityLine_LT."Whse. Document Line No.") then begin
                        WarehouseActivityLine_LTT.Init();
                        WarehouseActivityLine_LTT."Activity Type" := WarehouseActivityLine_LTT."Activity Type"::Pick;
                        WarehouseActivityLine_LTT."No." := WarehouseShipmentLine_LT."No.";
                        WarehouseActivityLine_LTT."Line No." := WarehouseShipmentLine_LT."Line No.";
                        WarehouseActivityLine_LTT.Insert();
                        UpdateValues(WarehouseActivityLine_LTT);
                    end;
                until WarehouseShipmentHeader_PT.Next() = 0;
            end;

        WarehouseActivityLine_LTT.Reset();
        PAGE.RunModal(PAGE::"BET FN MDE Whse Activitiy Lns", WarehouseActivityLine_LTT);
    end;

    local procedure UpdateValues(var WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine_LT.Get(WarehouseActivityLine_PTT."No.", WarehouseActivityLine_PTT."Line No.");
        WarehouseActivityLine_PTT.Quantity := WarehouseShipmentLine_LT.Quantity;
        WarehouseActivityLine_PTT."Qty. Outstanding" := WarehouseShipmentLine_LT."Qty. Outstanding" - WarehouseShipmentLine_LT."Qty. Picked";
        WarehouseActivityLine_PTT."Qty. Handled" := WarehouseShipmentLine_LT."Qty. Picked";
        WarehouseActivityLine_PTT."Qty. to Handle" := WarehouseShipmentLine_LT."Qty. Outstanding";
        WarehouseActivityLine_PTT.Modify();
    end;
}

