namespace Beterna.Fashion.Sales;

permissionset 5079275 "FN Sales - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Sales, View', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-Sales - View",
        "MDA-Sales - View",
        "ACC - View",
        "Bonus - View",
        "CIL - View",
        "Grat - View",
        "PPP - View",
        "SOD - View",
        "SOP - View";
}