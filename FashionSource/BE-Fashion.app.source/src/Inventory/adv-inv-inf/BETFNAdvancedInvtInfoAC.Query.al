/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407632 "BET FN Advanced Invt Info AC"
{
    // SCH AxS 04.11.15 - Source für Quantity_Provided geä.

    Caption = 'Advanced Inv. Information Assembly Consumption';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Due_Date);
    Permissions = tabledata "Assembly Line" = r;

    elements
    {
        dataitem(AssemblyLine; "Assembly Line")
        {
            DataItemTableFilter = "Document Type" = const(Order), Type = const(Item);
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(No_Filter; "No.")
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
            filter(Remaining_Quantity_Filter; "Remaining Quantity (Base)")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(No; "No.")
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
            column(Remaining_Quantity; "Remaining Quantity (Base)")
            {
                Method = Sum;
            }
        }
    }
}

