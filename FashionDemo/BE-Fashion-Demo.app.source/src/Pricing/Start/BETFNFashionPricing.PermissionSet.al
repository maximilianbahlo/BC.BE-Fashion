namespace BeTerna.Fashion.Demo.Pricing;

using Microsoft.Sales.Pricing;

permissionset 5594405 "BET FN Fashion Pricing"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Pricing';
    Permissions =
                    codeunit "Create Customer Price Group" = X,
                    codeunit "Create Price Classification" = X,
                    codeunit "Create Rounded Price" = X,
                    codeunit "BE-Fashion Pricing Impl" = X,
                    codeunit "Pricing Labels" = X,
                    codeunit "Create Pricing No Series" = X,
                    codeunit "Update FN Setup 4 Pricing" = X,
                    tabledata "BET FN Price Classification" = rimd,
                    tabledata "BET FN Price Class Rngs" = rimd,
                    tabledata "Customer Price Group" = rimd,
                    tabledata "Customer Discount Group" = rimd,
                    tabledata "BET FN Rounded Prices Header" = RI,
                    tabledata "BET FN Rounded Prices Line" = RI;

}