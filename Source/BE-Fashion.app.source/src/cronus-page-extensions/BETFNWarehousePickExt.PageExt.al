/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079253 "BET FN Warehouse Pick Ext" extends "Warehouse Pick"
{
    layout
    {
        #region [pmde]
        addafter(General)
        {
            group(BEFashion)
            {
                Caption = 'BE-Fashion';
                field("Picking Type"; "BET FN Picking Type")
                {
                    Editable = false;
                }
                field("Whse. Document Type"; "BET FN Whse Document Type")
                {
                }
                field("Whse. Document No."; "BET FN Whse Document No")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Picking Carriage No."; "BET FN Picking Carriage No")
                {
                    Editable = false;
                }
            }
        }
        #endregion [pmde]
    }
}
