namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.Foundation.NoSeries;

permissionset 5594453 "Demo Tool"
{
    Access = Public;
    Assignable = false;
    Caption = 'Fashion Demo Tool';

    Permissions =
        // Tables
        tabledata "Fashion Demo Data Setup" = RIMD,
        table "Fashion Demo Data Setup" = X,
        tabledata "No. Series" = RI,
        tabledata "No. Series Line" = RI,
        tabledata "BET FN Fashion Setup" = Ri,
        // Codeunits
        codeunit "Default Setup Creation" = X,
        codeunit "On Install" = X,
        codeunit "Demo Tool Event Subscribers" = X,
        codeunit "Demo Tool Helper" = X,
        codeunit "Dev Demo Data Runner" = X,
        codeunit "Library - Utility" = X,
        // Pages
        page "Fashion Demo Data Setup" = X;


}
