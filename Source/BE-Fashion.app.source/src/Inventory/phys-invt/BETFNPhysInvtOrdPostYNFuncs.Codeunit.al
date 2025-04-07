codeunit 5079388 "BET FN PhysInvtOrdPostYN Funcs"
{
    Access = Public;

    [Obsolete('#30574 procedure will be removed in future updates', '23.4.')]
    procedure OnRunPreview(RecVariant: Variant; var Result: Boolean; var IsHandled: Boolean)
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
    begin
        PhysInvtOrderHeader.Copy(RecVariant);
        PhysInvtOrderPost.SetSuppressCommit(true);
        Result := PhysInvtOrderPost.Run(PhysInvtOrderHeader);
        IsHandled := true;
    end;
}