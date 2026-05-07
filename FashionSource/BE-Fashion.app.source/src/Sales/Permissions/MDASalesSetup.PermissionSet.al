namespace BeTerna.Fashion.Sales;

permissionset 5079441 "MDA-Sales - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Sales, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd,
        tabledata "BET FN Customer Block Reason" = RIMD,
        tabledata "BET FN Value Added Serv. Group" = RIMD,
        tabledata "BET FN Value Added Serv.GrLine" = RIMD,
        tabledata "BET FN Value Added Service" = RIMD,
        tabledata "BET FN Customer Group" = RIMD,
        tabledata "BET FN Sales Channel" = RIMD;
}