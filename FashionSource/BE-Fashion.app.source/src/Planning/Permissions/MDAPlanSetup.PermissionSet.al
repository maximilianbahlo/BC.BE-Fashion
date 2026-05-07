namespace BeTerna.Fashion.Planning;

permissionset 5079422 "MDA-Plan - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Planning, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Planning Setup" = RIMD;
}