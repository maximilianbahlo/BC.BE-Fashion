/// <summary>
/// This codeunit upgrades the fashion documents from type "Source Field 1-4" to the new type "Source SystemId".
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079271 "BET FN Fashion Doc Upgrade"
{
    Subtype = Upgrade;

    var
        ReasonLbl: Label 'CompanyName-Reason-20210804', Locked = true;

    // TODO: Check Trigger
    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        // TODO: Check if UpgradeTag necessary
        if UpgradeTag.HasUpgradeTag(ReasonLbl) then
            exit;

        MoveBETFNFashionDocumentData();

        UpgradeTag.SetUpgradeTag(ReasonLbl);
    end;

    /// <summary>
    /// Moves the "SystemId" of the fashion document source table records to the field "Source SystemId".
    /// </summary>
    local procedure MoveBETFNFashionDocumentData()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        AllObj: Record AllObj;
        SourceFields: array[4] of Text;
        SourceTableId: Integer;
        SourceTableExists: Boolean;
        SourceFieldsChanged: Boolean;
        SourceSystemId: Guid;
    begin
        if BETFNFashionDocument.FindSet(true, false) then
            repeat

                // Skip fashion documents with unknown source table
                if SourceTableId <> BETFNFashionDocument."Source Table" then begin
                    SourceTableId := BETFNFashionDocument."Source Table";
                    AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
                    AllObj.SetRange("Object ID", SourceTableId);
                    SourceTableExists := not AllObj.IsEmpty();
                end;

                if SourceTableExists then begin
                    if (SourceFields[1] <> BETFNFashionDocument."Source Field 1") or
                        (SourceFields[2] <> BETFNFashionDocument."Source Field 2") or
                        (SourceFields[3] <> BETFNFashionDocument."Source Field 3") or
                        (SourceFields[4] <> BETFNFashionDocument."Source Field 4") then begin

                        SourceFieldsChanged := true;
                        SourceFields[1] := BETFNFashionDocument."Source Field 1";
                        SourceFields[2] := BETFNFashionDocument."Source Field 2";
                        SourceFields[3] := BETFNFashionDocument."Source Field 3";
                        SourceFields[4] := BETFNFashionDocument."Source Field 4";
                    end;

                    if SourceFieldsChanged then
                        SourceSystemId := GetSourceSystemId(BETFNFashionDocument);

                    BETFNFashionDocument."Source SystemId" := SourceSystemId;
                    BETFNFashionDocument.Modify(false);
                end;
            until BETFNFashionDocument.Next() < 1;
    end;

    /// <summary>
    /// Gets the SystemId of a fashion document source table.
    /// </summary>
    /// <param name="BETFNFashionDocument">The fashion document to get the Source SystemId from.</param>
    /// <returns>The SystemId of the fashion document source table.</returns>
    local procedure GetSourceSystemId(BETFNFashionDocument: Record "BET FN Fashion Document"): Guid
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        KeyRef: KeyRef;
        I: Integer;
    begin
        if BETFNFashionDocument."Source Field 1" <> '' then begin
            RecRef.Open(BETFNFashionDocument."Source Table");

            KeyRef := RecRef.KeyIndex(1);
            for I := 1 to KeyRef.FieldCount() do begin
                FieldRef := KeyRef.FieldIndex(I);

                case I of
                    1:
                        FieldRef.SetRange(BETFNFashionDocument."Source Field 1");
                    2:
                        FieldRef.SetRange(BETFNFashionDocument."Source Field 2");
                    3:
                        FieldRef.SetRange(BETFNFashionDocument."Source Field 3");
                    4:
                        FieldRef.SetRange(BETFNFashionDocument."Source Field 4");
                end;
            end;

            if RecRef.FindFirst() then
                exit(RecRef.Field(RecRef.SystemIdNo()).Value());
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", 'OnGetPerCompanyUpgradeTags', '', false, false)]
    local procedure OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(ReasonLbl);
    end;
}