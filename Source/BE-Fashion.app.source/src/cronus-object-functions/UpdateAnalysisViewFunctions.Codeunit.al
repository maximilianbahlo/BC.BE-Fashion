codeunit 5079446 "Update Analysis View Functions"
{
    // beterna CLI 09.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD410 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnBeforeUpdateAll_FN(var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Disable G/L Analysis View" then
            IsHandled_P := true;
    end;
}

