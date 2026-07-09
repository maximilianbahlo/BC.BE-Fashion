namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Foundation.UOM;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;

/// <summary>
/// Master Data EventHandler codeunit to handle events related to master data tables that are relevant for WAIR synchronization. 
/// </summary>
codeunit 5241095 "Master Data EventHandler"
{
    Access = Internal;
    Permissions =
        tabledata Item = rm;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Brand", OnBeforeModifyEvent, '', false, false)]
    local procedure BrandOnBeforeModify(var Rec: Record "BET FN Brand"; var xRec: Record "BET FN Brand"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Season", OnBeforeModifyEvent, '', false, false)]
    local procedure SeasonOnBeforeModify(var Rec: Record "BET FN Season"; var xRec: Record "BET FN Season"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Collection Header", OnBeforeModifyEvent, '', false, false)]
    local procedure CollectionHeaderOnBeforeModify(var Rec: Record "BET FN Collection Header"; var xRec: Record "BET FN Collection Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;


    [EventSubscriber(ObjectType::Table, Database::"BET FN Colour", OnBeforeModifyEvent, '', false, false)]
    local procedure ColourOnBeforeModify(var Rec: Record "BET FN Colour"; var xRec: Record "BET FN Colour"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Division", OnBeforeModifyEvent, '', false, false)]
    local procedure DivisionOnBeforeModify(var Rec: Record "BET FN Division"; var xRec: Record "BET FN Division"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Main Waregroup", OnBeforeModifyEvent, '', false, false)]
    local procedure MainWaregroupOnBeforeModify(var Rec: Record "BET FN Main Waregroup"; var xRec: Record "BET FN Main Waregroup"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", OnBeforeModifyEvent, '', false, false)]
    local procedure ItemCategoryOnBeforeModify(var Rec: Record "Item Category"; var xRec: Record "Item Category"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Material", OnBeforeModifyEvent, '', false, false)]
    local procedure MaterialOnBeforeModify(var Rec: Record "BET FN Material"; var xRec: Record "BET FN Material"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Unit of Measure", OnBeforeModifyEvent, '', false, false)]
    local procedure UnitOfMeasureOnBeforeModify(var Rec: Record "Unit of Measure"; var xRec: Record "Unit of Measure"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Sizes Assigned", OnBeforeModifyEvent, '', false, false)]
    local procedure SizesAssignedOnBeforeModify(var Rec: Record "BET FN Sizes Assigned"; var xRec: Record "BET FN Sizes Assigned"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeModifyEvent, '', false, false)]
    local procedure ItemOnBeforeModify(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterInsertEvent, '', false, false)]
    local procedure ItemVariantOnAfterInsert(var Rec: Record "Item Variant")
    var
        Item: Record Item;
    begin
        Item.ReadIsolation(IsolationLevel::UpdLock);
        if Item.Get(Rec."Item No.") and Item."BET F2W Sync with WAIR" then begin
            Item.Validate("BET F2W Sync with WAIR", false);
            Item.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Reference", OnAfterInsertEvent, '', false, false)]
    local procedure ItemReferenceOnAfterInsert(var Rec: Record "Item Reference")
    var
        Item: Record Item;
    begin
        if Rec."Reference Type" <> Rec."Reference Type"::"BET FN GTIN" then
            exit;

        Item.ReadIsolation(IsolationLevel::UpdLock);
        if Item.Get(Rec."Item No.") and Item."BET F2W Sync with WAIR" then begin
            Item.Validate("BET F2W Sync with WAIR", false);
            Item.Modify(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, OnBeforeModifyEvent, '', false, false)]
    local procedure LocationOnBeforeModify(var Rec: Record Location; var xRec: Record Location; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Document", OnBeforeModifyEvent, '', false, false)]
    local procedure FashionDocumentOnBeforeModify(var Rec: Record "BET FN Fashion Document"; var xRec: Record "BET FN Fashion Document"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;
}