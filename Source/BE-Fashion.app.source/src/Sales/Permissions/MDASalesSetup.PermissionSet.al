namespace BeTerna.Fashion.Sales;

permissionset 5079441 "MDA-Sales - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Sales, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD,
        tabledata "BET FN Customer Block Reason" = RIMD,
        tabledata "BET FN Value Added Serv. Group" = RIMD,
        tabledata "BET FN Value Added Serv.GrLine" = RIMD,
        tabledata "BET FN Value Added Service" = RIMD,
        tabledata "BET FN Customer Group" = RIMD,
        tabledata "BET FN Sales Channel" = RIMD;
}