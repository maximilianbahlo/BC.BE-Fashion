codeunit 5079307 "BET FN Save Label Impl." implements "BET SAL Save Label"
{
    procedure SaveLabel(var BETSALRequestShippingLabel: Record "BET SAL Request Shipping Label")
    var
        BETSALRequestLog: Record "BET SAL Request Log";
        BETSALShippingLabelSetup: Record "BET SAL Shipping Label Setup";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        RecordRef: RecordRef;
        BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
        Base64Txt: Text;
        Base64Convert: Codeunit "Base64 Convert";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        InStream: InStream;
    begin
        BETSALShippingLabelSetup.Get();
        BETSALRequestLog.Get(BETSALRequestShippingLabel."Request Log Entry No.");   // must exist

        BETSALShippingLabelSetup.Get();

        BETSALRequestLog.TestField("Source Record ID");
        RecordRef := BETSALRequestLog."Source Record ID".GetRecord();

        if BETSALRequestShippingLabel."Shipping Label".HasValue() then begin
            BETSALRequestShippingLabel.CalcFields("Shipping Label");

            BETSALShippingLabelSetup.TestField("BET FN Label Att. Type Code");
            BETFNFashionDocTypAssgd.Get(RecordRef.Number, BETSALShippingLabelSetup."BET FN Label Att. Type Code");   // must exist
            BETFNFashionDocStorage := BETFNFashionDocTypAssgd."Storage Type";

            BETSALRequestShippingLabel."Shipping Label".CreateInStream(InStream);
            Base64Txt := Base64Convert.ToBase64(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument."Attachment Type" := BETSALShippingLabelSetup."BET FN Label Att. Type Code";   // Fkt. UploadBase64 does a Modify

            BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Base64Txt, BETSALRequestShippingLabel."Tracking ID" + '.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Shipping Label"); // do not save to database
        end;

        if BETSALRequestShippingLabel."Return Shipping Label".HasValue() then begin
            BETSALShippingLabelSetup.TestField("BET FN Ret. L. Att. Type Code");
            BETFNFashionDocTypAssgd.Get(RecordRef.Number, BETSALShippingLabelSetup."BET FN Ret. L. Att. Type Code");   // must exist
            BETFNFashionDocStorage := BETFNFashionDocTypAssgd."Storage Type";

            BETSALRequestShippingLabel."Return Shipping Label".CreateInStream(InStream);
            Base64Txt := Base64Convert.ToBase64(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument."Attachment Type" := BETSALShippingLabelSetup."BET FN Ret. L. Att. Type Code";   // Fkt. UploadBase64 does a Modify

            BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Base64Txt, BETSALRequestShippingLabel."Return Tracking ID" + '.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Return Shipping Label"); // do not save to database
        end;

        if BETSALRequestShippingLabel."Export Document".HasValue() then begin
            BETSALRequestShippingLabel.CalcFields("Export Document");

            BETSALShippingLabelSetup.TestField("BET FN Exp. D. Att. Type Code");
            BETFNFashionDocTypAssgd.Get(RecordRef.Number, BETSALShippingLabelSetup."BET FN Exp. D. Att. Type Code");   // must exist
            BETFNFashionDocStorage := BETFNFashionDocTypAssgd."Storage Type";

            BETSALRequestShippingLabel."Export Document".CreateInStream(InStream);
            Base64Txt := Base64Convert.ToBase64(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument."Attachment Type" := BETSALShippingLabelSetup."BET FN Exp. D. Att. Type Code";   // Fkt. UploadBase64 does a Modify

            if BETSALRequestShippingLabel."Tracking ID" <> '' then
                BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Base64Txt, BETSALRequestShippingLabel."Tracking ID" + '.' + Format(BETSALRequestShippingLabel."File Extension"))
            else
                BETFNFashionDocStorage.UploadBase64(BETFNFashionDocument, Base64Txt, BETSALRequestShippingLabel."Return Tracking ID" + '.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Export Document"); // do not save to database
        end;
    end;
}