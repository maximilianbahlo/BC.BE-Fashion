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
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        FieldRefItemNo: FieldRef;
        FieldRefColourCode: FieldRef;
        FieldRefPicture: FieldRef;
    begin
        case RecordRef.Number() of
            5079329:  // Colour Entry Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(1);
                    FieldRefColourCode := RecordRef.Field(2);
                    FieldRefPicture := RecordRef.Field(50);
                end;
            5079202:  // Matrix Buffer
                begin
                    FieldRefItemNo := RecordRef.Field(2);
                    FieldRefColourCode := RecordRef.Field(3);
                    FieldRefPicture := RecordRef.Field(14);
                end;
        end;

        if BETFNColoursAssigned.Get(Format(FieldRefItemNo.Value()), Format(FieldRefColourCode.Value())) then
            FieldRefPicture.Value(BETFNColoursAssigned.Picture)
        else
            if BETFNColour.Get(Format(FieldRefColourCode.Value())) then
                FieldRefPicture.Value(BETFNColour.Picture);
    end;

    procedure GetWashingLabelPicture(var RecRef_PRR: RecordRef)
    var
        BETFNWashingLabels: Record "BET FN Washing Labels";
        FieldRefWashingLabelCode: FieldRef;
        FieldRefPicture: FieldRef;
    begin
        case RecRef_PRR.Number() of
            5138714:  // Washing Labels assigned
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

