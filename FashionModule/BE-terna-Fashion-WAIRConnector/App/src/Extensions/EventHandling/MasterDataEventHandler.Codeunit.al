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
    local procedure BETFNBrand_OnBeforeModifyEvent(var Rec: Record "BET FN Brand"; var xRec: Record "BET FN Brand"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Season", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNSeason_OnBeforeModifyEvent(var Rec: Record "BET FN Season"; var xRec: Record "BET FN Season"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Collection Header", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNCollectionHeader_OnBeforeModifyEvent(var Rec: Record "BET FN Collection Header"; var xRec: Record "BET FN Collection Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Collection Themes", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNCollectionThemes_OnBeforeModifyEvent(var Rec: Record "BET FN Collection Themes"; var xRec: Record "BET FN Collection Themes"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Colour", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNColour_OnBeforeModifyEvent(var Rec: Record "BET FN Colour"; var xRec: Record "BET FN Colour"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Division", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNDivision_OnBeforeModifyEvent(var Rec: Record "BET FN Division"; var xRec: Record "BET FN Division"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Main Waregroup", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNMainWaregroup_OnBeforeModifyEvent(var Rec: Record "BET FN Main Waregroup"; var xRec: Record "BET FN Main Waregroup"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", OnBeforeModifyEvent, '', false, false)]
    local procedure ItemCategory_OnBeforeModifyEvent(var Rec: Record "Item Category"; var xRec: Record "Item Category"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;


    [EventSubscriber(ObjectType::Table, Database::"BET FN Sizes Assigned", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNSizesAssigned_OnBeforeModifyEvent(var Rec: Record "BET FN Sizes Assigned"; var xRec: Record "BET FN Sizes Assigned"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeModifyEvent, '', false, false)]
    local procedure Item_OnBeforeModifyEvent(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterInsertEvent, '', false, false)]
    local procedure ItemVariant_OnAfterInsertEvent(var Rec: Record "Item Variant")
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
    local procedure ItemReference_OnAfterInsertEvent(var Rec: Record "Item Reference")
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
    local procedure Location_OnBeforeModifyEvent(var Rec: Record Location; var xRec: Record Location; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Fashion Document", OnBeforeModifyEvent, '', false, false)]
    local procedure BETFNFashionDocument_OnBeforeModifyEvent(var Rec: Record "BET FN Fashion Document"; var xRec: Record "BET FN Fashion Document"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET F2W Sync with WAIR" and xRec."BET F2W Sync with WAIR") and RunTrigger then
            Rec.Validate("BET F2W Sync with WAIR", false);
    end;
}