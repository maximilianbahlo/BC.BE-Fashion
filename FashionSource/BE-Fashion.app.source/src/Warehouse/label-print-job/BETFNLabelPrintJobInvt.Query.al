/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
query 5407667 "BET FN Label Print Job Invt"
{
    Caption = 'Label Print Job Inventory';
    Access = Public;
    Permissions = tabledata "Item Ledger Entry" = r,
                      tabledata Location = r;

    elements
    {
        dataitem(Item_Ledger_Entry; "Item Ledger Entry")
        {
            column(Location_Code; "Location Code")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(Size_Run; "BET FN Size Run")
            {
            }
            column(Size; "BET FN Size")
            {
            }
            column(Serial_No; "Serial No.")
            {
            }
            column(Lot_No; "Lot No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Unit_of_Measure_Code; "Unit of Measure Code")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = Item_Ledger_Entry."Location Code";
                DataItemTableFilter = "Bin Mandatory" = const(false);
                SqlJoinType = InnerJoin;
            }
        }
    }
}

