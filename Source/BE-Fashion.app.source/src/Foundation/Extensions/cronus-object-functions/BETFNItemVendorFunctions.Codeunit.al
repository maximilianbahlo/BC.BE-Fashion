/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232548 "BET FN Item Vendor Functions"
{
    Access = Public;

    /// <summary>
    /// SetItemVendorToUpperCase.
    /// </summary>
    /// <param name="ItemVendor_PT">VAR Record "Item Vendor".</param>
    [Obsolete('#30470', '23.4')]
    procedure SetItemVendorToUpperCase(var ItemVendor_PT: Record "Item Vendor")
    begin
        // Übernommen aus TAB99 Vendor Item No. - OnValidate().
        ItemVendor_PT."Vendor Item No." := UpperCase(ItemVendor_PT."Vendor Item No.");
    end;
}