namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo;
using Microsoft.Foundation.NoSeries;

permissionset 5594453 "Demo Tool"
{
    Access = Public;
    Assignable = false;
    Caption = 'Fashion Demo Tool', MaxLength = 30;

    Permissions =
        codeunit "Default Setup Creation" = X,
        codeunit "Demo Tool Event Subscribers" = X,
        codeunit "Demo Tool Helper" = X,
        codeunit "Dev Demo Data Runner" = X,
        codeunit "ISO Code Change" = X,
        codeunit "Library - Utility" = X,
        codeunit "On Install" = X,
        page "Fashion Demo Data Setup" = X,
        table "Fashion Demo Data Setup" = X,
        tabledata "BET FN Fashion Setup" = Ri,
        tabledata "Fashion Demo Data Setup" = RIMD,
        tabledata "No. Series" = RI,
        tabledata "No. Series Line" = RI;


}
