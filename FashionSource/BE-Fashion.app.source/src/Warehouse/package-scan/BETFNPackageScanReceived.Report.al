report 5079206 "BET FN Package Scan Received"
{
    Caption = 'Package Scan To Claim';
    UsageCategory = None;
    DefaultLayout = Word;
    WordLayout = 'layout/PackageScanReceived.docx';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Package Header Archive" = r;

    dataset
    {
        dataitem(BETFNPackageHeaderArchive; "BET FN Package Header Archive")
        {
            column(No; "No.") { }
            column(StoreAddr1; StoreAddr[1]) { }
            column(StoreAddr2; StoreAddr[2]) { }
            column(StoreAddr3; StoreAddr[3]) { }
            column(StoreAddr4; StoreAddr[4]) { }
            column(StoreAddr5; StoreAddr[5]) { }
            column(StoreAddr6; StoreAddr[6]) { }
            column(StoreAddr7; StoreAddr[7]) { }
            column(StoreAddr8; StoreAddr[8]) { }
            column(PackageNoAsBarcode; PackageNoBase64) { }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
                BETFNFormatAddressFuncs: Codeunit "BET FN Format Address Funcs";
            begin
                BETFNFormatAddressFuncs.PackageArchiveReceivingAddr_FN(StoreAddr, BETFNPackageHeaderArchive);

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(PackageNoBase64);
                    PackageNoBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode39(BETFNPackageHeaderArchive."No."));
                end;
            end;
        }
    }

    var
        PackageNoBase64: Text;
        StoreAddr: array[8] of Text[50];
}
