codeunit 5079307 "BET FN Save Label Impl" implements "BET SAL Save Label"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET SAL Request Log" = r,
        tabledata "BET SAL Shipping Label Setup" = r;

    procedure SaveLabel(var BETSALRequestShippingLabel: Record "BET SAL Request Shipping Label")
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETSALRequestLog: Record "BET SAL Request Log";
        BETSALShippingLabelSetup: Record "BET SAL Shipping Label Setup";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecordRef: RecordRef;
        InStream: InStream;
    begin
        BETSALShippingLabelSetup.Get();
        BETSALRequestLog.Get(BETSALRequestShippingLabel."Request Log Entry No.");   // must exist

        BETSALShippingLabelSetup.Get();

        BETSALRequestLog.TestField("Source Record ID");
        RecordRef := BETSALRequestLog."Source Record ID".GetRecord();
        RecordRef.Find('=');

        if BETSALRequestShippingLabel."Shipping Label".HasValue() then begin
            BETSALRequestShippingLabel.CalcFields("Shipping Label");

            BETSALShippingLabelSetup.TestField("BET FN Label Att. Type Code");
            BETSALRequestShippingLabel."Shipping Label".CreateInStream(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument.Validate("Attachment Type", BETSALShippingLabelSetup."BET FN Label Att. Type Code");   // Fkt. UploadFromStream does a Modify

            BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, BETSALRequestShippingLabel."Tracking ID" + '.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Shipping Label"); // do not save to database
        end;

        if BETSALRequestShippingLabel."Return Shipping Label".HasValue() then begin
            BETSALShippingLabelSetup.TestField("BET FN Ret. L. Att. Type Code");
            BETSALRequestShippingLabel."Return Shipping Label".CreateInStream(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument.Validate("Attachment Type", BETSALShippingLabelSetup."BET FN Ret. L. Att. Type Code");   // Fkt. UploadFromStream does a Modify

            if BETSALRequestShippingLabel."Return Tracking ID" = '' then
                BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, BETSALRequestShippingLabel."Tracking ID" + '_R.' + Format(BETSALRequestShippingLabel."File Extension"))
            else
                BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, BETSALRequestShippingLabel."Return Tracking ID" + '_R.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Return Shipping Label"); // do not save to database
        end;

        if BETSALRequestShippingLabel."Export Document".HasValue() then begin
            BETSALRequestShippingLabel.CalcFields("Export Document");

            BETSALShippingLabelSetup.TestField("BET FN Exp. D. Att. Type Code");
            BETSALRequestShippingLabel."Export Document".CreateInStream(InStream);

            BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
            BETFNFashionDocument.Validate("Attachment Type", BETSALShippingLabelSetup."BET FN Exp. D. Att. Type Code");   // Fkt. UploadFromStream does a Modify

            if BETSALRequestShippingLabel."Tracking ID" <> '' then
                BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, BETSALRequestShippingLabel."Tracking ID" + '_D.' + Format(BETSALRequestShippingLabel."File Extension"))
            else
                BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, BETSALRequestShippingLabel."Return Tracking ID" + '_D.' + Format(BETSALRequestShippingLabel."File Extension"));

            Clear(BETSALRequestShippingLabel."Export Document"); // do not save to database
        end;
    end;
}
