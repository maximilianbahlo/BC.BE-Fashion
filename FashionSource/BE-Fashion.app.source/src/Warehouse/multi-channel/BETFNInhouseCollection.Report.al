/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
report 5079211 "BET FN In-house Collection"
{
    Caption = 'In-house Collection Info';
    UsageCategory = None;
    DefaultLayout = Word;
    WordLayout = 'layout/InHouseCollection.docx';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Posted Whse. Shipment Header" = r;

    dataset
    {
        dataitem(PostedWhseShipmentHeader; "Posted Whse. Shipment Header")
        {
            column(No; "External Document No.") { }
            column(StoreAddr1; StoreAddr[1]) { }
            column(StoreAddr2; StoreAddr[2]) { }
            column(StoreAddr3; StoreAddr[3]) { }
            column(StoreAddr4; StoreAddr[4]) { }
            column(StoreAddr5; StoreAddr[5]) { }
            column(StoreAddr6; StoreAddr[6]) { }
            column(StoreAddr7; StoreAddr[7]) { }
            column(StoreAddr8; StoreAddr[8]) { }
            column(OrderNoAsBarcode; OrderNoBase64) { }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                BETFNFormatAddressFuncs: Codeunit "BET FN Format Address Funcs";
            begin
                BETFNFormatAddressFuncs.PostedWhseShipmentAddr_FN(StoreAddr, PostedWhseShipmentHeader);

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(OrderNoBase64);
                    OrderNoBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode39(PostedWhseShipmentHeader."No."));
                end;
            end;
        }
    }

    var
        OrderNoBase64: Text;
        StoreAddr: array[8] of Text[50];
}