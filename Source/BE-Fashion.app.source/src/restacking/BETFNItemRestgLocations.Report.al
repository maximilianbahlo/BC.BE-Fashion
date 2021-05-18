/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
report 5581071 "BET FN Item Restg Locations"
{
    Caption = 'Item Restacking Get Locations';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Location; Location)
        {
            DataItemTableView = WHERE ("BET FN Shop" = CONST (true), "BET FN Active" = CONST (true), "Use As In-Transit" = CONST (false));
            RequestFilterFields = "Code";
            RequestFilterHeading = 'Location Filter';

            trigger OnAfterGetRecord()
            var
                BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
                BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
            begin
                BETFNDialogMgt_GC.UpdateDialog(50);

                if IsCalculationForFromLocation_G then
                    if not BETFNItemRestgToLoc_LT.Get(BETFNItemRestgHeader_GT."No.", Code) then begin
                        BETFNItemRestgFromLoc_LT.Init();
                        BETFNItemRestgFromLoc_LT."Document No." := BETFNItemRestgHeader_GT."No.";
                        BETFNItemRestgFromLoc_LT.Validate("Location Code", Code);
                        BETFNItemRestgFromLoc_LT.Insert(true);
                    end;

                if IsCalculationForToLocation_G then
                    if not BETFNItemRestgFromLoc_LT.Get(BETFNItemRestgHeader_GT."No.", Code) then begin
                        BETFNItemRestgToLoc_LT.Init();
                        BETFNItemRestgToLoc_LT."Document No." := BETFNItemRestgHeader_GT."No.";
                        BETFNItemRestgToLoc_LT.Validate("Location Code", Code);
                        BETFNItemRestgToLoc_LT.Insert(true);
                    end;
            end;

            trigger OnPostDataItem()
            begin
                BETFNDialogMgt_GC.CloseDialog();
            end;

            trigger OnPreDataItem()
            begin
                if IsCalculationForFromLocation_G then
                    BETFNDialogMgt_GC.OpenDialog(Count, GetGiveAwayLocs_Lbl);

                if IsCalculationForToLocation_G then
                    BETFNDialogMgt_GC.OpenDialog(Count, GetReceivingLocs_Lbl);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    var
        BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
        BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
    begin
        if IsCalculationForFromLocation_G then begin
            BETFNItemRestgFromLoc_LT.Reset();
            BETFNItemRestgFromLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_GT."No.");
            if not BETFNItemRestgFromLoc_LT.IsEmpty then begin
                if not Confirm(GiveAwayLocsDefined_Qst, true) then
                    CurrReport.Quit();

                BETFNItemRestgFromLoc_LT.DeleteAll(true);
            end;
        end;

        if IsCalculationForToLocation_G then begin
            BETFNItemRestgToLoc_LT.Reset();
            BETFNItemRestgToLoc_LT.SetRange("Document No.", BETFNItemRestgHeader_GT."No.");
            if not BETFNItemRestgToLoc_LT.IsEmpty then begin
                if not Confirm(ReceivingLocsDefined_Qst, true) then
                    CurrReport.Quit();

                BETFNItemRestgToLoc_LT.DeleteAll(true);
            end;
        end;
    end;

    var
        BETFNItemRestgHeader_GT: Record "BET FN Item Restg Header";
        BETFNDialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        IsCalculationForFromLocation_G: Boolean;
        IsCalculationForToLocation_G: Boolean;
        GiveAwayLocsDefined_Qst: Label 'Give away locations are still defined. The existing values will be deleted.\\Already calculated outbound quantities will also be deleted.';
        ReceivingLocsDefined_Qst: Label 'Receiving locations are still defined. The existing values will be deleted.\\Already calculated inbound quantities will also be deleted.';
        GetGiveAwayLocs_Lbl: Label 'Get Give Away Locations for Restacking:';
        GetReceivingLocs_Lbl: Label 'Get Receiving Locations for Restacking:';

    [Scope('OnPrem')]
    procedure SetParameters(BETFNItemRestgHeader_PT: Record "BET FN Item Restg Header"; IsCalculationForFromLocation_P: Boolean; IsCalculationForToLocation_P: Boolean)
    begin
        BETFNItemRestgHeader_GT.Get(BETFNItemRestgHeader_PT."No.");
        IsCalculationForFromLocation_G := IsCalculationForFromLocation_P;
        IsCalculationForToLocation_G := IsCalculationForToLocation_P;
    end;
}

