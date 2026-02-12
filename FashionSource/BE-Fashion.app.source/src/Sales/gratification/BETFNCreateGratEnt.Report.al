/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
report 5079246 "BET FN Create Grat Ent"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Gratification Entry';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Gratification Dtl Lns" = ri,
                      tabledata "BET FN Gratification Entry" = r,
                      tabledata "BET FN Gratification Header" = r,
                      tabledata "BET FN Gratification Line" = rid,
                      tabledata "Value Entry" = r,
                      tabledata Contact = r;

    dataset
    {
        dataitem(Contact; Contact)
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            var
                GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
                GratificationEntry_LT: Record "BET FN Gratification Entry";
                GratificationLine_LT: Record "BET FN Gratification Line";
                ValueEntry_LT: Record "Value Entry";
                DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                GratificationMgt_LC: Codeunit "BET FN Gratification Mgt";
                AnalyseValueEntriesLbl: Label 'Analyse Value Entries:';
            begin
                Contact.TestField("No.");

                ValueEntry_LT.Reset();
                ValueEntry_LT.SetRange("BET FN Contact No", Contact."No.");
                ValueEntry_LT.SetRange("Posting Date", GratificationHeader_GT."Starting Date", GratificationHeader_GT."Ending Date");
                ValueEntry_LT.SetFilter("Document Type", '%1|%2|%3', ValueEntry_LT."Document Type"::" ", ValueEntry_LT."Document Type"::"Sales Invoice", ValueEntry_LT."Document Type"::"Sales Credit Memo");
                ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
                ValueEntry_LT.SetRange("Entry Type", ValueEntry_LT."Entry Type"::"Direct Cost");
                ValueEntry_LT.SetRange(Adjustment, false);
                ValueEntry_LT.SetRange("Item Charge No.", '');
                ValueEntry_LT.ReadIsolation := ValueEntry_LT.ReadIsolation::ReadCommitted;

                if ValueEntry_LT.FindSet(false) then begin
                    Clear(DialogMgt_LC);
                    DialogMgt_LC.OpenDialog(ValueEntry_LT.Count(), AnalyseValueEntriesLbl);
                    repeat
                        GratificationEntry_LT.Reset();
                        GratificationEntry_LT.SetCurrentKey("Item Ledger Entry No.");
                        GratificationEntry_LT.SetRange("Item Ledger Entry No.", ValueEntry_LT."Item Ledger Entry No.");
                        if GratificationEntry_LT.IsEmpty() then begin
                            GratificationDetailLines_LT.Reset();
                            GratificationDetailLines_LT.SetCurrentKey(Status, "Item Ledger Entry No.", "Document No.");
                            GratificationDetailLines_LT.SetRange("Item Ledger Entry No.", ValueEntry_LT."Item Ledger Entry No.");
                            GratificationDetailLines_LT.SetFilter("Document No.", '<>%1', GratificationHeader_GT."No.");
                            GratificationDetailLines_LT.SetFilter(Status, '<>%1', GratificationDetailLines_LT.Status::Posted);
                            if GratificationDetailLines_LT.IsEmpty() then
                                CreateGratDetailLine(ValueEntry_LT);
                        end;

                        DialogMgt_LC.UpdateDialog(0);
                    until ValueEntry_LT.Next() = 0;
                    DialogMgt_LC.CloseDialog();
                end;
                DialogMgt_GC.UpdateDialog(0);

                if GratificationLine_LT.Get(GratificationHeader_GT."No.", Contact."No.") then
                    GratificationMgt_LC.CalcGratification(GratificationLine_LT);
            end;

            trigger OnPostDataItem()
            begin
                DialogMgt_GC.CloseDialog();
            end;

            trigger OnPreDataItem()
            var
                CreateDocLinesLbl: Label 'Create Document Lines:';
            begin
                DialogMgt_GC.OpenDialog(Count(), CreateDocLinesLbl);
                TempGratificationLine_GTT.Reset();
                TempGratificationLine_GTT.DeleteAll();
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

    var
        GratificationHeader_GT: Record "BET FN Gratification Header";
        TempGratificationLine_GTT: Record "BET FN Gratification Line" temporary;
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";

    procedure SetGratificationHeader(GratificationHeader_PT: Record "BET FN Gratification Header")
    begin
        GratificationHeader_GT := GratificationHeader_PT;
    end;

    procedure CreateGratDetailLine(ValueEntry_PT: Record "Value Entry")
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
        NextLineNo_L: Integer;
    begin
        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetCurrentKey("Document No.", "Value Entry No.");
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_GT."No.");
        GratificationDetailLines_LT.SetRange("Value Entry No.", ValueEntry_PT."Entry No.");
        if not GratificationDetailLines_LT.IsEmpty() then
            exit;

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", GratificationHeader_GT."No.");
        if GratificationDetailLines_LT.FindLast() then
            NextLineNo_L := GratificationDetailLines_LT."Line No."
        else
            NextLineNo_L := 0;

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.Init();
        GratificationDetailLines_LT."Document No." := GratificationHeader_GT."No.";
        NextLineNo_L += 100;
        GratificationDetailLines_LT."Line No." := NextLineNo_L;

        GratificationDetailLines_LT."Contact No." := Contact."No.";
        GratificationDetailLines_LT."Item Ledger Entry No." := ValueEntry_PT."Item Ledger Entry No.";
        GratificationDetailLines_LT."Sales (LCY)" := -ValueEntry_PT."BET FN Realized Gs Sales Amt";
        GratificationDetailLines_LT."Item Ledger Entry Posting Date" := ValueEntry_PT."Posting Date";
        GratificationDetailLines_LT."Value Entry No." := ValueEntry_PT."Entry No.";
        GratificationDetailLines_LT.Insert();

        CreateGratLine();
    end;

    procedure CreateGratLine()
    var
        GratificationLine_LT: Record "BET FN Gratification Line";
    begin
        if not GratificationLine_LT.Get(GratificationHeader_GT."No.", Contact."No.") then begin
            GratificationLine_LT.Init();
            GratificationLine_LT."Document No." := GratificationHeader_GT."No.";
            GratificationLine_LT."Contact No." := Contact."No.";
            GratificationLine_LT."Creation Date" := WorkDate();
            GratificationLine_LT.Insert();

            if not TempGratificationLine_GTT.Get(GratificationHeader_GT."No.", Contact."No.") then begin
                TempGratificationLine_GTT.Init();
                TempGratificationLine_GTT.TransferFields(GratificationLine_LT);
                TempGratificationLine_GTT.Insert();
            end;
        end;
    end;
}

