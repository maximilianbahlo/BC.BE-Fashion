/// <summary>
/// Codeunit contains event subscribers for table 7354 "Bin".
/// Modules: [general-whs]
/// </summary>
codeunit 5232642 "BET FN T7354BinEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::Bin, OnBeforeValidateEvent, Code, false, false)]
    local procedure OnBeforeValidateCode(var Rec: Record Bin; var xRec: Record Bin; CurrFieldNo: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // [general-whs]
        WHSGoodDataMgt_LC.CreateBinDescription(Rec);
    end;
}

