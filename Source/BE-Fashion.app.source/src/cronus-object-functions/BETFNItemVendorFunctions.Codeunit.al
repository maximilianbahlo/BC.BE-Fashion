/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232548 "BET FN Item Vendor Functions"
{
    // beterna KWE 09.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetItemVendorToUpperCase(var ItemVendor_PT: Record "Item Vendor")
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB99 Vendor Item No. - OnValidate().
        ItemVendor_PT."Vendor Item No." := UpperCase(ItemVendor_PT."Vendor Item No.");
    end;
}

