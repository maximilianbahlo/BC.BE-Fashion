codeunit 5079239 "BET FN BE-Code Hook"
{
    // Example Implementation of BE-Code


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN BE-Code Register", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertBECodeRegister(var Rec: Record "BET FN BE-Code Register"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Identifier", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertItemIdentifier(var Rec: Record "Item Identifier"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        if Rec.Code <> '' then
            InsertBeCodeRegister(Rec.Code, Database::"Item Identifier");
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN BE-Code Setup", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyBECodeSetup(var Rec: Record "BET FN BE-Code Setup"; var xRec: Record "BET FN BE-Code Setup"; RunTrigger: Boolean)
    var
        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
    begin
        if Rec.IsTemporary() then
            exit;

        if (RunTrigger) and ((Rec.Username <> xRec.Username) or
          (Rec.Password <> xRec.Password) or
          (Rec."Server-API-URL" <> xRec."Server-API-URL")) then begin
            BETFNBECodeFunctions.SetBECodeSetupConnectionChecked(Rec, false);
            Rec.Modify();
        end;
    end;

    local procedure InsertBeCodeRegister(Content: Text; TableNo: Integer)
    var
        BETFNBECodeRegister: Record "BET FN BE-Code Register";
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
    begin
        if (not BETFNBECodeSetup.Get()) then
            exit;

        BETFNBECodeRegister.Init();
        BETFNBECodeRegister."Primary Key" := CreateGuid();
        case TableNo of
            Database::"Item Identifier":
                begin
                    if (not BETFNBECodeSetup."Enable Item Identifier Subs.") then
                        exit;
                    if BETFNBECodeRegister.Path = '' then
                        BETFNBECodeRegister.Path := BETFNBECodeSetup."Item Identifier API Path";
                    if BETFNBECodeRegister.Parameters = '' then
                        BETFNBECodeRegister.Parameters := BETFNBECodeSetup."Item Identifier Parameters";
                end;
        // Extend Tables
        end;
        BETFNBECodeFunctions.InitBECodeRegister(BETFNBECodeRegister);
        BETFNBECodeRegister.Content := Content;
        BETFNBECodeRegister.Insert(true);
    end;
}

