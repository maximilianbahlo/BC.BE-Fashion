/// <summary>
/// Codeunit contains event subscribers for table 9 "Country/Region".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407634 "T_9_Country/Region_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Country/Region", 'OnAfterValidateEvent', 'ISO Code', false, false)]
    local procedure OnAfterValidate_ISOCode(var Rec: Record "Country/Region"; var xRec: Record "Country/Region"; CurrFieldNo: Integer)
    var
        CountryRegionFunctions_LC: Codeunit "Country/Region Functions";
    begin
        // [cronus-object-functions] Check if iso code is already in use.
        CountryRegionFunctions_LC.ValidateISOCode_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", 'OnAfterValidateEvent', 'Reference Size', false, false)]
    local procedure OnAfterValidate_ReferenceSize(var Rec: Record "Country/Region"; var xRec: Record "Country/Region"; CurrFieldNo: Integer)
    var
        CountryRegionFunctions_LC: Codeunit "Country/Region Functions";
    begin
        // [cronus-object-functions]
        CountryRegionFunctions_LC.ValidateReferenceSize_FN(Rec);
    end;
}

