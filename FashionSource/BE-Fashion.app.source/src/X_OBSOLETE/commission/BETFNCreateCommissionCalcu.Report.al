/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5079326 "BET FN Create Commission Calcu"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Commission Calculation';
    ProcessingOnly = true;
    Extensible = true;
#pragma warning disable AL0432
    Permissions = tabledata "BET FN Commission Calcu Hdr" = rm,
        tabledata "BET FN Commission Calcu Ln" = rmi,
        tabledata "BET FN Commission Entry" = rm;

    dataset
    {
        dataitem("Commission Calculation Header"; "BET FN Commission Calcu Hdr")
        {
            DataItemTableView = sorting("No.");
            dataitem("Commission Entry"; "BET FN Commission Entry")
            {
                DataItemTableView = sorting("Agent No.", "Commission captured", "Document No.", "Document Type", "Document Line No.");
                RequestFilterFields = "Posting Date";

                trigger OnAfterGetRecord()
                var
                    CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                    CommissionEntry_LT: Record "BET FN Commission Entry";
#pragma warning restore AL0432
                    CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
                begin

                    if (DocNo_G <> "Document No.") or (DocType_G <> "Document Type") then begin
                        DocNo_G := "Document No.";
                        DocType_G := "Document Type";

                        CommissionEntry_LT.Reset();
                        CommissionEntry_LT.SetCurrentKey("Document Type", "Document No.");
                        CommissionEntry_LT.SetRange("Document Type", DocType_G);
                        CommissionEntry_LT.SetRange("Document No.", DocNo_G);
                        CommissionEntry_LT.SetRange("Agent No.", "Agent No.");
                        CommissionEntry_LT.SetRange("Commission captured", false);
                        CommissionEntry_LT.CalcSums(Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)", "Discount Amount Including VAT", "Disc. Amount Incl. VAT (LCY)");

                        Amt_G := CommissionEntry_LT.Amount;
                        AmtLCY_G := CommissionEntry_LT."Amount (LCY)";
                        AmtinclVAT_G := CommissionEntry_LT."Amount Including VAT";
                        AmtinclVAT_LCY_G := CommissionEntry_LT."Amount Including VAT (LCY)";

                        Clear(SumComLine_GT);
                        SumComLine_GT.Init();
                        SumComLine_GT."Document No." := "Commission Calculation Header"."No.";
                        SumComLine_GT."Line No." := 0;
                        SumComLine_GT.Insert(true);

                        SumComLine_GT."Currency Code (Document)" := "Currency Code (Document)";
                        SumComLine_GT.Amount := Amt_G;
                        SumComLine_GT."Amount (LCY)" := AmtLCY_G;
                        SumComLine_GT."Amount Including VAT" := AmtinclVAT_G;
                        SumComLine_GT."Amount Including VAT (LCY)" := AmtinclVAT_LCY_G;
                        SumComLine_GT."Discount Amount" := CommissionEntry_LT."Discount Amount";
                        SumComLine_GT."Discount Amount (LCY)" := CommissionEntry_LT."Discount Amount (LCY)";
                        SumComLine_GT."Discount Amount incl. VAT" := CommissionEntry_LT."Discount Amount Including VAT";
                        SumComLine_GT."Disc. Amount incl. VAT (LCY)" := CommissionEntry_LT."Disc. Amount Incl. VAT (LCY)";
                        SumComLine_GT."Sell-to Customer No." := "Sell-To Customer No.";
                        SumComLine_GT."Bill-to Customer No." := "Bill-to Customer No.";
                        SumComLine_GT."Source Document Type" := "Document Type";
                        SumComLine_GT."Source Document No." := "Document No.";
                        SumComLine_GT."Currency Factor (Agent)" := CurrencyExchangeRate_LT.ExchangeRate("Posting Date", "Commission Calculation Header"."Currency Code (Agent)");
                        SumComLine_GT."Currency Factor (Document)" := "Currency Factor (Document)";
                        SumComLine_GT."Source Doc. Posting Date" := "Posting Date";
                        SumComLine_GT."Sales Person" := "Sales Person";
                        SumComLine_GT."Order No." := "Source Document No.";
                        SumComLine_GT."Order Date" := "Source Order Date";
                        SumComLine_GT."Shipment Date" := "Shipment Date";
                        SumComLine_GT."Agent No." := CopyStr("Agent No.", 1, MaxStrLen(SumComLine_GT."Agent No."));
                        SumComLine_GT.Indentation := 0;
                        SumComLine_GT.Modify();
                    end;

                    Clear(CommissionLine_LT);
                    CommissionLine_LT."Document No." := "Commission Calculation Header"."No.";
                    CommissionLine_LT."Line No." := 0;
                    CommissionLine_LT.Insert(true);

                    CommissionLine_LT."Currency Code (Document)" := "Currency Code (Document)";
                    CommissionLine_LT.Amount := Amount;
                    CommissionLine_LT."Amount (LCY)" := "Amount (LCY)";
                    CommissionLine_LT."Amount Including VAT" := "Amount Including VAT";
                    CommissionLine_LT."Amount Including VAT (LCY)" := "Amount Including VAT (LCY)";
                    CommissionLine_LT."Discount Amount" := "Discount Amount";
                    CommissionLine_LT."Discount Amount (LCY)" := "Discount Amount (LCY)";
                    CommissionLine_LT."Original Commission %" := "Original Commission %";
                    CommissionLine_LT."Original Commission Code 20" := "Original Commission Code 20";
                    CommissionLine_LT."Sell-to Customer No." := "Sell-To Customer No.";
                    CommissionLine_LT."Bill-to Customer No." := "Bill-to Customer No.";
                    CommissionLine_LT."Source Document Type" := "Document Type";
                    CommissionLine_LT."Source Document No." := "Document No.";
                    CommissionLine_LT."Source Document Line No." := "Document Line No.";
                    CommissionLine_LT."Currency Factor (Agent)" := CurrencyExchangeRate_LT.ExchangeRate("Posting Date", "Commission Calculation Header"."Currency Code (Agent)");
                    CommissionLine_LT."Currency Factor (Document)" := "Currency Factor (Document)";
                    CommissionLine_LT."Source Doc. Posting Date" := "Posting Date";
                    CommissionLine_LT."Sales Person" := "Sales Person";
                    CommissionLine_LT."Order No." := "Source Document No.";
                    CommissionLine_LT."Order Date" := "Source Order Date";
                    CommissionLine_LT."Shipment Date" := "Shipment Date";
                    CommissionLine_LT.Quantity := Quantity;
                    CommissionLine_LT."Item No." := "Item No.";
                    CommissionLine_LT."Variant Code" := "Variant Code";
                    CommissionLine_LT."Size Run" := "Size Run";
                    CommissionLine_LT.Size := Size;
                    CommissionLine_LT.Colour := Colour;
                    CommissionLine_LT."Order Season" := "Order Season";
                    CommissionLine_LT."Agent No." := CopyStr("Agent No.", 1, MaxStrLen(CommissionLine_LT."Agent No."));
                    CommissionLine_LT."Manual Commission" := "Manual Commission";
                    CommissionLine_LT."Commission Code" := "Commission Code";
                    CommissionLine_LT."Discount %" := "Discount %";
                    CommissionLine_LT."Discount Amount incl. VAT" := "Discount Amount Including VAT";
                    CommissionLine_LT."Disc. Amount incl. VAT (LCY)" := "Disc. Amount Incl. VAT (LCY)";
                    CommissionLine_LT."Commission Entry No." := "Entry No.";
                    CommissionLine_LT.Indentation := 1;
                    CommissionLine_LT."Attached to Sum Line No." := SumComLine_GT."Line No.";
                    CommissionLine_LT.Modify();

                    CommissionEntry_LT.Get("Entry No.");
                    CommissionEntry_LT."Commission captured" := true;
                    CommissionEntry_LT."Commission Calculation No." := CommissionLine_LT."Document No.";
                    CommissionEntry_LT."Com. Calculation Line No." := CommissionLine_LT."Line No.";
                    CommissionEntry_LT.Modify();

                    DialogManagement_GC.UpdateDialog(0);
                end;

                trigger OnPostDataItem()
                var
#pragma warning disable AL0432
                    CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                    NoDocumentFoundMsg: Label 'No document for commission calculation for agent "%1" found.', Comment = '%1';
                begin
                    CommissionLine_LT.Reset();
                    CommissionLine_LT.SetRange("Document No.", "Commission Calculation Header"."No.");
                    if not CommissionLine_LT.IsEmpty() then begin

                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.RecalculationCommCalcLines("Commission Calculation Header");
                        CommissionMgt_LC.TestPayments("Commission Calculation Header");
                    end else
                        Message(NoDocumentFoundMsg, "Commission Calculation Header"."Agent No.");

                    if "Commission Calculation Header"."Calculation Period" = '' then begin
                        "Commission Calculation Header"."Calculation Period" := CopyStr("Commission Entry".GetFilter("Posting Date"), 1, MaxStrLen("Commission Calculation Header"."Calculation Period"));
                        "Commission Calculation Header".Modify();
                    end else
                        "Commission Calculation Header".TestField("Calculation Period", "Commission Entry".GetFilter("Posting Date"));

                    DialogManagement_GC.CloseDialog();
                end;

                trigger OnPreDataItem()
                var
                    CommissionCalculationLbl: Label 'Commission calculation';
                begin

                    SetRange("Agent No.", "Commission Calculation Header"."Agent No.");
                    SetRange("Commission captured", false);
                    SetRange("Document Comm. Blocked", false);
                    if "Commission Calculation Header"."Calculation Period" <> '' then
                        SetFilter("Posting Date", "Commission Calculation Header"."Calculation Period");

                    Clear(DialogManagement_GC);
                    DialogManagement_GC.OpenDialog(Count(), CommissionCalculationLbl);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TestField("Agent No.");
                TestField(Status, Status::open);
            end;

            trigger OnPostDataItem()
            var
#pragma warning disable AL0432
                CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
            begin
                if "Only Paid Documents" then begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.DeleteUnpaidCommissionLines("Commission Calculation Header");
                end;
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
#pragma warning disable AL0432
        SumComLine_GT: Record "BET FN Commission Calcu Ln";
#pragma warning restore AL0432
        DialogManagement_GC: Codeunit "BET FN Dialog Mgt";
        DocNo_G: Code[20];
        Amt_G: Decimal;
        AmtinclVAT_G: Decimal;
        AmtinclVAT_LCY_G: Decimal;
        AmtLCY_G: Decimal;
        DocType_G: Option "Sales Invoice","Sales Credit Memo","Purchas Invoice","Purchase Credit Memo";
}

