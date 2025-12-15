namespace BeTerna.Fashion.Sales;

permissionset 5079441 "MDA-Sales - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = Rimd,
        tabledata "BET FN Customer Block Reason" = Rimd,
        tabledata "BET FN Value Added Serv. Group" = Rimd,
        tabledata "BET FN Value Added Serv.GrLine" = Rimd,
        tabledata "BET FN Value Added Service" = Rimd,
        tabledata "BET FN Customer Group" = Rimd,
        tabledata "BET FN Sales Channel" = Rimd;
}