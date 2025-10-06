/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407633 "BET FN Advanced Invt Info AO"
{

    Caption = 'Advanced Inv. Information Assembly Output';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Due_Date), ascending(Document_No);
    Permissions = tabledata "Assembly Header" = r;

    elements
    {
        dataitem(AssemblyHeader; "Assembly Header")
        {
            DataItemTableFilter = "Document Type" = const(Order);
            filter(Document_No_Filter; "No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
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
            filter(Due_Date_Filter; "Due Date")
            {
            }
            filter(Quantity_Filter; "Quantity (Base)")
            {
            }
            filter(Remaining_Quantity_Filter; "Remaining Quantity (Base)")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Due_Date; "Due Date")
            {
            }
            column(Document_No; "No.")
            {
            }
            column(Sum_Quantity; "Quantity (Base)")
            {
                Caption = 'Sum Quantity';
                Method = Sum;
            }
            column(Remaining_Quantity; "Remaining Quantity (Base)")
            {
                Method = Sum;
            }
        }
    }
}

