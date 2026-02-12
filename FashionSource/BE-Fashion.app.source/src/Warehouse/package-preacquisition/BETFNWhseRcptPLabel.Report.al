report 5581063 "BET FN Whse. Rcpt. P. Label"
{
    Caption = 'Whse. Receipt Package Label';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './layout/BETFNWhseRcptPackageLabel.rdlc';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Whse. Receipt P. Header" = rm,
                      tabledata "BET FN Whse. Receipt P. Line" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = r;

    dataset
    {
        dataitem("BET FN Whse. Receipt P. Header"; "BET FN Whse. Receipt P. Header")
        {
            RequestFilterFields = "No.", "Package Preacquisition No.";

            column(No_; "No.")
            { }

            column(Lenght; Lenght)
            { }

            column(Width; Width)
            { }

            column(Height; Height)
            { }

            column(Gross_Weight; "Gross Weight")
            { }

            column(PackageNoBarcode; PackageNoBarcodeBase64)
            { }

            column(LengthCaption; LengthCaptionLbl)
            { }

            column(WidthCaption; WidthCaptionLbl)
            { }

            column(HeightCaption; HeightCaptionLbl)
            { }

            column(GrossWeightCaption; GrossWeightCaptionLbl)
            { }

            column(Total_Quantity; "Total Quantity")
            { }

            column(ItemNoCaption; ItemNoCaptionLbl)
            { }

            column(ItemDescriptionCaption; ItemDescriptionCaptionLbl)
            { }

            column(UnitOfMeasureCaption; UnitOfMeasureCaptionLbl)
            { }

            dataitem("BET FN Whse. Receipt P. Line"; "BET FN Whse. Receipt P. Line")
            {
                DataItemLink = "Document No." = field("No.");

                column(Line_No_; "Line No.")
                { }

                column(Item_No_; "Item No.")
                { }

                column(Item_No__2; "Item No. 2")
                { }

                column(ItemDescription; ItemDescription)
                { }

                column(Colour; Colour)
                { }

                column(Size_Run; "Size Run")
                { }

                column(Size; Size)
                { }

                column(Quantity; Quantity)
                { }

                column(ShipToName; ShipToName)
                { }

                column(ShipToAdress; ShipToAdress)
                { }

                column(ShipToAdress2; ShipToAdress2)
                { }

                column(ShipToAdress3; ShipToAdress3)
                { }

                trigger OnAfterGetRecord()
                var
                    CompanyInformation: Record "Company Information";
                    Item: Record Item;
                    Location: Record Location;
                    PurchaseHeader: Record "Purchase Header";
                begin
                    if Item.Get("Item No.") then
                        ItemDescription := Item.Description;

                    if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, "Purchase Order No.") then
                        if Location.Get(PurchaseHeader."Location Code") then begin
                            if Location."BET FN Advice Location" then
                                Location.Get(Location."BET FN Advice Def Target Loc");

                            CompanyInformation.Get();
                            ShipToName := CompanyInformation.Name;
                            if Location.Address <> '' then begin
                                ShipToAdress := CopyStr(Location.Code + ' ' + Location.Name, 1, 100);
                                ShipToAdress2 := Location.Address;
                                ShipToAdress3 := Location."Post Code" + ' ' + Location.City;
                            end else begin
                                ShipToAdress := CompanyInformation.Name;
                                ShipToAdress2 := CompanyInformation.Address;
                                ShipToAdress3 := CompanyInformation."Post Code" + ' ' + CompanyInformation.City;
                            end;
                        end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
            begin
                // Barcodes
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(PackageNoBarcodeBase64);
                    PackageNoBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128("BET FN Whse. Receipt P. Header"."No."));
                end;

                if BETFNWhseReceiptPHeader.Get("No.") then begin
                    BETFNWhseReceiptPHeader."Shipping Label printed" := true;
                    BETFNWhseReceiptPHeader.Modify();
                end;
            end;
        }
    }

    var
        GrossWeightCaptionLbl: Label 'Gross Weight:';
        HeightCaptionLbl: Label 'Height:';
        ItemDescriptionCaptionLbl: Label 'Item Description:';
        ItemNoCaptionLbl: Label 'Item No.:';
        LengthCaptionLbl: Label 'Length:';
        UnitOfMeasureCaptionLbl: Label 'Pcs';
        WidthCaptionLbl: Label 'Width:';
        PackageNoBarcodeBase64: Text;
        ItemDescription: Text[100];
        ShipToAdress: Text[100];
        ShipToAdress2: Text[100];
        ShipToAdress3: Text[100];
        ShipToName: Text[100];
}