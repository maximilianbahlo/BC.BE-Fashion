/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079253 "Warehouse Pick FN" extends "Warehouse Pick"
{
    layout
    {
        #region [pmde]
        addafter(General)
        {
            group(BEFashion)
            {
                Caption = 'BE-Fashion';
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
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Picking Carriage No."; "Picking Carriage No.")
                {
                    Editable = false;
                }
            }
        }
        #endregion [pmde]
    }
}
