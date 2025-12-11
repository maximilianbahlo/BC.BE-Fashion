namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.Foundation.NoSeries;


permissionset 5594453 "BET FN Demo Tool"
{
    Access = Public;
    Assignable = false;
    Caption = 'BET FN Demo Tool';

    Permissions =
        // Tables
        tabledata "Fashion Demo Data Setup" = RIMD,
        table "Fashion Demo Data Setup" = X,
        // Codeunits
        codeunit "Default Setup Creation" = X,
        codeunit "On Install" = X,
        codeunit "Initialize Demo Company" = X,
        codeunit "Demo Tool Helper" = X,
        codeunit "BET FN Lib. Utility" = X,
        tabledata "No. Series" = RI,
        tabledata "No. Series Line" = RI,
        // Pages
        page "Fashion Demo Data Setup" = X;


}
