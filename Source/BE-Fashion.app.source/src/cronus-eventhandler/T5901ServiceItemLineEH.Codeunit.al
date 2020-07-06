codeunit 5232608 T_5901_ServiceItemLine_EH
{
    // beterna CLI 16.08.19 Objekt angelegt, Code-Isolierung: FN-Code aus TAB5901 "Service Item Line" in COD5232560 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Service Item Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Service Item Line"; var xRec: Record "Service Item Line"; CurrFieldNo: Integer)
    var
        ServiceItemLineFunctions_LC: Codeunit "Service Item Line Functions";
    begin
        // beterna CLI 16.08.19
        ServiceItemLineFunctions_LC.OnBeforeValidateVendorItemNo_FN(Rec);
    end;
}

