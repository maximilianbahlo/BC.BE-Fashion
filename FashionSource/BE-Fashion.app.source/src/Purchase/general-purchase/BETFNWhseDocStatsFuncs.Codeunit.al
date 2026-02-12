/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
codeunit 5138691 "BET FN Whse Doc Stats Funcs"
{
    Access = Public;

    procedure ShowStatistics(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header")
    var
        WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
    begin
        // Übernommen aus PAG7330 "Posted Whse. Receipt" Action5079200()

        WhseDocStatistics_LP.SetIsCalledFromPostedDoc(true);
        WhseDocStatistics_LP.CallCalculateValues(PostedWhseReceiptHeader_PT."No.", Database::"Posted Whse. Receipt Header");
        WhseDocStatistics_LP.RunModal();
    end;
}

