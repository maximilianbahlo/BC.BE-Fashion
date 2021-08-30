/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407634 "BET FN Advanced Invt Info TR"
{

    // SKe 27.08.2021 - FN Ticket 1574 #15300 use DataItemTableFilter = "Derived From Line No." = filter(<> 0).

    Caption = 'Advanced Inv. Information Transfer';
    Description = 'alte Sortierung: Transfer_from_Code=Ascending,Transfer_to_Code=Ascending,Shipment_Date=Ascending,Document_No=Ascending';
    OrderBy = Ascending(Shipment_Date), Ascending(Document_No);

    elements
    {
        dataitem(TransferLine; "Transfer Line")
        {
            DataItemTableFilter = "Derived From Line No." = filter(<> 0);
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(From_Location_Filter; "Transfer-from Code")
            {
            }
            filter(To_Location_Filter; "Transfer-to Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            filter(Colour_Filter; "BET FN Colour")
            {
            }
            filter(Size_Run_Filter; "BET FN Size Run")
            {
            }
            filter(Variant_Code_Filter; "Variant Code")
            {
            }
            filter(Shipment_Date_Filter; "Shipment Date")
            {
            }
            filter(Outstanding_Quantity_Filter; "Outstanding Qty. (Base)")
            {
            }
            filter(Qty_in_Transit_Filter; "Qty. in Transit (Base)")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Transfer_from_Code; "Transfer-from Code")
            {
            }
            column(Transfer_to_Code; "Transfer-to Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Shipment_Date; "Shipment Date")
            {
            }
            column(Outstanding_Quantity; "Outstanding Qty. (Base)")
            {
                Method = Sum;
            }
            column(Qty_in_Transit; "Qty. in Transit (Base)")
            {
                Method = Sum;
            }
        }
    }
}

