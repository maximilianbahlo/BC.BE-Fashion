/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5079206 "BET FN Picture Mgt"
{
    trigger OnRun()
    begin
    end;

    procedure GetColourPicture(var RecordRef: RecordRef)
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        TempBlob: Codeunit "Temp Blob";
        FieldRefItemNo: FieldRef;
        FieldRefColourCode: FieldRef;
        FieldRefPicture: FieldRef;
        PictureInStream: InStream;
        PictureOutStream: OutStream;
        Index: Integer;
    begin
        case RecordRef.Number() of
            Database::"BET FN Colour Entry Buffer":  // Colour Entry Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(1);
                    FieldRefColourCode := RecordRef.Field(2);
                    FieldRefPicture := RecordRef.Field(50);

                    if BETFNColoursAssigned.Get(Format(FieldRefItemNo.Value()), Format(FieldRefColourCode.Value())) then
                        FieldRefPicture.Value(BETFNColoursAssigned.Picture)
                    else
                        if BETFNColour.Get(Format(FieldRefColourCode.Value())) then
                            FieldRefPicture.Value(BETFNColour.Picture);
                end;
            Database::"BET FN Matrix Buffer":  // Matrix Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(2);
                    FieldRefColourCode := RecordRef.Field(3);
                    FieldRefPicture := RecordRef.Field(14);

                    if BETFNColoursAssigned.Get(Format(FieldRefItemNo.Value()), Format(FieldRefColourCode.Value())) and (BETFNColoursAssigned."Picture (Media)".Count > 0) then begin
                        TenantMedia.Get(BETFNColoursAssigned.Picture.MediaId);
                        TenantMedia.CalcFields(Content);
                        if TenantMedia.Content.HasValue then begin
                            TenantMedia.Content.CreateInStream(PictureInStream);
                            TempBlob.CreateOutStream(PictureOutStream);
                            CopyStream(PictureOutStream, PictureInStream);
                            TempBlob.ToFieldRef(FieldRefPicture);
                        end;
                    end else
                        if BETFNColour.Get(Format(FieldRefColourCode.Value())) then begin
                            TenantMedia.Get(BETFNColour.Picture.MediaId);
                            TenantMedia.CalcFields(Content);
                            if TenantMedia.Content.HasValue then begin
                                TenantMedia.Content.CreateInStream(PictureInStream);
                                TempBlob.CreateOutStream(PictureOutStream);
                                CopyStream(PictureOutStream, PictureInStream);
                                TempBlob.ToFieldRef(FieldRefPicture);
                            end;
                        end;
                end;
        end;
    end;

    procedure GetWashingLabelPicture(var RecRef_PRR: RecordRef)
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        FieldRefWashingLabelCode: FieldRef;
        FieldRefPicture: FieldRef;
    begin
        case RecRef_PRR.Number() of
            Database::"BET FN Washing Labels Assigned":  // Washing Labels assigned
                begin
                    FieldRefWashingLabelCode := RecRef_PRR.Field(2);
                    FieldRefPicture := RecRef_PRR.Field(10);
                end;
        end;

        if BETFNWashingLabels.Get(Format(FieldRefWashingLabelCode.Value())) then begin
            BETFNWashingLabels.CalcFields(Picture);
            FieldRefPicture.Value(BETFNWashingLabels.Picture);
        end;
    end;
}

