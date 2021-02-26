/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407677 "BET FN MDE One ItemPickWhseMgt"
{

    trigger OnRun()
    begin
    end;


    procedure InitMDEProcessFromOneItemPicking(var MDEProcess_PT: Record "BET FN MDE Process"; var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        WhseDocAssignedErr: Label '%1 %2 was assigned User %3.', Comment = '%1 %2 %3';
        PickCarrStatusErr: Label 'Picking Carriage %1 is in Status %2 and can not used.', Comment = '%1 %2';
    begin
        //Steuerung TEMP extern

        MDEProcess_PT."Source Table" := Database::"Warehouse Activity Header";
        MDEProcess_PT."Source Document Type" := WarehouseActivityHeader_PT.Type::Pick;
        MDEProcess_PT.Type := MDEProcess_PT.Type::"One Item Picking";

        MDEProcess_PT."Source Document No." := WarehouseActivityHeader_PT."No.";

        if PickingCarriageHeader_PT."No." = '' then
            exit;

        if PickingCarriageHeader_PT.Status in [PickingCarriageHeader_PT.Status::"Picking Complete", PickingCarriageHeader_PT.Status::Pack] then
            Error(PickCarrStatusErr, PickingCarriageHeader_PT."No.", Format(PickingCarriageHeader_PT.Status));

        PickingCarriageHeader_PT.TestField(Type, PickingCarriageHeader_PT.Type::"One Item Order");
        PickingCarriageHeader_PT.CalcFields("No. Of Container");
        PickingCarriageHeader_PT.TestField("No. Of Container", 1);//!!

        MDEProcess_PT."Picking Carriage No." := PickingCarriageHeader_PT."No.";
        PickingCarriageHeader_PT.TestField("Location Code");
        MDEProcess_PT."Location Code" := PickingCarriageHeader_PT."Location Code";

        case PickingCarriageHeader_PT.Status of
            PickingCarriageHeader_PT.Status::Open:
                begin
                    // alte Pakete löschen
                    MDEMultiPickWhseMgt_LC.DeletePackagesForPickingCarriage(PickingCarriageHeader_PT);
                    // Kommissionierung erstellen
                    if WarehouseActivityHeader_PT."No." = '' then begin
                        MDEProcess_PT."Source Document No." := MDEMultiPickWhseMgt_LC.CollectWhseShipmentsForMultiPicking(PickingCarriageHeader_PT, MDEProcess_PT."Location Code");
                        WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                    end;

                    PickingCarriageHeader_PT."User-ID Picking" := UserId;
                    PickingCarriageHeader_PT.Modify();
                end;
            PickingCarriageHeader_PT.Status::Picking:
                begin
                    MDEProcess_PT."Source Document No." := MDEMultiPickWhseMgt_LC.FindWhseActivitityPerPickingCarriage(WarehouseActivityHeader_PT, PickingCarriageHeader_PT);
                    WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                end
            else
                Error(PickCarrStatusErr, PickingCarriageHeader_PT."No.", Format(PickingCarriageHeader_PT.Status));
        end;

        //Zueghöriger Benutzer schreiben / aktualisieren
        if WarehouseActivityHeader_PT."Assigned User ID" <> UserId then begin
            if WarehouseActivityHeader_PT."Assigned User ID" <> '' then
                Error(WhseDocAssignedErr, WarehouseActivityHeader_PT.TableCaption, WarehouseActivityHeader_PT."No.", UserId);
            WarehouseActivityHeader_PT.Validate("Assigned User ID", UserId);
            WarehouseActivityHeader_PT.Modify();
        end;
        //prüfen ob jedem WA auch ein Container zugewiesen wurde? Wenn die Multi Order manuell erstellt wurde und nicht über die automatische findung
        MDEMultiPickWhseMgt_LC.CheckAllPickLinesHasAContainerNo(WarehouseActivityHeader_PT, PickingCarriageHeader_PT, false, true); //only Check, ShowError
        //nächste Komm Zeile
        MDEPickWhseMgt_LC.WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PT);
        Commit();
    end;

    #region Calc One Order

    procedure CheckAndCalculatePickingTypInWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        NoOfLines_L: Integer;
        NoOfSumQuantity_L: Decimal;
        IsOneItemOrder_L: Boolean;
    begin
        //WA prüfen ob ggfs. als Ein Artikel Auftrag durch geht.
        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Activate One Item Orders" then
            exit;

        if BEWarehouseSetup_LT."No. of. Order per Pick" <= 0 then
            exit;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        NoOfLines_L := WarehouseShipmentLine_LT.Count;
        WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");
        NoOfSumQuantity_L := WarehouseShipmentLine_LT."Qty. Outstanding";

        IsOneItemOrder_L := (NoOfLines_L <= 1) and
                          (NoOfSumQuantity_L <= 1);

        if IsOneItemOrder_L then begin
            if WarehouseShipmentHeader_PT."BET FN Picking Type" <> WarehouseShipmentHeader_PT."BET FN Picking Type"::"One Item Order" then begin
                //prüfung ob  Kom existiert, sollte nicht Fehlschlagen da ein WA nicht zurück gesetzt werden kann, wenn Komm Zeilen existieren
                //Und bei WA erstellen existieren auch keine Komm Zeilen
                //nur wichtig, wenn das Kennzeichen manuell umgestellt wird
                WarehouseShipmentHeader_PT.Validate("BET FN Picking Type", WarehouseShipmentHeader_PT."BET FN Picking Type"::"One Item Order");
                WarehouseShipmentHeader_PT.Modify();
            end;
        end;
    end;

    #endregion Calc One Order
}

