/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079404 "BET FN Global Dimension Funcs"
{


    /// <summary>
    /// UpdateLocationGlobalDimCode_FN.
    /// </summary>
    /// <param name="GlobalDimCodeNo_P">Integer.</param>
    /// <param name="LocationCode_P">Code[20].</param>
    /// <param name="NewDimValue_P">Code[20].</param>
    procedure UpdateLocationGlobalDimCode_FN(GlobalDimCodeNo_P: Integer; LocationCode_P: Code[20]; NewDimValue_P: Code[20])
    var
        Location_LT: Record Location;
    begin
        // beterna USC 01.02.2018
        // Fashion BEDAV CLI 05.10.15
        if Location_LT.Get(LocationCode_P) then begin
            case GlobalDimCodeNo_P of
                1:
                    Location_LT."BET FN Global Dim 1 Code" := NewDimValue_P;
                2:
                    Location_LT."BET FN Global Dim 2 Code" := NewDimValue_P;
            end;
            Location_LT.Modify();
        end;
    end;

    /// <summary>
    /// CallUpdateLocationGlobalDimCode.
    /// </summary>
    /// <param name="GlobalDimCodeNo">Integer.</param>
    /// <param name="TableID">Integer.</param>
    /// <param name="AccNo">Code[20].</param>
    /// <param name="NewDimValue">Code[20].</param>
    procedure CallUpdateLocationGlobalDimCode(GlobalDimCodeNo: Integer; TableID: Integer; AccNo: Code[20]; NewDimValue: Code[20])
    begin
        // beterna USC 01.02.2018
        case TableID of
            // Fashion BEDAV CLI 05.10.15 ..
            Database::Location:
                UpdateLocationGlobalDimCode_FN(GlobalDimCodeNo, AccNo, NewDimValue);
        // ..Fashion BEDAV CLI 05.10.15
        end;
    end;
}

