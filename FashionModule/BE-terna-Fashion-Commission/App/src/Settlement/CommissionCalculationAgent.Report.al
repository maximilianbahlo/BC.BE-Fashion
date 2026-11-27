namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5595065 CommissionCalculationAgent
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CommissionCalculationAgent.rdlc';
    WordLayout = 'layout/CommissionCalculationAgentMailBody.docx';
    Caption = 'Commission Calculation Agent';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationHeader = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata CommissionCalculationLine = r;

    dataset
    {
        dataitem("Commission Calculation Header"; CommissionCalculationHeader)
        {
            CalcFields = "Agent Name";
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Agent No.", "Payment Status";
            column(No_CommissionCalculationHeader; "No.")
            {
            }
            column(CreationDate_CommissionCalculationHeader; SystemCreatedAt)
            {
                IncludeCaption = true;
            }
            column(AgentNo_CommissionCalculationHeader; "Agent No.")
            {
                IncludeCaption = true;
            }
            column(PaymentStatus_CommissionCalculationHeader; "Payment Status")
            {
                IncludeCaption = true;
            }
            column(Status_CommissionCalculationHeader; Status)
            {
                IncludeCaption = true;
            }
            column(AgentName_CommissionCalculationHeader; "Agent Name")
            {
                IncludeCaption = true;
            }
            column(CurrencyCodeAgent_CommissionCalculationHeader; CurrencyCodeAgent)
            {
            }
            column(PrintItemInfo; GlobalPrintItemInfo)
            {
            }
            column(PrintDocInfo; GlobalPrintDocInfo)
            {
            }
            dataitem("Commission Calculation Line"; CommissionCalculationLine)
            {
                CalcFields = "Sell-to Customer Name";
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                column(AmountIncludingVATLCY_CommissionCalculationLine; "Amount Including VAT (LCY)")
                {
                    IncludeCaption = true;
                }
                column(Commission_CommissionCalculationLine; CommissionPercent)
                {
                }
                column(CommissionLCY_CommissionCalculationLine; "Commission (LCY)")
                {
                    IncludeCaption = true;
                }
                column(CommissionAgent_CommissionCalculationLine; "Commission (Agent)")
                {
                    IncludeCaption = true;
                }
                column(Description_CommissionCalculationLine; Description)
                {
                    IncludeCaption = true;
                }
                column(SelltoCustomerNo_CommissionCalculationLine; "Sell-to Customer No.")
                {
                }
                column(SourceDocumentType_CommissionCalculationLine; "Source Document Type")
                {
                }
                column(SourceDocumentNo_CommissionCalculationLine; "Source Document No.")
                {
                }
                column(SelltoCustomerName_CommissionCalculationLine; "Sell-to Customer Name")
                {
                }
                column(SourceDocPostingDate_CommissionCalculationLine; Format("Source Doc. Posting Date"))
                {
                }
                column(Quantity_CommissionCalculationLine; Quantity)
                {
                    IncludeCaption = true;
                }
                column(ItemNo_CommissionCalculationLine; "Item No.")
                {
                }
                column(SizeRun_CommissionCalculationLine; "Size Run")
                {
                }
                column(Size_CommissionCalculationLine; Size)
                {
                    IncludeCaption = true;
                }
                column(Colour_CommissionCalculationLine; Colour)
                {
                    IncludeCaption = true;
                }
                column(BaseAmountLCY_CommissionCalculationLine; "Base Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(AgentNo_CommissionCalculationLine; "Agent No.")
                {
                    IncludeCaption = true;
                }
                column(Indentation_CommissionCalculationLine; Indentation)
                {
                }
                column(Description_Item; GlobalItem.Description)
                {
                }
                column(Description_Agent; GlobalAgent.Description)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if not GlobalItem.Get("Item No.") then
                        Clear(GlobalItem);

                    if not GlobalAgent.Get("Agent No.") then
                        Clear(GlobalAgent);

                    CommissionPercent := StrSubstNo('%1 %', Round("Commission Rate", 0.01));
                end;

                trigger OnPreDataItem()
                begin
                    if GlobalPrintDetail then
                        SetRange(Indentation, 1)
                    else
                        SetRange(Indentation, 0);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if "Currency Code (Agent)" = '' then
                    CurrencyCodeAgent := GeneralLedgerSetup."LCY Code"
                else
                    CurrencyCodeAgent := "Currency Code (Agent)";
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintItemInfo; GlobalPrintItemInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Info';
                        ToolTip = 'Specifies if the item information will be printed.';
                    }
                    field(PrintDocInfo; GlobalPrintDocInfo)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Doc. Info';
                        ToolTip = 'Specifies if the document information will be printed.';
                    }
                    field(PrintDetail; GlobalPrintDetail)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Detail';
                        ToolTip = 'Specifies if the details will be printed.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        CommissionCalculationlbl = 'Com. Calc. No.';
        Currencylbl = 'Currency';
        Customerlbl = 'Customer:';
        PostingDatelbl = 'Posting Date';
        Itemlbl = 'Item:';
        Commissionlbl = 'Commission';
        SourceDocNolbl = 'Sourcedoc. No.';
        TotalCommissionlbl = 'Total Commission:';
        DocumentCaptionlbl = 'Commission Calculation Agent';
    }

    trigger OnPreReport()
    begin
        if not GeneralLedgerSetup.Get() then
            exit;
    end;

    var
        GlobalAgent: Record "BET FN Agent";
        GeneralLedgerSetup: Record "General Ledger Setup";
        GlobalItem: Record Item;
        GlobalPrintDetail: Boolean;
        GlobalPrintDocInfo: Boolean;
        GlobalPrintItemInfo: Boolean;
        CurrencyCodeAgent: Code[10];
        CommissionPercent: Text[50];
}

