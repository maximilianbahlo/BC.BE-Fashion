namespace BeTerna.Fashion.Demo.Pricing;

using Microsoft.Sales.Pricing;

permissionset 5594405 "Fashion Pricing Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Pricing Demo', MaxLength = 30;
    Permissions =
        codeunit "BE-Fashion Pricing Impl" = X,
        codeunit "Create Customer Price Group" = X,
        codeunit "Create Price Classification" = X,
        codeunit "Create Pricing No Series" = X,
        codeunit "Create Rounded Price" = X,
        codeunit "Pricing Labels" = X,
        codeunit "Update FN Setup 4 Pricing" = X,
        tabledata "BET FN Price Class Rngs" = rimd,
        tabledata "BET FN Price Classification" = rimd,
        tabledata "BET FN Rounded Prices Header" = RI,
        tabledata "BET FN Rounded Prices Line" = RI,
        tabledata "Customer Discount Group" = rimd,
        tabledata "Customer Price Group" = rimd;

}