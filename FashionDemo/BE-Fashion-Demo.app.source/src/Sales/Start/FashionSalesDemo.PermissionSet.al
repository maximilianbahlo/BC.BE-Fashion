namespace BeTerna.Fashion.Demo.Sales;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.CRM.Team;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;

permissionset 5594401 "Fashion Sales Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Sales Demo';

    Permissions =
                    codeunit "Create Agent" = x,
                    codeunit "Create Commission" = x,
                    codeunit "Create Cust Block Rsn" = x,
                    codeunit "Create Fashion Customer" = x,
                    codeunit "Create Pick Prop Batch Setup" = x,
                    codeunit "Create Pick Prop Sales Orders" = x,
                    codeunit "Create Sales Bonus" = x,
                    codeunit "Create Sales Ord & Ship" = x,
                    codeunit "Create Ship To Adresses" = x,
                    codeunit "Create Purchase Orders" = x,
                    codeunit "Create Whse Receipts" = x,
                    codeunit "Create Container Types" = x,
                    codeunit "BE-Fashion Sales Impl" = x,
                    codeunit "Picking Proposal Labels" = x,
                    codeunit "Sales Labels" = x,
                    codeunit "Sales No. Series Setup" = x,
                    codeunit "Customer Labels" = x,
                    codeunit "Customer Name Labels" = x,
                    codeunit "PurchOrder WhseRcpt Labels" = x,
                    tabledata "BET FN Agent" = ri,
                    tabledata "BET FN Agents Assigned" = ri,
                    tabledata "BET FN Commission" = ri,
                    tabledata "BET FN Container Type" = rimd,
                    tabledata "BET FN Customer Block Reason" = ri,
                    tabledata "BET FN Picking Prpsl Bat Setup" = rimd,
                    tabledata "Customer" = ri,
                    tabledata "BET FN Sales Bonus" = ri,
                    tabledata "Purchase Header" = rimd,
                    tabledata "Purchase Line" = rimd,
                    tabledata "Sales Header" = rimd,
                    tabledata "Sales Line" = rimd,
                    tabledata "Salesperson/Purchaser" = ri,
                    tabledata "Ship-to Address" = rimd,
                    tabledata "Warehouse Receipt Header" = rimd,
                    tabledata "Warehouse Receipt Line" = rimd;
}