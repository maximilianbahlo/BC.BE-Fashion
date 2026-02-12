namespace BeTerna.Fashion.Inventory;

permissionset 5079362 "MDA-Inv - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Inventory, Edit';
    IncludedPermissionSets = "MDA-Inv - View";
    Permissions =
        tabledata "BET FN Location Attr Category" = Rimd,
        tabledata "BET FN Location Attribute" = Rimd,
        tabledata "BET FN Loc Attr Value" = Rimd,
        tabledata "BET FN Loc Attr Translation" = Rimd,
        tabledata "BET FN Loc Attr Val Trans" = Rimd,
        tabledata "BET FN Loc Attr Value Mapping" = Rimd,
        tabledata "BET FN Location Group" = Rimd,
        tabledata "BET FN Location Assigned" = Rimd,
        tabledata "BET FN Opening Times" = Rimd,
        tabledata "BET FN Sales Zone" = Rimd,
        tabledata "BET FN Sales Area" = Rimd;
}