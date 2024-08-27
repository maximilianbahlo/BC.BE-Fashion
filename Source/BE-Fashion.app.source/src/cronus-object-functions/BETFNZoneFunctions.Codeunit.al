/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232573 "BET FN Zone Functions"
{


    /// <summary>
    /// BinIsMultiPicking_FN.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="Bin_P">Code[20].</param>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure BinIsMultiPicking_FN(LocationCode_P: Code[10]; Bin_P: Code[20]; ShowError_P: Boolean): Boolean
    var
        Bin_LT: Record Bin;
        Zone_LT: Record Zone;
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7300 "Zone" BinIsMultiPicking_FN().

        // Fashion WHS BEDAV FL 14.04.16...
        if not Bin_LT.Get(LocationCode_P, Bin_P) then
            exit(false);

        if not Zone_LT.Get(Bin_LT."Location Code", Bin_LT."Zone Code") then
            exit(false);

        if ShowError_P then
            Zone_LT.TestField("BET FN 2MP Target Zone", true);

        exit(Zone_LT."BET FN 2MP Target Zone");

        // ...Fashion WHS BEDAV FL 14.04.16
    end;
}

