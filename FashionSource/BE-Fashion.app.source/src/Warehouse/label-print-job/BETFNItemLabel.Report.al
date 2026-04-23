/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
report 5079340 "BET FN Item Label"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemLabel.rdlc';
    Caption = 'Item Label';
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Label Print Job Line" = r,
                      tabledata "BET FN Label Print Job Trkg Ln" = r,
                      tabledata "Company" = r,
                      tabledata "Company Information" = r,
                      tabledata "Currency" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r;

    dataset
    {
        dataitem("Label Print Job Line"; "BET FN Label Print Job Line")
        {
            DataItemTableView = sorting("Document No.", "Location Code", "Zone Code", "Bin Code", "Item No.", Colour, "Size Run", "Size Sequence", Size) order(ascending);
            dataitem("Integer"; "Integer")
            {
                column(ItemColour_; ItemColour_G)
                {
                }
                column(ItemDescription_; "Label Print Job Line"."Item Description")
                {
                }
                column(ColourDescription_; "Label Print Job Line"."Colour Description")
                {
                }
                column(PrintSize_; "Label Print Job Line"."Print Size")
                {
                }
                column(EAN_; "Label Print Job Line".GTIN)
                {
                }
                column(EANBarcodePicture_; EANBarcodeBase64)
                {
                }
                column(UnitPrice_; UnitPrice_G)
                {
                }
                column(LabelPriceLCY_; LabelPriceLCY_G)
                {
                }
                column(LotSerialNo_; LotSerialNo_G)
                {
                }
                column(CompanyName_; CompanyName_G)
                {
                }
                column(CompanyPicture_; CompanyInformation_GT.Picture)
                {
                }
                column(BrandPicture_; Brand_GT.Picture2)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Clear(LotSerialNo_G);
                    if TrackingExists_G then begin
                        if LabelPrintJobTrackingLine_GT."Lot No." <> '' then
                            LotSerialNo_G := LabelPrintJobTrackingLine_GT."Lot No.";
                        if LabelPrintJobTrackingLine_GT."Serial No." <> '' then
                            if LotSerialNo_G = '' then
                                LotSerialNo_G := LabelPrintJobTrackingLine_GT."Serial No."
                            else
                                LotSerialNo_G += '   ' + LabelPrintJobTrackingLine_GT."Serial No.";

                        LabelPrintJobTrackingLine_GT.Quantity -= 1;
                        if LabelPrintJobTrackingLine_GT.Quantity = 0 then
                            LabelPrintJobTrackingLine_GT.Next();
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if "Label Print Job Line".Quantity = 0 then
                        CurrReport.Break()
                    else
                        Integer.SetRange(Integer.Number, 1, "Label Print Job Line".Quantity);

                    LabelPrintJobTrackingLine_GT.Reset();
                    LabelPrintJobTrackingLine_GT.SetCurrentKey("Document No.", "Serial No.", "Lot No.");  // Sortierung
                    LabelPrintJobTrackingLine_GT.SetRange("Document No.", "Label Print Job Line"."Document No.");
                    LabelPrintJobTrackingLine_GT.SetRange("Document Line No.", "Label Print Job Line"."Line No.");
                    TrackingExists_G := LabelPrintJobTrackingLine_GT.FindSet(true);
                end;
            }

            trigger OnAfterGetRecord()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                Item_LT: Record Item;
                BETCODFunctions: Codeunit "BET COD Functions";
                BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
            begin
                Item_LT.Get("Label Print Job Line"."Item No.");
                Clear(Brand_GT);

                Clear(UnitPrice_G);
                Clear(LabelPriceLCY_G);
                ItemColour_G := "Label Print Job Line"."Item No." + ' - ' + "Label Print Job Line".Colour;
                UnitPrice_G := FormatPrice("Label Print Job Line"."Unit Price", "Label Print Job Line"."Currency Code");
                if "Label Print Job Line"."Label Price (LCY)" > "Label Print Job Line"."Unit Price" then
                    LabelPriceLCY_G := FormatPrice("Label Print Job Line"."Label Price (LCY)", "Label Print Job Line"."Currency Code");

                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
                    BETCODFunctions.SetHeight(5); //adjust inches if size in rdlc changes
                    BETCODFunctions.SetWidth(22); //adjust inches if size in rdlc changes

                    Clear(EANBarcodeBase64);
                    EANBarcodeBase64 := BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateEAN13("Label Print Job Line".GTIN));
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    var
        Company_LT: Record Company;
    begin
        Company_LT.Get(CompanyName());
        CompanyName_G := Company_LT."Display Name";

        CompanyInformation_GT.Get();
        CompanyInformation_GT.CalcFields(Picture);
    end;

    var
        Brand_GT: Record "BET FN Brand";
        LabelPrintJobTrackingLine_GT: Record "BET FN Label Print Job Trkg Ln";
        CompanyInformation_GT: Record "Company Information";
        TrackingExists_G: Boolean;
        CompanyName_G: Text;
        EANBarcodeBase64: Text;
        ItemColour_G: Text;
        LabelPriceLCY_G: Text;
        LotSerialNo_G: Text;
        UnitPrice_G: Text;

    local procedure FormatPrice(Price_P: Decimal; CurrencyCode_P: Code[10]): Text
    var
        Currency_LT: Record Currency;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        CurrencySymbol_L: Text[10];
    begin
        Clear(CurrencySymbol_L);
        if CurrencyCode_P = '' then begin
            GeneralLedgerSetup_LT.Get();
            CurrencySymbol_L := GeneralLedgerSetup_LT."Local Currency Symbol";
        end else
            if Currency_LT.Get(CurrencyCode_P) then
                CurrencySymbol_L := Currency_LT.Symbol;

        if Price_P <> 0 then
            if CurrencySymbol_L <> '' then
                exit(Format(Price_P, 0, '<precision,2:2><integer><sign><decimals>') + ' ' + CurrencySymbol_L)
            else
                exit(Format(Price_P, 0, '<precision,2:2><integer><sign><decimals>'))
        else
            exit('');
    end;
}

