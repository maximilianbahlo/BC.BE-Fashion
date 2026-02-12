/// <summary>
/// [transfer-order-statistic]
/// Modules: 
/// </summary>
query 5407540 "BET FN Transfer Order Stats"
{
    Caption = 'Transfer Order Statistic';
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#36361 Pending - Module not used/ not working properly (Will be removed-On-Version 29)';
    ObsoleteTag = '26.0';

    elements
    {
        dataitem(Transfer_Header; "Transfer Header")
        {
            SqlJoinType = LeftOuterJoin;
            filter(No_Filter; "No.")
            {
            }
            filter(Transfer_from_Code_Filter; "Transfer-from Code")
            {
            }
            filter(Transfer_to_Code_Filter; "Transfer-to Code")
            {
            }
            filter(Status_Filter; Status)
            {
            }
            column(No; "No.")
            {
            }
            column(Transfer_from_Code; "Transfer-from Code")
            {
            }
            column(Transfer_from_Name; "Transfer-from Name")
            {
            }
            column(Transfer_from_Name_2; "Transfer-from Name 2")
            {
            }
            column(Transfer_from_Address; "Transfer-from Address")
            {
            }
            column(Transfer_from_Address_2; "Transfer-from Address 2")
            {
            }
            column(Transfer_from_Post_Code; "Transfer-from Post Code")
            {
            }
            column(Transfer_from_City; "Transfer-from City")
            {
            }
            column(Trsf_from_Country_Region_Code; "Trsf.-from Country/Region Code")
            {
            }
            column(Transfer_to_Code; "Transfer-to Code")
            {
            }
            column(Transfer_to_Name; "Transfer-to Name")
            {
            }
            column(Transfer_to_Name_2; "Transfer-to Name 2")
            {
            }
            column(Transfer_to_Address; "Transfer-to Address")
            {
            }
            column(Transfer_to_Address_2; "Transfer-to Address 2")
            {
            }
            column(Transfer_to_Post_Code; "Transfer-to Post Code")
            {
            }
            column(Transfer_to_City; "Transfer-to City")
            {
            }
            column(Trsf_to_Country_Region_Code; "Trsf.-to Country/Region Code")
            {
            }
            column(Status; Status)
            {
            }
            dataitem(Transfer_Line; "Transfer Line")
            {
                DataItemLink = "Document No." = Transfer_Header."No.";
                DataItemTableFilter = "Derived From Line No." = const(0);
                filter(ItemNo_Filter; "Item No.")
                {
                }
                filter(ItemNo_2_Filter; "BET FN Item No 2")
                {
                }
                filter(Colour_Filter; "BET FN Colour")
                {
                }
                filter(Size_Run_Filter; "BET FN Size Run")
                {
                }
                filter(Shipment_Date_Filter; "Shipment Date")
                {
                }
                filter(Receipt_Date_Filter; "Receipt Date")
                {
                }
                column(ItemNo; "Item No.")
                {
                    Caption = 'Item No.';
                }
                column(ItemNo_2; "BET FN Item No 2")
                {
                    Caption = 'Item No. 2';
                }
                column(Description; Description)
                {
                }
                column(Description_2; "Description 2")
                {
                }
                column(Colour; "BET FN Colour")
                {
                }
                column(Colour_Description; "BET FN Colour Description")
                {
                }
                column(Size_Run; "BET FN Size Run")
                {
                }
                column(Shipment_Date; "Shipment Date")
                {
                }
                column(Receipt_Date; "Receipt Date")
                {
                }
                column(Sum_Quantity; Quantity)
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Quantity; "Outstanding Quantity")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Shipped; "Quantity Shipped")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Received; "Quantity Received")
                {
                    Method = Sum;
                }
            }
        }
    }
}

