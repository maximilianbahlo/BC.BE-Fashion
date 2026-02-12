namespace BeTerna.Fashion.EDI;

permissionset 5079307 "EXP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion EDI Export, Setup';
    IncludedPermissionSets = "Gen-EDI - Setup";
    Permissions =
        tabledata "BET FN Export Schedule" = Rimd;
}