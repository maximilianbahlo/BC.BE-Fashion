namespace BeTerna.Fashion.Demo.MerchandiseMgt;

permissionset 5594404 "Fashion MerchandiseMgt Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion MerchandiseMgt Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion MerchandiseMgt Impl" = x,
        codeunit "Create Item Request Setup" = x,
        codeunit "Create Item Requests" = x,
        codeunit "Create Merchandise No Series" = x,
        codeunit "Create Shop Clssfctn" = x,
        codeunit "Create Storemanager Setup" = x,
        codeunit "Merchandise Labels" = x,
        codeunit "Retail Setup" = x,
        tabledata "BET FN Item Request Setup" = rimd,
        tabledata "BET FN Mob Storemanager Setup" = rimd,
        tabledata "BET FN Shop Classification" = rimd;
}