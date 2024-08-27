/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138712 "BET FN Location Functions"
{


    /// <summary>
    /// ValidateShortcutDimCode_FN.
    /// </summary>
    /// <param name="Location_PT">VAR Record Location.</param>
    /// <param name="FieldNumber_P">Integer.</param>
    /// <param name="ShortcutDimCode_P">VAR Code[20].</param>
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

