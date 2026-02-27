query 5079210 "BET FN Clc. OUT INVRPT F. Exp."
{
    Access = Public;
    Caption = 'Calculate OUT INVRPT Full Export';
    Permissions = tabledata "BET FN EDI Partner" = r,
                  tabledata Vendor = r,
                  tabledata Item = r,
                  tabledata "Item Ledger Entry" = r;

    elements
    {
        dataitem(EDI_Partner; "BET FN EDI Partner")
        {
            filter(OUT_INVRPT_Export_Schedule; "OUT INVRPT Export Schedule")
            {
            }
            filter(OUT_INVRPT_Full_Export; "OUT INVRPT Full Export")
            {
            }
            filter(Create_OUT_INVRPT_Inventory; "Create OUT INVRPT Inventory")
            {
            }
            column(EDI_Partner_Code; Code)
            {
            }
            column(OUT_INVRPT_Phy__Inv__Doc_Type; "OUT INVRPT Phy. Inv. Doc Type")
            {
            }

            dataitem(Vendor; Vendor)
            {
                DataItemLink = "BET FN EDI Partner Code" = EDI_Partner.Code;
                SqlJoinType = InnerJoin;

                column(Vendor_No; "No.")
                {
                }

                dataitem(Item; Item)
                {
                    DataItemLink = "Vendor No." = Vendor."No.";
                    SqlJoinType = InnerJoin;

                    dataitem(Item_Ledger_Entry; "Item Ledger Entry")
                    {
                        DataItemLink = "Item No." = Item."No.";
                        SqlJoinType = InnerJoin;

                        filter(Posting_Date_Filter; "Posting Date")
                        {
                        }

                        column(Location_Code; "Location Code")
                        {
                        }

                        column(Sum_Quantity; Quantity)
                        {
                            Method = Sum;
                        }
                    }
                }
            }
        }
    }
}