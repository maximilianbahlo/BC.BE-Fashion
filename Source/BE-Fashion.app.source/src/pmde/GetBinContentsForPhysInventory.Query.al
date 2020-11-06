/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
query 5407669 GetBinContentsForPhysInventory
{
    Caption = 'Bin Contents for MDE-Phys. Invt.';

    elements
    {
        dataitem(Warehouse_Entry; "Warehouse Entry")
        {
            filter(Open_Filter; Open)
            {
            }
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
            column(Colour; Colour)
            {
            }
            column(Size_Run; "Size Run")
            {
            }
            column(Size; Size)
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
                DataItemTableFilter = "Bin Mandatory" = CONST(true);
            }
        }
    }
}

