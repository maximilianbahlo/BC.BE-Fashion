codeunit 5407812 T_27_Item_EH
{
    // beterna OST 12.01.18 OnAfterModifyEvent für BE.Commerce
    // beterna MTH 27.07.18 #1158 Gewichte von Artikelvariante
    // beterna CLI 19.10.2018 - EventSubscriber-Funktionen angepasst
    //                        - Funktionen "WebshopCallUpdateItem" und "UpdateWeights" in Codeunit 5079410 Item Functions ausgelagert
    //                        - Funktion OnAfterValidateItemCategory hinzugefügt
    // beterna KWE 09.08.2019 - "OnAfterValidateNo2", "OnAfterValidateDescription", "OnAfterValidateVendorItemNo",
    //                          "OnAfterValidateSeason", "OnAfterValidateBrand", "OnAfterValidateDivision",
    //                          "OnAfterValidateNOSStartingDate", "OnAfterValidateNOSEndingDate", "OnAfterValidateNOS",
    //                          "OnAfterValidateFDim1", "OnAfterValidateFDim2", "OnAfterValidateFDim3", "OnAfterValidateFDim4",
    //                          "OnAfterValidateFDim5", "OnAfterValidateFDim6", "OnAfterValidateFDim7", "OnAfterValidateFDim8",
    //                          "OnAfterValidateFDim9", "OnAfterValidateFDim10", "OnAfterValidatePurchaseType",
    //                          "OnAfterValidateIngredient", "OnAfterValidateDepositoryItem", "OnAfterValidateNoCheckUnitCostNecessary",
    //                          "OnAfterValidateWebshopItem", "OnAfterValidateRetailConsigmentType", "OnAfterValidateItemCategoryCode",
    //                          "OnBeforeValidateBaseUnitOfMeasure" hinzugefügt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna OST 12.01.18
        // Be-Commerce ping to webshop
        if RunTrigger then
            ItemFunctions_LC.WebshopCallUpdateItem(Rec, xRec);  // beterna CLI 19.10.2018
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Net Weight', false, false)]
    local procedure OnAfterValidateNetWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna CLI 19.10.2018...
        //UpdateWeights(Rec,xRec,CurrFieldNo);    // beterna MTH 27.07.18
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
        // ...beterna CLI 19.10.2018
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Gross Weight', false, false)]
    local procedure OnAfterValidateGrossWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna CLI 19.10.2018...
        //UpdateWeights(Rec,xRec,CurrFieldNo);    // beterna MTH 27.07.18
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
        // ...beterna CLI 19.10.2018
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Item Category Code', false, false)]
    local procedure OnAfterValidateItemCategory(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateItemCategory(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'No. 2', false, false)]
    local procedure OnAfterValidateNo2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 No. 2 - OnValidate().
        ItemFunctions_LC.CheckItemNo2_FN(Rec);  // Fashion BEDAV LT 20.04.15
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Description', false, false)]
    local procedure OnAfterValidateDescription(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Description - OnValidate().
        ItemFunctions_LC.CreateCorrectionEntryLineForDescription_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnAfterValidateVendorItemNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor Item No. - OnValidate().
        ItemFunctions_LC.CreateCorrectionEntryLineForVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Ident Numbers Type', false, false)]
    local procedure OnAfterValidateIdentNumbersType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ident Numbers Type - OnValidate().
        ItemFunctions_LC.OnAfterValidateIdentNumbersType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Season', false, false)]
    local procedure OnAfterValidateSeason(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Season - OnValidate().
        ItemFunctions_LC.OnAfterValidateSeason_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Brand', false, false)]
    local procedure OnAfterValidateBrand(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Brand - OnValidate().
        ItemFunctions_LC.CreateCorrectionEntryLineForBrand_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterDeleteRelatedData', '', false, false)]
    local procedure OnAfterDeleteRelatedData(Item: Record Item)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 DeleteRelatedData().
        ItemFunctions_LC.DeleteRelatedData_FN(Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Replenishment by', false, false)]
    local procedure OnAfterValidateReplenishmentBy(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Replenishment by - OnValidate().
        ItemFunctions_LC.OnAfterValidateReplenishmentBy_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Division', false, false)]
    local procedure OnAfterValidateDivision(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Division - OnValidate().
        ItemFunctions_LC.OnAfterValidateDivision_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Main Waregroup', false, false)]
    local procedure OnAfterValidateMainWaregroup(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Main Waregroup - OnValidate().
        ItemFunctions_LC.OnAfterValidateMainWaregroup_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'NOS Starting Date', false, false)]
    local procedure OnAfterValidateNOSStartingDate(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS Starting Date - OnValidate().
        ItemFunctions_LC.OnAfterValidateNOSStartingDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'NOS Ending Date', false, false)]
    local procedure OnAfterValidateNOSEndingDate(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS Ending Date - OnValidate().
        ItemFunctions_LC.OnAfterValidateNOSEndingDate_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'NOS', false, false)]
    local procedure OnAfterValidateNOS(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS - OnValidate().
        ItemFunctions_LC.OnAfterValidateNOS_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim1', false, false)]
    local procedure OnAfterValidateFDim1(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim1 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim1_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim2', false, false)]
    local procedure OnAfterValidateFDim2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim2 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim2_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim3', false, false)]
    local procedure OnAfterValidateFDim3(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim3 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim3_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim4', false, false)]
    local procedure OnAfterValidateFDim4(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim4 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim4_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim5', false, false)]
    local procedure OnAfterValidateFDim5(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim5 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim5_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim6', false, false)]
    local procedure OnAfterValidateFDim6(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim6 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim6_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim7', false, false)]
    local procedure OnAfterValidateFDim7(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim7 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim7_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim8', false, false)]
    local procedure OnAfterValidateFDim8(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim8 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim8_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim9', false, false)]
    local procedure OnAfterValidateFDim9(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim9 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim9_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'FDim10', false, false)]
    local procedure OnAfterValidateFDim10(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim10 - OnValidate().
        ItemFunctions_LC.OnAfterValidateFDim10_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Purchase Type', false, false)]
    local procedure OnAfterValidatePurchaseType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Purchase Type - OnValidate().
        ItemFunctions_LC.OnAfterValidatePurchaseType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Ingredient', false, false)]
    local procedure OnAfterValidateIngredient(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ingredient - OnValidate().
        ItemFunctions_LC.OnAfterValidateIngredient_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Depository Item', false, false)]
    local procedure OnAfterValidateDepositoryItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Depository Item - OnValidate().
        ItemFunctions_LC.OnAfterValidateDepositoryItem_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'No Check Unit Cost necessary', false, false)]
    local procedure OnAfterValidateNoCheckUnitCostNecessary(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 No Check Unit Cost necessary - OnValidate().
        ItemFunctions_LC.OnAfterValidateNoCheckUnitCostNecessary_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Webshop Item', false, false)]
    local procedure OnAfterValidateWebshopItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Webshop Item - OnValidate().
        ItemFunctions_LC.OnAfterValidateWebshopItem_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Retail Consigment Type', false, false)]
    local procedure OnAfterValidateRetailConsigmentType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Retail Consigment Type - OnValidate().
        ItemFunctions_LC.OnAfterValidateRetailConsigmentType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Item Category Code', false, false)]
    local procedure OnAfterValidateItemCategoryCode(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Item Category Code - OnValidate().
        ItemFunctions_LC.OnAfterValidateItemCategoryCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Vendor No.', false, false)]
    local procedure OnAfterValidateVendorNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor No. - OnValidate().
        ItemFunctions_LC.OnAfterValidateVendorNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnBeforeValidateEvent', 'Base Unit of Measure', false, false)]
    local procedure OnBeforeValidateBaseUnitOfMeasure(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Base Unit of Measure - OnValidate().
        ItemFunctions_LC.OnBeforeValidateBaseUnitOfMeasure_FN(Rec, xRec, CurrFieldNo);
    end;
}

