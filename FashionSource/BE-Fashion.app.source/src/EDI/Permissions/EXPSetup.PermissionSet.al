namespace BeTerna.Fashion.EDI;

permissionset 5079307 "EXP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN EDI Export, Setup', MaxLength = 30;
    IncludedPermissionSets = "Gen-EDI - Setup";
    Permissions =
        tabledata "BET FN Export Schedule" = Rimd;
}