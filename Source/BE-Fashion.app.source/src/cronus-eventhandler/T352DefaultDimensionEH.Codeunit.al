codeunit 5407832 T_352_DefaultDimension_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T352


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Default Dimension", 'OnAfterUpdateGlobalDimCode', '', false, false)]
    local procedure OnAfterUpdateGlobalDimCode_FN(GlobalDimCodeNo: Integer; TableID: Integer; AccNo: Code[20]; NewDimValue: Code[20])
    var
        GlobalDimensionFunctions_LC: Codeunit "Global Dimension Functions";
    begin
        // beterna USC 01.02.2018
        case TableID of
            // Fashion BEDAV CLI 05.10.15 ..
            Database::Location:
                GlobalDimensionFunctions_LC.UpdateLocationGlobalDimCode_FN(GlobalDimCodeNo, AccNo, NewDimValue);
        // ..Fashion BEDAV CLI 05.10.15
        end;
    end;
}

