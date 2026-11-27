namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Finance.Currency;
using Microsoft.Foundation.Navigate;
using Microsoft.Inventory.Ledger;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5595082 CreateCommissionCalculation
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Commission Calculation';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata CommissionCalculationHeader = rm,
        tabledata CommissionCalculationLine = rmi,
        tabledata CommissionEntry = rm;

    dataset
    {
        dataitem("Commission Calculation Header"; CommissionCalculationHeader)
        {
            DataItemTableView = sorting("No.");
            dataitem("Commission Entry"; CommissionEntry)
            {
                DataItemTableView = sorting("Agent No.", "Commission captured", "Document No.", "Document Type", "Document Line No.");
                RequestFilterFields = "Posting Date";

                trigger OnAfterGetRecord()
                var
                    CommissionLine: Record CommissionCalculationLine;
                    CommissionEntry: Record CommissionEntry;
                    CurrencyExchangeRate: Record "Currency Exchange Rate";
                    CommissionErrorHelper: Codeunit CommissionErrorHelper;
                begin
                    if not "Commission Entry".Get("Entry No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound("Commission Entry".TableCaption(), "Entry No.");
                    if "Commission captured" then begin
                        CurrReport.Skip();
                        exit;
                    end;

                    if (DocNo <> "Document No.") or (DocType <> "Document Type") then begin
                        DocNo := "Document No.";
                        DocType := "Document Type";

                        CommissionEntry.Reset();
                        CommissionEntry.SetCurrentKey("Document Type", "Document No.");
                        CommissionEntry.SetRange("Document Type", DocType);
                        CommissionEntry.SetRange("Document No.", DocNo);
                        CommissionEntry.SetRange("Agent No.", "Agent No.");
                        CommissionEntry.SetRange("Commission captured", false);
                        CommissionEntry.CalcSums(Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)", "Discount Amount Including VAT", "Disc. Amount Incl. VAT (LCY)");

                        Amt := CommissionEntry.Amount;
                        AmtLCY := CommissionEntry."Amount (LCY)";
                        AmtinclVAT := CommissionEntry."Amount Including VAT";
                        AmtInclVALCY := CommissionEntry."Amount Including VAT (LCY)";

                        Clear(SumComLine);
                        SumComLine.Init();
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Document No." := "Commission Calculation Header"."No.";
#pragma warning restore PC0037
                        SumComLine.Validate("Line No.", 0);
                        SumComLine.Insert(true);

#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Currency Code (Document)" := "Currency Code (Document)";
#pragma warning restore PC0037
                        SumComLine.Validate(Amount, Amt);
                        SumComLine.Validate("Amount (LCY)", AmtLCY);
                        SumComLine.Validate("Amount Including VAT", AmtinclVAT);
                        SumComLine.Validate("Amount Including VAT (LCY)", AmtInclVALCY);
                        SumComLine.Validate("Discount Amount", CommissionEntry."Discount Amount");
                        SumComLine.Validate("Discount Amount (LCY)", CommissionEntry."Discount Amount (LCY)");
                        SumComLine.Validate("Discount Amount incl. VAT", CommissionEntry."Discount Amount Including VAT");
                        SumComLine.Validate("Disc. Amount incl. VAT (LCY)", CommissionEntry."Disc. Amount Incl. VAT (LCY)");
                        SumComLine.Validate("Sell-to Customer No.", "Sell-To Customer No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Bill-to Customer No." := "Bill-to Customer No.";
#pragma warning restore PC0037
                        SumComLine.Validate("Source Document Type", "Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Source Document No." := "Document No.";
#pragma warning restore PC0037
                        SumComLine.Validate("Currency Factor (Agent)", CurrencyExchangeRate.ExchangeRate("Posting Date", "Commission Calculation Header"."Currency Code (Agent)"));
                        SumComLine.Validate("Currency Factor (Document)", "Currency Factor (Document)");
                        SumComLine.Validate("Source Doc. Posting Date", "Posting Date");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Sales Person" := "Sales Person";
#pragma warning restore PC0037
                        SumComLine.Validate("Order No.", "Source Document No.");
                        SumComLine.Validate("Order Date", "Source Order Date");
                        SumComLine.Validate("Shipment Date", "Shipment Date");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                        SumComLine."Agent No." := CopyStr("Agent No.", 1, MaxStrLen(SumComLine."Agent No."));
#pragma warning restore PC0037
                        SumComLine.Validate(Indentation, 0);
                        SumComLine.Modify(false);
                    end;

                    Clear(CommissionLine);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Document No." := "Commission Calculation Header"."No.";
#pragma warning restore PC0037
                    CommissionLine.Validate("Line No.", 0);
                    CommissionLine.Insert(true);

#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Currency Code (Document)" := "Currency Code (Document)";
#pragma warning restore PC0037
                    CommissionLine.Validate(Amount, Amount);
                    CommissionLine.Validate("Amount (LCY)", "Amount (LCY)");
                    CommissionLine.Validate("Amount Including VAT", "Amount Including VAT");
                    CommissionLine.Validate("Amount Including VAT (LCY)", "Amount Including VAT (LCY)");
                    CommissionLine.Validate("Discount Amount", "Discount Amount");
                    CommissionLine.Validate("Discount Amount (LCY)", "Discount Amount (LCY)");
                    CommissionLine.Validate("Original Commission Rate", "Original Commission Rate");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Original Commission Code 20" := "Original Commission Code 20";
#pragma warning restore PC0037
                    CommissionLine.Validate("Sell-to Customer No.", "Sell-To Customer No.");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Bill-to Customer No." := "Bill-to Customer No.";
#pragma warning restore PC0037
                    CommissionLine.Validate("Source Document Type", "Document Type");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Source Document No." := "Document No.";
#pragma warning restore PC0037
                    CommissionLine.Validate("Source Document Line No.", "Document Line No.");
                    CommissionLine.Validate("Currency Factor (Agent)", CurrencyExchangeRate.ExchangeRate("Posting Date", "Commission Calculation Header"."Currency Code (Agent)"));
                    CommissionLine.Validate("Currency Factor (Document)", "Currency Factor (Document)");
                    CommissionLine.Validate("Source Doc. Posting Date", "Posting Date");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Sales Person" := "Sales Person";
#pragma warning restore PC0037
                    CommissionLine.Validate("Order No.", "Source Document No.");
                    CommissionLine.Validate("Order Date", "Source Order Date");
                    CommissionLine.Validate("Shipment Date", "Shipment Date");
                    CommissionLine.Validate(Quantity, Quantity);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Item No." := "Item No.";
                    CommissionLine."Variant Code" := "Variant Code";
                    CommissionLine."Size Run" := "Size Run";
                    CommissionLine.Size := Size;
                    CommissionLine.Colour := Colour;
                    CommissionLine."Order Season" := "Order Season";
                    CommissionLine."Agent No." := CopyStr("Agent No.", 1, MaxStrLen(CommissionLine."Agent No."));
#pragma warning restore PC0037
                    CommissionLine.Validate("Manual Commission", "Manual Commission");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Commission Code" := "Commission Code";
#pragma warning restore PC0037
                    CommissionLine.Validate("Discount Rate", "Discount Rate");
                    CommissionLine.Validate("Discount Amount incl. VAT", "Discount Amount Including VAT");
                    CommissionLine.Validate("Disc. Amount incl. VAT (LCY)", "Disc. Amount Incl. VAT (LCY)");
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionLine."Commission Entry No." := "Entry No.";
#pragma warning restore PC0037
                    CommissionLine.Validate(Indentation, 1);
                    CommissionLine.Validate("Attached to Sum Line No.", SumComLine."Line No.");
                    CommissionLine.Modify(false);

                    if not CommissionEntry.Get("Entry No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntry.TableCaption(), "Entry No.");
                    CommissionEntry.Validate("Commission captured", true);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
                    CommissionEntry."Commission Calculation No." := CommissionLine."Document No.";
#pragma warning restore PC0037
                    CommissionEntry.Validate("Com. Calculation Line No.", CommissionLine."Line No.");
                    CommissionEntry.Modify(false);

                    DialogManagement.UpdateDialog(0);
                end;

                trigger OnPostDataItem()
                var
                    CommissionLine: Record CommissionCalculationLine;
                    CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                begin
                    CommissionLine.Reset();
                    CommissionLine.SetRange("Document No.", "Commission Calculation Header"."No.");
                    if not CommissionLine.IsEmpty() then begin

                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader("Commission Calculation Header").Recalculate("Commission Calculation Header");
                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader("Commission Calculation Header").TestPayments("Commission Calculation Header");
                    end else
                        Message(NoDocumentFoundMsg, "Commission Calculation Header"."Agent No.");

                    if "Commission Calculation Header"."Calculation Period" = '' then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                        "Commission Calculation Header"."Calculation Period" := CopyStr("Commission Entry".GetFilter("Posting Date"), 1, MaxStrLen("Commission Calculation Header"."Calculation Period"));
#pragma warning restore PC0037
                        "Commission Calculation Header".Modify(false);
                    end else
                        "Commission Calculation Header".TestField("Calculation Period", "Commission Entry".GetFilter("Posting Date"));

                    DialogManagement.CloseDialog();
                end;

                trigger OnPreDataItem()
                begin

                    SetRange("Agent No.", "Commission Calculation Header"."Agent No.");
                    SetRange("Commission captured", false);
                    SetRange("Document Comm. Blocked", false);
                    if "Commission Calculation Header"."Calculation Period" <> '' then
                        SetFilter("Posting Date", "Commission Calculation Header"."Calculation Period");

                    "Commission Entry".ReadIsolation("Commission Entry".ReadIsolation::UpdLock);
                    Clear(DialogManagement);
                    DialogManagement.OpenDialog(Count(), CommissionCalculationLbl);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TestField("Agent No.");
                TestField(Status, Status::open);
            end;

            trigger OnPostDataItem()
            var
                CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
            begin
                if "Only Paid Documents" then
                    CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader("Commission Calculation Header").DeleteUnpaidLines("Commission Calculation Header");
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
        SumComLine: Record CommissionCalculationLine;
        DialogManagement: Codeunit "BET FN Dialog Mgt";
        DocNo: Code[20];
        Amt: Decimal;
        AmtinclVAT: Decimal;
        AmtInclVALCY: Decimal;
        AmtLCY: Decimal;
        DocType: Enum "Item Ledger Document Type";
        CommissionCalculationLbl: Label 'Commission calculation';
        NoDocumentFoundMsg: Label 'No document for commission calculation for agent "%1" found.', Comment = '%1';
}

