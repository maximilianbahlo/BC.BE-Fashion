/// <summary>
/// Codeunit contains event subscribers for table 8510 "Over-Receipt Code".
/// Modules: [general-whs]
/// </summary>
codeunit 5079454 "BET FN T8510 OverRecCode EH"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Over-Receipt Code", OnBeforeCheckMinMaxValue, '', false, false)]
    local procedure OverReceiptCode_OnBeforeCheckMinMaxValue(var OverReceiptCode: Record "Over-Receipt Code"; var IsHandled: Boolean)
    var
        BETFNOverReceiptMgt: Codeunit "BET FN Over-Receipt Mgt.";
    begin
        if IsHandled then
            exit;

        IsHandled := BETFNOverReceiptMgt.CheckMinMaxValue(OverReceiptCode);
    end;
}