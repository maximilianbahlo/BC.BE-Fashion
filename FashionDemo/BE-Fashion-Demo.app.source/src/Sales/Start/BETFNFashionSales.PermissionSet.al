namespace BeTerna.Fashion.Demo.Sales;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.CRM.Team;

permissionset 5594401 "BET FN Fashion Sales"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Sales';

    Permissions =
                    codeunit "Create Agent" = x,
                    codeunit "Create Commission" = x,
                    codeunit "Create Cust Block Rsn" = x,
                    codeunit "Create Fashion Customer" = x,
                    codeunit "Create Sales Bonus" = x,
                    codeunit "Create Sales Ord & Ship" = x,
                    codeunit "Create Ship To Adresses" = x,
                    codeunit "BE-Fashion Sales Impl" = x,
                    codeunit "Sales Labels" = x,
                    codeunit "Sales No. Series Setup" = x,
                    codeunit "Customer Labels" = x,
                    codeunit "Customer Name Labels" = x,
                    tabledata "BET FN Agent" = ri,
                    tabledata "BET FN Agents Assigned" = ri,
                    tabledata "BET FN Commission" = ri,
                    tabledata "BET FN Customer Block Reason" = ri,
                    tabledata "Customer" = ri,
                    tabledata "BET FN Sales Bonus" = ri,
                    tabledata "Sales Header" = rimd,
                    tabledata "Sales Line" = rimd,
                    tabledata "Salesperson/Purchaser" = ri,
                    tabledata "Ship-to Address" = rimd;
}