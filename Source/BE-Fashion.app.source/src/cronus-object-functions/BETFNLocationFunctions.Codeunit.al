/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138712 "BET FN Location Functions"
{
    // beterna KWE 26.07.2019 - angelegt
    // beterna KWE 16.08.2019 - Fkt. "WebshopCallUpdateLocationFromLocation" aus CODCOD5407827 übernommen
    //                        - Fkt. "OnAfterDelete_FN" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ValidateShortcutDimCode_FN(var Location_PT: Record Location; FieldNumber_P: Integer; var ShortcutDimCode_P: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // BEDAV THK 27.03.14
        DimMgt_LC.ValidateDimValueCode(FieldNumber_P, ShortcutDimCode_P);
        DimMgt_LC.SaveDefaultDim(Database::Location, Location_PT.Code, FieldNumber_P, ShortcutDimCode_P);
        Location_PT.Modify();
    end;
}

