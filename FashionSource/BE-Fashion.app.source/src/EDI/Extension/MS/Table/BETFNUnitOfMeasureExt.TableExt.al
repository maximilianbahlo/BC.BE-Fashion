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
                BETFNUnitOfMeasureFunctions: Codeunit "BET FN Unit Of Measure Funct";
                IsHandled: Boolean;
            begin
                IsHandled := false;
                BETFNOnBeforeValidate_EDIUnitOfMeasure_FN(Rec, xRec, CurrFieldNo, IsHandled);
                if IsHandled then
                    exit;

                BETFNUnitOfMeasureFunctions.ValidateEDIUnitOfMeasureCode(Rec);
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

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeValidate_EDIUnitOfMeasure_FN(var Rec: Record "Unit of Measure"; var xRec: Record "Unit of Measure"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}
