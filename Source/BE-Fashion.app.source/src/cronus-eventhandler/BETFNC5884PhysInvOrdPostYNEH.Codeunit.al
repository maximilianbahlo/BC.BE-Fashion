codeunit 5079387 "BET FN C5884PhysInvOrdPostYNEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post (Y/N)", 'OnBeforeRunPreview', '', false, false)]
    local procedure OnBeforeRunPreview(RecVar: Variant; var Result: Boolean; var IsHandled: Boolean)
    var
        BETFNPhysInvtOrdPostYNFuncs: Codeunit "BET FN PhysInvtOrdPostYN Funcs";
    begin
        // [cronus-object-functions] Preview posting without commits
        BETFNPhysInvtOrdPostYNFuncs.OnRunPreview(RecVar, Result, IsHandled);
    end;
}