namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Customer;

query 5079222 "Dispo NOS Hist Sales"
{
    Caption = 'Dispo NOS Hist Sales';
    Access = Public;
    Permissions = tabledata "Item Ledger Entry" = r,
                  tabledata Customer = r;

    elements
    {
        dataitem(Item_Ledger_Entry; "Item Ledger Entry")
        {
            filter(Entry_Type_Filter; "Entry Type")
            {
            }
            filter(Source_Type_Filter; "Source Type")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Item_No_Filter; "Item No.")
            {
            }
            filter(Variant_Code_Filter; "Variant Code")
            {
            }
            filter(Colour_Filter; "BET FN Colour")
            {
            }
            filter(Posting_Date_Filter; "Posting Date")
            {
            }
            filter(Order_Type_Filter; "BET FN Order Type Variable")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            dataitem(Customer; Customer)
            {
                DataItemLink = "No." = Item_Ledger_Entry."Source No.";
                filter(Head_Establishment_Filter; "BET FN Head Establishment No")
                {
                }
                filter(Transfer_Customer_Filter; "BET FN Transfer Customer")
                {
                }
                column(Head_Establishment; "BET FN Head Establishment No")
                {
                }
            }
        }
    }
}
