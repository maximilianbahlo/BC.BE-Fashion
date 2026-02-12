/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
query 5407668 "BET FN Label Prt Job Bin Ctnt"
{
    Caption = 'Label Print Job Bin Content';
    Access = Public;
    Permissions = tabledata "Warehouse Entry" = r,
                      tabledata Location = r;

    elements
    {
        dataitem(Warehouse_Entry; "Warehouse Entry")
        {
            column(Location_Code; "Location Code")
            {
            }
            column(Zone_Code; "Zone Code")
            {
            }
            column(Bin_Code; "Bin Code")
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
                DataItemLink = Code = Warehouse_Entry."Location Code";
                DataItemTableFilter = "Bin Mandatory" = const(true);
            }
        }
    }
}

