// [FEATURE] [BE-Code]
codeunit 92036 "BET FN BE-Code"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
        LibraryUtility: Codeunit "Library - Utility";
        Assert: Codeunit Assert;
        CheckWebServiceErr: Label 'Could not establish web service connection.';
        SetupInitialized: Boolean;

    // [Test]
    procedure CheckRestWebServiceTest()
    var
        WebServiceConnection: Boolean;
    begin
        // [SCENARIO] The REST web service connection is okay

        // [GIVEN] BE-Code default test setup
        InitializeBECodeSetup(BETFNBECodeSetup);

        // [WHEN] REST web service connection is checked
        WebServiceConnection := BETFNBECodeFunctions.CheckRestWebService();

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
        InitializeBECodeSetup(BETFNBECodeSetup);
        BETFNBECodeSetup.TestField("Enable Item Identifier Subs.", true);

        // [WHEN] Item Identifier is inserted
        ItemIdentifier := InsertItemIdentifier();

        // [THEN] BECodeRegister Content exists
        BETFNBECodeRegister.SetRange(Content, ItemIdentifier);
        BETFNBECodeRegister.SetRange("Request Failed", false);
        Assert.RecordIsNotEmpty(BETFNBECodeRegister);
    end;

    local procedure InitializeBECodeSetup(var BETFNBECodeSetup: Record "BET FN BE-Code Setup"): Text
    begin
        // beterna StK 01.11.2020
        // [FEATURE] [BE-Code]
        // [SCENARIO] Set up BE-Code
        if SetupInitialized then
            exit;

        if not BETFNBECodeSetup.Get() then begin
            BETFNBECodeSetup.Init();
            BETFNBECodeSetup.Code := LibraryUtility.GenerateRandomCode(BETFNBECodeSetup.FIELDNO(Code), DATABASE::"BET FN BE-Code Setup");
            BETFNBECodeSetup.Insert(true);
        end;

        BETFNBECodeSetup."Server-API-URL" := 'http://becode.westeurope.azurecontainer.io:1880/'; // http://192.168.0.193:1880/

        BETFNBECodeSetup."Use BasicAuth" := true;
        BETFNBECodeSetup.Username := 'user';
        BETFNBECodeSetup.Password := CreateGuid();
        BETFNBECodeFunctions.EncryptValue(BETFNBECodeSetup.Password, 'H0JiUVeOefwuoLGtzIYa');
        BETFNBECodeSetup."API Token" := '';
        BETFNBECodeSetup."Enable Requests" := true;
        BETFNBECodeSetup."COMMIT Before Send" := false;
        BETFNBECodeSetup."Pause between requests (ms)" := 10;
        BETFNBECodeSetup."Max No. of request retries" := 5;

        BETFNBECodeSetup."Enable Item Identifier Subs." := true;
        BETFNBECodeSetup."Item Identifier API Path" := 'becode/';
        BETFNBECodeSetup."Item Identifier Parameters" := 'bcid=ean13&content=';
        BETFNBECodeSetup.Modify();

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
        RndInt := Random(ItemVariant.Count);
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

