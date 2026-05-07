namespace BeTerna.Fashion.Warehouse;

permissionset 5079465 "MDA-Whse - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Whse., Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = RIMD;
}