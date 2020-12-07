/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232686 "BET FN Unit Of Measure Ext" extends "Unit of Measure"
{
    // Fashion Key:
    // key(Key3; "EDI Unit of Measure Code")
    // {
    //     MaintainSIFTIndex = false;
    // }

    // Fashion Keys:  EDI Unit of Measure Code

    fields
    {
        field(5079440; "BET FN EDI Unit Of Meas Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Unit of Measure Code';
            Description = 'FN EDI';

            trigger OnValidate()
            var
                UnitOfMeasure_LT: Record "Unit of Measure";
                IsAlreadyInUseErr: Label '%1 %2 is already in use for %3 %4.', Comment = '%1, %2, %3, %4';
            begin
                if "BET FN EDI Unit Of Meas Code" <> '' then begin
                    UnitOfMeasure_LT.Reset();
                    UnitOfMeasure_LT.SetFilter(Code, '<>%1', Code);
                    UnitOfMeasure_LT.SetRange("BET FN EDI Unit Of Meas Code", "BET FN EDI Unit Of Meas Code");
                    if UnitOfMeasure_LT.FindFirst() then
                        Error(IsAlreadyInUseErr, FieldCaption("BET FN EDI Unit Of Meas Code"), "BET FN EDI Unit Of Meas Code", TableCaption(), UnitOfMeasure_LT.Code);
                end;
            end;
        }
    }
}
