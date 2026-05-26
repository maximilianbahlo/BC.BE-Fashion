namespace BeTerna.Fashion.Demo.MerchandiseMgt;

permissionset 5594404 "Fashion MerchandiseMgt Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion MerchandiseMgt Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion MerchandiseMgt Impl" = x,
        codeunit "Create Merchandise No Series" = x,
        codeunit "Create Shop Clssfctn" = x,
        codeunit "Merchandise Labels" = x,
        codeunit "Retail Setup" = x,
        tabledata "BET FN Shop Classification" = rimd;
}