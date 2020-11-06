/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138634 "Planning Document Filter Mgmt."
{
    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        IndexFilterArray_G: array[10] of Text;
        DateFilterActivated_G: Boolean;
        DateFilter_G: Text[1024];
        QuickAccess_G: Option " ",Date,Index1,Index2,Index3,Index4,Index5,Index6;

    [Scope('OnPrem')]
    procedure SetFilterValues(IndexFilterArray_P: array[10] of Text; DateFilterActivated_P: Boolean; DateFilter_P: Text[1024]; QuickAccess_P: Option " ",Date,Index1,Index2,Index3,Index4,Index5,Index6)
    var
        i_L: Integer;
    begin
        for i_L := 1 to ArrayLen(IndexFilterArray_P) do
            IndexFilterArray_G[i_L] := IndexFilterArray_P[i_L];

        DateFilterActivated_G := DateFilterActivated_P;
        DateFilter_G := DateFilter_P;
        QuickAccess_G := QuickAccess_P;
    end;

    [Scope('OnPrem')]
    procedure GetFilterValues(var IndexFilterArray_R: array[10] of Text; var DateFilterActivated_R: Boolean; var DateFilter_R: Text[1024]; var QuickAccess_R: Option " ",Date,Index1,Index2,Index3,Index4,Index5,Index6)
    var
        i_L: Integer;
    begin
        for i_L := 1 to ArrayLen(IndexFilterArray_G) do
            IndexFilterArray_R[i_L] := IndexFilterArray_G[i_L];

        DateFilterActivated_R := DateFilterActivated_G;
        DateFilter_R := DateFilter_G;
        QuickAccess_R := QuickAccess_G;
    end;
}

