namespace BeTerna.Fashion.Commission.Ledger;

using System.Utilities;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Settlement;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595067 CommissionCalculation
{

    Caption = 'Commission Calculation';
    PageType = Document;
    SourceTable = CommissionCalculationHeader;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationHeader = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    var
                        CommissionHelper: Codeunit CommissionHelper;
                    begin
                        CommissionHelper.AssistEdit(Rec);
                    end;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    Editable = EditableState;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Personal Accounting"; Rec."Personal Accounting")
                {
                    Editable = false;
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    Editable = EditableState;
                }
                field(Control5079206; Rec.Status)
                {
                    Editable = false;
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                }
                field("Payment Status"; Rec."Payment Status")
                {
                    Editable = false;
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    Editable = false;
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                    Editable = false;
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    Editable = false;
                }
            }
            part(Control5079211; CommissionCalculationSubpage)
            {
                ShowFilter = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Source Document Type", "Source Document No.", "Source Document Line No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079222; Links)
            {
                Visible = false;
            }
            systempart(Control5079221; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';
                    ToolTip = 'Release the document to the next stage of processing. You must reopen the document before you can make changes to it.';

                    trigger OnAction()
                    begin
                        Rec.Validate(Status, Rec.Status::closed);
                    end;
                }
                action("Re&open")
                {
                    Caption = 'Reopen';
                    Image = ReOpen;
                    ToolTip = 'Reopen the document to change it.';

                    trigger OnAction()
                    begin
                        Rec.Validate(Status, Rec.Status::open);
                    end;
                }
            }
            group("P&rint")
            {
                Caption = 'Print';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref(Release_Promoted; Release)
                {
                }
                actionref("Re&open_Promoted"; "Re&open")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Status', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        EditableState := Rec.Status <> Rec.Status::closed;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        EditableState := true;
    end;

    var
        EditableState: Boolean;
}

