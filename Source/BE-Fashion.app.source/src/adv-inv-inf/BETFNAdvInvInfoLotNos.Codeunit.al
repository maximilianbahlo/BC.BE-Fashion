codeunit 5079415 "BET FN Adv Inv Info Lot Nos"
{
    procedure ShowLotNos(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; SizeFilterGlobal: Text[100])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item: Record Item;
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Advanced Invt Inf with Lots" then
            exit;

        if not Item.Get(BETFNAdvancedInventoryInfo."Item No.") then
            exit;

        if Item."Lot Nos." = '' then
            exit;

        case BETFNAdvancedInventoryInfo."Line Type" of

            BETFNAdvancedInventoryInfo."Line Type"::Location:
                CreateLotInformationLocation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal);

            BETFNAdvancedInventoryInfo."Line Type"::"Sales Order Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Sales Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Purchase Order Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Purchase Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Advice Order Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"BET FN Advice Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Production Output Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Production Order");

            BETFNAdvancedInventoryInfo."Line Type"::"Production Consumption Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Prod. Order Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Assembly Cons. Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Assembly Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Assembly Output Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Assembly Header");

            BETFNAdvancedInventoryInfo."Line Type"::"Transfer Shipment Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 0, Database::"Transfer Line");

            BETFNAdvancedInventoryInfo."Line Type"::"Transfer Receipt Detail":
                CreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, 1, Database::"Transfer Line");
        end;
        OnAfterShowLotNos(BETFNAdvancedInventoryInfo, NextEntryNo, SizeFilterGlobal, Item);
    end;

    local procedure CreateLotInformationLocation(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; SizeFilterGlobal: Text[100])
    var
        BETFNAdvancedInvtInfoMgt: Codeunit "BET FN Advanced Invt Info Mgt";
        BETFNAdvancedInvInfoLotNo: Query "BET FN AdvancedInvInfo LotNo";
        LotTxt: Label 'Inventory per Lot';
    begin
        BETFNAdvancedInventoryInfo.Init();
        BETFNAdvancedInventoryInfo := BETFNAdvancedInventoryInfo2;
        BETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        NextEntryNo += 1;
        BETFNAdvancedInventoryInfo.Indentation := BETFNAdvancedInventoryInfo2.Indentation + 1;
        BETFNAdvancedInventoryInfo.Text := BETFNAdvancedInvtInfoMgt.SetTextIndentation(BETFNAdvancedInventoryInfo.Indentation) + LotTxt;
        BETFNAdvancedInventoryInfo."Lot Group" := true;
        BETFNAdvancedInventoryInfo.Insert();

        Clear(BETFNAdvancedInvInfoLotNo);
        BETFNAdvancedInvInfoLotNo.SetRange(Item_No_, BETFNAdvancedInventoryInfo2."Item No.");
        BETFNAdvancedInvInfoLotNo.SetRange(BET_FN_Colour, BETFNAdvancedInventoryInfo2.Colour);
        BETFNAdvancedInvInfoLotNo.SetRange(BET_FN_Size_Run, BETFNAdvancedInventoryInfo2."Size Run");
        BETFNAdvancedInvInfoLotNo.SetRange(Location_Code, BETFNAdvancedInventoryInfo2."Location Code");
        BETFNAdvancedInvInfoLotNo.SetFilter(BET_FN_Size, SizeFilterGlobal);
        BETFNAdvancedInvInfoLotNo.Open();
        while BETFNAdvancedInvInfoLotNo.Read() do
            CreateNewLine(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo2, NextEntryNo, BETFNAdvancedInventoryInfo2.Indentation + 2, BETFNAdvancedInvInfoLotNo.Lot_No_,
                        Format(BETFNAdvancedInvInfoLotNo.Sum_Quantity), BETFNAdvancedInvInfoLotNo.Variant_Code);
        BETFNAdvancedInvInfoLotNo.Close();

        OnAfterCreateLotInformationLocation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo2, NextEntryNo, SizeFilterGlobal);
    end;

    procedure CreateNewLine(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; Indentation: Integer; LotNo: Code[50]; Quantity: Code[20]; VariantCode: Code[10])
    var
        BETFNAdvancedInvtInfoMgt: Codeunit "BET FN Advanced Invt Info Mgt";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        FieldIndex: Integer;
        LotCaptionTxt: Label 'Lot';
    begin
        BETFNAdvancedInventoryInfo.Init();
        BETFNAdvancedInventoryInfo := BETFNAdvancedInventoryInfo2;
        BETFNAdvancedInventoryInfo."Entry No." := NextEntryNo;
        NextEntryNo += 1;
        BETFNAdvancedInventoryInfo."Lot Line" := true;
        BETFNAdvancedInventoryInfo.Indentation := Indentation;
        BETFNAdvancedInventoryInfo.Text := BETFNAdvancedInvtInfoMgt.SetTextIndentation(BETFNAdvancedInventoryInfo.Indentation) + LotCaptionTxt + ' ' + LotNo;
        BETFNAdvancedInventoryInfo."Lot No." := LotNo;
        BETFNAdvancedInventoryInfo."Total Quantity" := Quantity;
        BETFNAdvancedInventoryInfo.Insert();

        RecordRef.GetTable(BETFNAdvancedInventoryInfo);
        for FieldIndex := BETFNAdvancedInventoryInfo.FieldNo("Variant 1") to BETFNAdvancedInventoryInfo.FieldNo("Variant 40") do begin
            FieldRef := RecordRef.Field(FieldIndex);
            if VariantCode = Format(FieldRef.Value) then begin
                FieldRef := RecordRef.Field(FieldIndex + 100);
                FieldRef.Value(Quantity);
            end else begin
                FieldRef := RecordRef.Field(FieldIndex + 100);
                FieldRef.Value('');
            end;
        end;
        RecordRef.SetTable(BETFNAdvancedInventoryInfo);
        BETFNAdvancedInventoryInfo.Modify();
        OnAfterCreateNewLine(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo2, NextEntryNo, Indentation, LotNo, Quantity, VariantCode)
    end;

    local procedure CreateLotInformation(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; SizeFilterGlobal: Text[100]; SourceSubtype: Integer; SourceType: Integer)
    var
        BETFNAdvInvInfoResEntry: Query "BET FN AdvInvInfo Res Entry";
    begin
        Clear(BETFNAdvInvInfoResEntry);
        BETFNAdvInvInfoResEntry.SetRange(Item_No_, BETFNAdvancedInventoryInfo2."Item No.");
        BETFNAdvInvInfoResEntry.SetRange(BET_FN_Colour, BETFNAdvancedInventoryInfo2.Colour);
        BETFNAdvInvInfoResEntry.SetRange(BET_FN_Size_Run, BETFNAdvancedInventoryInfo2."Size Run");
        BETFNAdvInvInfoResEntry.SetRange(Location_Code, BETFNAdvancedInventoryInfo2."Location Code");
        BETFNAdvInvInfoResEntry.SetRange(Source_ID, BETFNAdvancedInventoryInfo2."Document No.");
        BETFNAdvInvInfoResEntry.SetRange(Source_Subtype, SourceSubtype);
        BETFNAdvInvInfoResEntry.SetRange(Source_Type, SourceType);
        BETFNAdvInvInfoResEntry.SetFilter(BET_FN_Size, SizeFilterGlobal);
        BETFNAdvInvInfoResEntry.Open();
        while BETFNAdvInvInfoResEntry.Read() do
            CreateNewLine(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo2, NextEntryNo, BETFNAdvancedInventoryInfo2.Indentation + 2, BETFNAdvInvInfoResEntry.Lot_No_,
                        Format(BETFNAdvInvInfoResEntry.Sum_Quantity), BETFNAdvInvInfoResEntry.Variant_Code);
        BETFNAdvInvInfoResEntry.Close();
        OnAfterCreateLotInformation(BETFNAdvancedInventoryInfo, BETFNAdvancedInventoryInfo2, NextEntryNo, SizeFilterGlobal, SourceSubtype, SourceType);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateLotInformation(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; SizeFilterGlobal: Text[100]; SourceSubtype: Integer; SourceType: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateNewLine(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; Indentation: Integer; LotNo: Code[50]; Quantity: Code[20]; VariantCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateLotInformationLocation(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var BETFNAdvancedInventoryInfo2: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; SizeFilterGlobal: Text[100])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterShowLotNos(var BETFNAdvancedInventoryInfo: Record "BET FN Advanced Inventory Info"; var NextEntryNo: Integer; var SizeFilterGlobal: Text[100]; Item: Record Item)
    begin
    end;
}