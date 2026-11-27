/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5079327 "BET FN Commission Calcu Agt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = Word;
    RDLCLayout = 'layout/CommissionCalculationAgent.rdlc';
    WordLayout = 'layout/CommissionCalculationAgentMailBody.docx';
    Caption = 'Commission Calculation Agent';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
        tabledata "BET FN Commission Calcu Hdr" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r;

    dataset
    {
        dataitem("Commission Calculation Header"; "BET FN Commission Calcu Hdr")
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
            column(CurrencyCodeAgent_CommissionCalculationHeader; CurrencyCodeAgent_G)
            {
            }
            column(PrintItemInfo; PrintItemInfo_G)
            {
            }
            column(PrintDocInfo; PrintDocInfo_G)
            {
            }
            dataitem("Commission Calculation Line"; "BET FN Commission Calcu Ln")
            {
                CalcFields = "Sell-to Customer Name";
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                column(AmountIncludingVATLCY_CommissionCalculationLine; "Amount Including VAT (LCY)")
                {
                    IncludeCaption = true;
                }
                column(Commission_CommissionCalculationLine; CommissionPercent_G)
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
                column(Description_Item; Item_GT.Description)
                {
                }
                column(Description_Agent; Agent_GT.Description)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if not Item_GT.Get("Item No.") then
                        Clear(Item_GT);

                    if not Agent_GT.Get("Agent No.") then
                        Clear(Agent_GT);

                    CommissionPercent_G := StrSubstNo('%1 %', Round("Commission %", 0.01));
                end;

                trigger OnPreDataItem()
                begin
                    if PrintDetail_G then
                        SetRange(Indentation, 1)
                    else
                        SetRange(Indentation, 0);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if "Currency Code (Agent)" = '' then
                    CurrencyCodeAgent_G := GeneralLedgerSetup_GT."LCY Code"
                else
                    CurrencyCodeAgent_G := "Currency Code (Agent)";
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
                    field(PrintItemInfo; PrintItemInfo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Item Info';
                        ToolTip = 'Specifies if the item information will be printed.';
                    }
                    field(PrintDocInfo; PrintDocInfo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Print Doc. Info';
                        ToolTip = 'Specifies if the document information will be printed.';
                    }
                    field(PrintDetail; PrintDetail_G)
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
        GeneralLedgerSetup_GT.Get();
    end;

    var
        Agent_GT: Record "BET FN Agent";
        GeneralLedgerSetup_GT: Record "General Ledger Setup";
        Item_GT: Record Item;
        PrintDetail_G: Boolean;
        PrintDocInfo_G: Boolean;
        PrintItemInfo_G: Boolean;
        CurrencyCodeAgent_G: Code[10];
        CommissionPercent_G: Text[50];
}

