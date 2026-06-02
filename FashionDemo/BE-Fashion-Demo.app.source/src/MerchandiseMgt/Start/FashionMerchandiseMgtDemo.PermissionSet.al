namespace BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;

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
        codeunit "Create Process Chain Hdr" = x,
        codeunit "Create Process Chain Hdr Tp As" = x,
        codeunit "Create Process Chain Ln" = x,
        codeunit "Create Process Chain Setup" = x,
        codeunit "Create Process Chain Task" = x,
        codeunit "Create Process Chain Templ Hdr" = x,
        codeunit "Create Process Chain Templ Ln" = x,
        codeunit "Create Shop Clssfctn" = x,
        codeunit "Create Storemanager Setup" = x,
        codeunit "Merchandise Labels" = x,
        codeunit "Process Chain Labels" = x,
        codeunit "Retail Setup" = x,
        tabledata "BET FN Item Request Setup" = rimd,
        tabledata "BET FN Mob Storemanager Setup" = rimd,
        tabledata "BET FN Shop Classification" = rimd,
        tabledata "Process Chain Hdr" = ri,
        tabledata "Process Chain Hdr Tp As" = ri,
        tabledata "Process Chain Ln" = ri,
        tabledata "Process Chain Setup" = ri,
        tabledata "Process Chain Task" = ri,
        tabledata "Process Chain Templ Hdr" = ri,
        tabledata "Process Chain Templ Ln" = ri;
}