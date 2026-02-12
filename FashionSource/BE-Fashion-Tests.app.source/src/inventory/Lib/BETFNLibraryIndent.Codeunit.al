namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Tracking;
codeunit 92045 "BET FN Library Indent"
{
    Access = Public;

    /// <summary>
    /// Prepare setup for group and single ident testcases
    /// Create Fashion Demo Data must have been ran 
    /// </summary>
    procedure InitializeForTrackedItem(SerialNo: Boolean; LotNo: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemTrackingCode: Record "Item Tracking Code";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if not (SerialNo or LotNo) then
            exit;
        BETFNFashionSetup.LockTable();
        BETFNFashionSetup.Get();
        if SerialNo then begin
            // create ident card - serial no.
            ItemTrackingCode.Init();
            ItemTrackingCode.Validate(Code, 'E-IDNR');
            ItemTrackingCode.Validate(Description, 'Einzelident');
            ItemTrackingCode.Validate("SN Specific Tracking", true);
            ItemTrackingCode.Insert(true);

            BETFNFashionSetup.Validate("Single Ident Allowed", true);
            BETFNFashionSetup.Validate("Tracking Code Single Ident", ItemTrackingCode.Code);
            BETFNFashionSetup.Validate("Single Ident Nos.", LibraryERM.CreateNoSeriesCode());
        end;
        if LotNo then begin
            // create ident card - lot no.
            Clear(ItemTrackingCode);
            ItemTrackingCode.Init();
            ItemTrackingCode.Validate(Code, 'G-IDNR');
            ItemTrackingCode.Validate(Description, 'Gruppenident');
            ItemTrackingCode.Validate("Lot Specific Tracking", true);
            ItemTrackingCode.Insert(true);

            BETFNFashionSetup.Validate("Tracking Code Group Ident", ItemTrackingCode.Code);
            BETFNFashionSetup.Validate("Group Ident Nos.", LibraryERM.CreateNoSeriesCode());
        end;

        BETFNFashionSetup.Modify();
    end;
}
