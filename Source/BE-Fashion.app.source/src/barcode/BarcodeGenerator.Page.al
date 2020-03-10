page 5407858 "Barcode Generator"
{
    // beterna KWE 06.08.18 - angelegt
    // beterna CLI 18.11.18 - Parameter "TRUE" entfernt

    Caption = 'Barcode Generator';

    layout
    {
        area(content)
        {
            field(Barcode; Barcode_G)
            {
                Caption = 'Barcode';
                Editable = false;
            }
            part(AttachmentPreviewPart; "Attachment Preview Part")
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ExportBarcode)
            {
                Caption = 'Export Barcode';
                Image = Export;

                trigger OnAction()
                begin
                    if TempBlob_GTT.Blob.HasValue() then
                        // beterna CLI 18.11.18...
                        // statt: TempBlob_GTT.Blob.EXPORT('*.BMP',TRUE);
                        TempBlob_GTT.Blob.Export('*.BMP');
                    // ...beterna CLI 18.11.18
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin

        // Pharmacode - OK
        // Barcode_G := '121';
        // Barcode_G := '100000';
        // BarcodeManagement_GC.EncodePharmacode(Barcode_G,FALSE,5,TempBlob_GTT);

        // EAN8 - OK
        // Barcode_G := '1234567';
        // Barcode_G := '40170725';
        // BarcodeManagement_GC.EncodeEAN8(Barcode_G,TRUE,1,TempBlob_GTT);

        // EAN13 - OK
        // Barcode_G := '4050182453732';
        // Barcode_G := '5901234123457';
        // BarcodeManagement_GC.EncodeEAN13(Barcode_G,TRUE,5,TempBlob_GTT);

        // EAN-14 - OK
        // Barcode_G := '40700719670720';
        // BarcodeManagement_GC.EncodeEAN14(Barcode_G,FALSE,5,TempBlob_GTT);

        // 2of5 industrial - OK
        // Barcode_G := '967072';
        // BarcodeManagement_GC.Encode2Of5(Barcode_G,FALSE,5,TempBlob_GTT);

        // 2of5 interleaved - OK
        // Barcode_G := '96657072';
        // BarcodeManagement_GC.Encode2Of5Interleaved(Barcode_G,FALSE,5,TempBlob_GTT);

        // Code 39 - OK
        // Barcode_G := 'ABC-1234';
        // BarcodeManagement_GC.EncodeCode39(Barcode_G,FALSE,5,TempBlob_GTT);

        // Code 128 - OK
        // Barcode_G := 'Barcode507072';
        Barcode_G := 'Wikipedia';
        // Barcode_G := 'PJJ123C';
        // Barcode_G := 'HI345678';
        // Barcode_G := 'WIKIPEDIA';
        BarcodeManagement_GC.EncodeCode128(Barcode_G, false, 5, TempBlob_GTT);

        CurrPage.AttachmentPreviewPart.Page.SetPictureFromTempBlob(TempBlob_GTT);
        CurrPage.AttachmentPreviewPart.Page.ShowAttachment(true);
    end;

    var
        TempBlob_GTT: Record TempBlob temporary;
        BarcodeManagement_GC: Codeunit "Barcode Management";
        Barcode_G: Text;
}

