/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079256 "BET FN Warehouse Picks Ext" extends "Warehouse Picks"
{
    layout
    {
        addafter("No.")
        {
            #region [pmde]
            field("Picking Type"; "Picking Type")
            {
                Editable = false;
            }
            field("Whse. Document Type"; "Whse. Document Type")
            {
            }
            field("Whse. Document No."; "Whse. Document No.")
            {
            }
            field("Picking Carriage No."; "Picking Carriage No.")
            {
                Editable = false;
            }
            field("Shipment Date"; "Shipment Date")
            {
            }
            #endregion [pmde]
        }
    }
}
