/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5079206 "BET FN Picture Mgt"
{

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetColourPicture(var RecRef_PRR: RecordRef)
    var
        Colour_LT: Record "BET FN Colour";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FieldRefItemNo_LFR: FieldRef;
        FieldRefColourCode_LFR: FieldRef;
        FieldRefPicture_LFR: FieldRef;
    begin
        case RecRef_PRR.Number() of
            5079329:  // Colour Entry Buffer
                begin
                    FieldRefItemNo_LFR := RecRef_PRR.Field(1);
                    FieldRefColourCode_LFR := RecRef_PRR.Field(2);
                    FieldRefPicture_LFR := RecRef_PRR.Field(50);
                end;
            5079202:  // Matrix Buffer
                begin
                    FieldRefItemNo_LFR := RecRef_PRR.Field(2);
                    FieldRefColourCode_LFR := RecRef_PRR.Field(3);
                    FieldRefPicture_LFR := RecRef_PRR.Field(14);
                end;
        end;

        if ColoursAssigned_LT.Get(Format(FieldRefItemNo_LFR.Value()), Format(FieldRefColourCode_LFR.Value())) then begin
            ColoursAssigned_LT.CalcFields(Picture);
            FieldRefPicture_LFR.Value(ColoursAssigned_LT.Picture);
        end else
            if Colour_LT.Get(Format(FieldRefColourCode_LFR.Value())) then begin
                Colour_LT.CalcFields(Picture);
                FieldRefPicture_LFR.Value(Colour_LT.Picture);
            end;
    end;

    [Scope('OnPrem')]
    procedure GetWashingLabelPicture(var RecRef_PRR: RecordRef)
    var
        WashingLabels_LT: Record "BET FN Washing Labels";
        FieldRefWashingLabelCode_LFR: FieldRef;
        FieldRefPicture_LFR: FieldRef;
    begin
        case RecRef_PRR.Number() of
            5138714:  // Washing Labels assigned
                begin
                    FieldRefWashingLabelCode_LFR := RecRef_PRR.Field(2);
                    FieldRefPicture_LFR := RecRef_PRR.Field(10);
                end;
        end;

        if WashingLabels_LT.Get(Format(FieldRefWashingLabelCode_LFR.Value())) then begin
            WashingLabels_LT.CalcFields(Picture);
            FieldRefPicture_LFR.Value(WashingLabels_LT.Picture);
        end;
    end;
}

