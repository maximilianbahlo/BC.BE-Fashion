namespace BeTerna.Fashion.Inventory;

permissionset 5079358 "MDA-Inv - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Inventory, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Cancel Reason" = R,
        tabledata "BET FN Location Attr Category" = R,
        tabledata "BET FN Location Attribute" = R,
        tabledata "BET FN Loc Attr Value" = R,
        tabledata "BET FN Loc Attr Translation" = R,
        tabledata "BET FN Loc Attr Val Trans" = R,
        tabledata "BET FN Loc Attr Value Mapping" = R,
        tabledata "BET FN Location Group" = R,
        tabledata "BET FN Location Assigned" = R,
        tabledata "BET FN Opening Times" = R,
        tabledata "BET FN Order Type" = R,
        tabledata "BET FN Sales Zone" = R,
        tabledata "BET FN Sales Area" = R;
}