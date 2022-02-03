// [FEATURE] [BE-Code]
codeunit 92036 "BET FN BE-Code"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        BETCODSetup: Record "BET COD Setup";
        BETCODFunctions: Codeunit "BET COD Functions";
        LibraryUtility: Codeunit "Library - Utility";
        Assert: Codeunit Assert;
        SetupInitialized: Boolean;
        CheckWebServiceErr: Label 'Could not establish web service connection.';

    // [Test]
    procedure CheckRestWebServiceTest()
    var
        WebServiceConnection: Boolean;
    begin
        // [SCENARIO] The REST web service connection is okay

        // [GIVEN] BE-Code default test setup
        InitializeBECodeSetup(BETCODSetup);

        // [WHEN] REST web service connection is checked
        WebServiceConnection := BETCODFunctions.CheckRestWebService();

        // [THEN] Connection check must be true
        Assert.AreEqual(true, WebServiceConnection, CheckWebServiceErr);
    end;

    // [Test]
    procedure CheckItemIdentifier()
    var
        BETFNBECodeRegister: Record "BET FN BE-Code Register";
        ItemIdentifier: Text;
    begin
        // [SCENARIO] The item identifier are set

        // [GIVEN] BE-Code Default Test Setup
        InitializeBECodeSetup(BETCODSetup);
        BETCODSetup.TestField("Enable Item Identifier Subs.", true);

        // [WHEN] Item Identifier is inserted
        ItemIdentifier := InsertItemIdentifier();

        // [THEN] BECodeRegister Content exists
        BETFNBECodeRegister.SetRange(Content, ItemIdentifier);
        BETFNBECodeRegister.SetRange("Request Failed", false);
        Assert.RecordIsNotEmpty(BETFNBECodeRegister);
    end;

    local procedure InitializeBECodeSetup(var BETCODSetup: Record "BET COD Setup"): Text
    begin
        // beterna StK 01.11.2020
        // [FEATURE] [BE-Code]
        // [SCENARIO] Set up BE-Code
        if SetupInitialized then
            exit;

        if not BETCODSetup.Get() then begin
            BETCODSetup.Init();
            BETCODSetup.Code := LibraryUtility.GenerateRandomCode(BETCODSetup.FieldNo(Code), Database::"BET FN BE-Code Setup");
            BETCODSetup.Insert(true);
        end;

        BETCODSetup."Server-API-URL" := 'http://becode.westeurope.azurecontainer.io:1880/'; // http://192.168.0.193:1880/

        BETCODSetup."Use BasicAuth" := true;
        BETCODSetup.Username := 'user';
        BETCODSetup.Password := CreateGuid();
        BETCODFunctions.EncryptValue(BETCODSetup.Password, 'H0JiUVeOefwuoLGtzIYa');
        BETCODSetup."API Token" := '';
        BETCODSetup."Enable Requests" := true;
        BETCODSetup."COMMIT Before Send" := false;
        BETCODSetup."Pause between requests (ms)" := 10;
        BETCODSetup."Max No. of request retries" := 5;

        BETCODSetup."Enable Item Identifier Subs." := true;
        BETCODSetup."Item Identifier API Path" := 'becode/';
        BETCODSetup."Item Identifier Parameters" := 'bcid=ean13&content=';
        BETCODSetup.Modify();

        SetupInitialized := true;
    end;

    local procedure InsertItemIdentifier(): Text
    var
        ItemVariant: Record "Item Variant";
        ItemIdentifier: Record "Item Identifier";
        RndInt: Integer;
        "Count": Integer;
        FormatStrLbl: Label '%1', Locked = true;
    begin
        if not ItemVariant.FindSet() then
            exit;
        Randomize();
        RndInt := Random(ItemVariant.Count());
        for Count := 1 to RndInt do
            ItemVariant.Next();

        ItemIdentifier.Init();
        ItemIdentifier.Code := PadStr(StrSubstNo(FormatStrLbl, RndInt), 12, '0');
        ItemIdentifier."Item No." := ItemVariant."Item No.";
        ItemIdentifier."Variant Code" := ItemVariant.Code;
        ItemIdentifier.Insert(true);

        exit(ItemIdentifier.Code);
    end;
}