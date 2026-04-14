/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079404 "BET FN Global Dimension Funcs"
{
    Access = Public;
    Permissions = tabledata "Location" = rm;

    /// <summary>
    /// UpdateLocationGlobalDimCode_FN.
    /// </summary>
    /// <param name="GlobalDimCodeNo_P">Integer.</param>
    /// <param name="LocationCode_P">Code[20].</param>
    /// <param name="NewDimValue_P">Code[20].</param>
    [Obsolete('#48431. Pending removal - LocationCode_P length is false (29.5)', '27.5')]
    procedure UpdateLocationGlobalDimCode_FN(GlobalDimCodeNo_P: Integer; LocationCode_P: Code[20]; NewDimValue_P: Code[20])
    var
        Location_LT: Record Location;
    begin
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

    procedure UpdateLocationGlobalDimensionCode_FN(GlobalDimCodeNo_P: Integer; LocationCode_P: Code[10]; NewDimValue_P: Code[20])
    var
        Location_LT: Record Location;
    begin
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
        case TableID of
            Database::Location:
                UpdateLocationGlobalDimensionCode_FN(GlobalDimCodeNo, CopyStr(AccNo, 1, 10), NewDimValue);
        end;
    end;
}

