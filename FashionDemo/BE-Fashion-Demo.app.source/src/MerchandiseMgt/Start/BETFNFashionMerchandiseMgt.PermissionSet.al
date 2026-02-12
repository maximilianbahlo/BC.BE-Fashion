namespace BeTerna.Fashion.Demo.MerchandiseMgt;

permissionset 5594404 "BET FN Fashion MerchandiseMgt"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion MerchandiseMgt';

    Permissions =
                    codeunit "Create Shop Clssfctn" = x,
                    codeunit "Merchandise Labels" = x,
                    codeunit "BE-Fashion MerchandiseMgt Impl" = x,
                    codeunit "Item Request Demo" = x,
                    codeunit "Storemanager Demo" = x,
                    codeunit "Create Merchandise No Series" = x,
                    codeunit "Retail Setup" = x,
                    tabledata "BET FN Shop Classification" = rimd;
}