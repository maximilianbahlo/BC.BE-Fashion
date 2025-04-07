/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232686 "BET FN Unit Of Measure Ext" extends "Unit of Measure"
{
    fields
    {
        #region [edi]
        field(5079440; "BET FN EDI Unit Of Meas Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Unit of Measure Code';
            ToolTip = 'Specifies the EDI Unit of Measure Code.';
            trigger OnValidate()
            var
                UnitOfMeasure_LT: Record "Unit of Measure";
                IsHandled: Boolean;
                IsAlreadyInUseErr: Label '%1 %2 is already in use for %3 %4.', Comment = '%1, %2, %3, %4';
            begin
                IsHandled := false;
#pragma warning disable AL0432
                OnBeforeValidate_EDIUnitOfMeasure_FN(Rec, xRec, CurrFieldNo, IsHandled);
#pragma warning restore AL0432
                BETFNOnBeforeValidate_EDIUnitOfMeasure_FN(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                if "BET FN EDI Unit Of Meas Code" <> '' then begin
                    UnitOfMeasure_LT.Reset();
                    UnitOfMeasure_LT.SetFilter(Code, '<>%1', Code);
                    UnitOfMeasure_LT.SetRange("BET FN EDI Unit Of Meas Code", "BET FN EDI Unit Of Meas Code");
                    if UnitOfMeasure_LT.FindFirst() then
                        Error(IsAlreadyInUseErr, FieldCaption("BET FN EDI Unit Of Meas Code"), "BET FN EDI Unit Of Meas Code", TableCaption(), UnitOfMeasure_LT.Code);
                end;
            end;
        }
        #endregion [edi]
    }
    keys
    {
        key("BET FN Key4"; "BET FN EDI Unit Of Meas Code")
        {
            MaintainSiftIndex = false;
        }
    }
    [Obsolete('#25904 Pending removal - replaced by procedure BETFNOnBeforeValidate_EDIUnitOfMeasure_FN', '22.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidate_EDIUnitOfMeasure_FN(var Rec: Record "Unit of Measure"; var xRec: Record "Unit of Measure"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidate_EDIUnitOfMeasure_FN(var Rec: Record "Unit of Measure"; var xRec: Record "Unit of Measure"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
