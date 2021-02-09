codeunit 5079240 "BET FN Upgrade Mgt"
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        // Brand Pictures
        // Check whether the tag has been used before, and if so, don't run upgrade code
        if not UpgradeTagMgt.HasUpgradeTag(GetMoveBrandPicturesUpgradeTag()) then
            MoveBrandPictures();
    end;

    /// <summary>
    /// Move brand pictures from blob to mediaset. #11158
    /// </summary>
    procedure MoveBrandPictures()
    var
        BETFNBrand: Record "BET FN Brand";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream_L: OutStream;
    begin
        if not BETFNBrand.FindSet() then
            exit;

        BETFNBrand.SetAutoCalcFields(Picture);

        repeat
            if BETFNBrand.Picture.HasValue() then begin
                // Clear(InStream);
                // BETFNBrand.Picture.CreateInStream(InStream);
                // BETFNBrand.Picture2.ImportStream(InStream, '');
                // BETFNBrand.Modify();
                TempBlob.CreateOutStream(OutStream_L);
                BETFNBrand.CalcFields(Picture);
                BETFNBrand.Picture.CreateInStream(InStream);
                CopyStream(OutStream_L, InStream);
                Clear(InStream);
                TempBlob.CreateInStream(InStream);
                BETFNBrand.Picture2.ImportStream(InStream, '');
                BETFNBrand.Modify();
            end;
        until BETFNBrand.Next() = 0;
    end;

    // Register the new upgrade tag for new companies when they are created.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", 'OnGetPerCompanyUpgradeTags', '', false, false)]
    local procedure OnGetPerCompanyTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(GetMoveBrandPicturesUpgradeTag());
    end;

    // Use methods to avoid hard-coding the tags. It is easy to remove afterwards because it's compiler-driven.
    procedure GetMoveBrandPicturesUpgradeTag(): Text
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-1-MoveBrandPictures-20210203');
    end;
}
