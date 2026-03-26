namespace BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407664 "Process Chain Hdr Card"
{
    ApplicationArea = All;
    Caption = 'Process Chain Card';
    PageType = Card;
    SourceTable = "Process Chain Hdr";
    Extensible = true;
    UsageCategory = None;
    InsertAllowed = false;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;

                }
                field(Description; Rec.Description)
                {
                }
                field("Base Calendar Code"; Rec."Base Calendar Code")
                {
                }
                field("Task Sequence"; Rec."Task Sequence")
                {
                }
                field("Date Calculation DiRection"; Rec."Date Calculation Direction")
                {
                }
                field("Start / End Date Calculation"; Rec."Start/End Date for Calculation")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                    Importance = Additional;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    Visible = false;
                }
            }
            part(Templates; "BET FN Process Chain Temp Ass")
            {
                Caption = 'Templates';
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Line No.");
            }
            part(Lines; "Process Chain Ln Sub")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Sequence");
            }
        }
    }
    actions
    {

        area(Navigation)
        {
            action("Source Document")
            {
                ApplicationArea = All;
                Caption = 'Source Document';
                ToolTip = 'Open Source Document';
                Image = Document;
                trigger OnAction()
                var
                    ProcessChainMgt: Codeunit "Process Chain Hdr Mgt";
                begin
                    ProcessChainMgt.OpenSourceDocumentForProcessChainHdr(Rec);
                end;
            }

        }
        area(Processing)
        {
            action(GetTemplates)
            {
                Caption = 'Get Templates';
                ToolTip = 'Get assigned templates';
                Image = GetSourceDoc;
                trigger OnAction()
                var
                    ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
                begin
                    ProcessChainLnMgt.GetProcessChainTemplateLinesForProcessChain(Rec, true);
                end;
            }
            action(CalculationDatesForLines)
            {
                ApplicationArea = All;
                Caption = 'New Date Calculation';
                ToolTip = 'New Calculation for the Dates for all lines.';
                Image = Document;
                trigger OnAction()
                var
                    ProcessChainDateMgt: Codeunit "Process Chain Date Mgt";
                begin
                    ProcessChainDateMgt.InitialDatesForProcessChain(Rec, true);
                end;
            }
        }
    }
}