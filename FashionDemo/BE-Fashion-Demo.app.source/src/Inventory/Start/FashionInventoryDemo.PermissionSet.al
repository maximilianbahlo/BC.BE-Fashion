namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.DemoData.Foundation;
using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.UOM;
using Microsoft.Inventory.Intrastat;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Setup;
using Microsoft.Inventory.Tracking;
using Microsoft.Projects.Resources.Resource;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Structure;

permissionset 5594451 "Fashion Inventory Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Inventory Demo', MaxLength = 30;

    Permissions =
        codeunit "All Address Labels" = X,
        codeunit "BE-Fashion Inventory Impl" = X,
        codeunit "Create Availability Entries" = X,
        codeunit "Create Brand" = X,
        codeunit "Create Cancel Reason" = X,
        codeunit "Create Colour" = X,
        codeunit "Create Division" = X,
        codeunit "Create Entry/Exit Paths" = X,
        codeunit "Create Fashion Demo Lot" = X,
        codeunit "Create Fashion Document" = X,
        codeunit "Create Fashion Item" = X,
        codeunit "Create Fashion Location" = X,
        codeunit "Create GTIN" = X,
        codeunit "Create Ingredient GTIN" = X,
        codeunit "Create Inventory No Series" = X,
        codeunit "Create Inventory Posting Setup" = X,
        codeunit "Create Ingredient Variant" = X,
        codeunit "Create Item Category" = X,
        codeunit "Create Item Category Size Run" = X,
        codeunit "Create Item Tracking" = X,
        codeunit "Create Item Variant" = X,
        codeunit "Create Label Type" = X,
        codeunit "Create Lot Assigned" = X,
        codeunit "Create Main Waregroup" = X,
        codeunit "Create Ressources" = X,
        codeunit "Create Season" = X,
        codeunit "Create Season Colour" = X,
        codeunit "Create Size" = X,
        codeunit "Create Size Run" = X,
        codeunit "Create Size Translations" = X,
        codeunit "Create SizeRuns Assigned" = X,
        codeunit "Create Sizes Assigned" = X,
        codeunit "Create Transfer Route" = X,
        codeunit "Create Transport Mthds" = X,
        codeunit "Create Unit of Measure" = X,
        codeunit "Create Unit of Measure Codes" = X,
        codeunit "Ensure Item Journal Batch" = X,
        codeunit "Inventory Colour Labels" = X,
        codeunit "Inventory General Label Mgmt" = X,
        codeunit "Inventory Item Labels" = X,
        codeunit "Inventory Label Size Runs" = X,
        codeunit "Inventory Label Tok" = X,
        codeunit "Inventory No Series Labels" = X,
        codeunit "Inventory Setup Steps" = X,
        codeunit "Inventory Size Labels" = X,
        codeunit "Inventory Variant Code Labels" = X,
        codeunit "Lot Labels" = X,
        tabledata "Availability Entry" = rIMD,
        tabledata "BET FN Accessory" = rIMD,
        tabledata "BET FN Admeasurement Scale" = rIMD,
        tabledata "BET FN Admeasurement Template" = rIMD,
        tabledata "BET FN Attachment Type" = rIMD,
        tabledata "BET FN Brand" = rIMD,
        tabledata "BET FN Cancel Reason" = rIMD,
        tabledata "BET FN Collection Header" = rIMD,
        tabledata "BET FN Colour" = rIMD,
        tabledata "BET FN Colours Assigned" = rIMD,
        tabledata "BET FN Deficiency Header" = rIMD,
        tabledata "BET FN Division" = rIMD,
        tabledata "BET FN Email Document Entry" = rIMD,
        tabledata "BET FN Fashion Doc Src Tabs" = rIMD,
        tabledata "BET FN Fashion Doc Typ Assgd" = rIMD,
        tabledata "BET FN Item Category Size Run" = rIMD,
        tabledata "BET FN Item Request Setup" = rimd,
        tabledata "BET FN Label Type" = rIMD,
        tabledata "BET FN Location Assigned" = rIMD,
        tabledata "BET FN Location Group" = rIMD,
        tabledata "BET FN Main Waregroup" = rIMD,
        tabledata "BET FN Material" = rIMD,
        tabledata "BET FN Package Header" = rIMD,
        tabledata "BET FN Quality Check Header" = rIMD,
        tabledata "BET FN Season" = rIMD,
        tabledata "BET FN Season Colour" = rIMD,
        tabledata "BET FN Type Of Send Document" = rIMD,
        tabledata Bin = rIMD,
        tabledata "Bin Type" = rIMD,
        tabledata "Entry/Exit Point" = rIMD,
        tabledata "Inventory Posting Group" = r,
        tabledata "Inventory Posting Setup" = RI,
        tabledata "Inventory Setup" = RM,
        tabledata Item = rIMD,
        tabledata "Item Category" = rIMD,
        tabledata "Item Journal Batch" = RI,
        tabledata "Item Journal Template" = RI,
        tabledata "Item Tracking Code" = rIMD,
        tabledata "Item Variant" = rIMD,
        tabledata Location = rIMD,
        tabledata "No. Series" = rimd,
        tabledata "Put-away Template Header" = rIMD,
        tabledata "Put-away Template Line" = rIMD,
        tabledata "Resource" = rIMD,
        tabledata "Tariff Number" = rIMD,
        tabledata "Unit of Measure" = rIMD,
        tabledata Zone = rIMD;
}
