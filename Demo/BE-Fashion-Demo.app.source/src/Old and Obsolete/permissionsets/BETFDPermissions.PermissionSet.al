#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AL0432
permissionset 5594430 "BET FD Permissions"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    Caption = 'Demo Data Permissions';
    Assignable = true;
    Permissions =
                tabledata "BET FD Demo Data Setup" = RIMD;
}