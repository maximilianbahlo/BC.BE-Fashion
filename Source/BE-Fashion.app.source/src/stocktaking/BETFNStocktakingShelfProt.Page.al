/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079285 "BET FN Stocktaking Shelf Prot"
{

    Caption = 'Stockt. Shelf Protocol';
    DataCaptionFields = "No.", Description;
    PageType = Document;
    SourceTable = "BET FN Stock Shlf Prot Hdr";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Calculated Quantity"; Rec."Calculated Quantity")
                {
                    ToolTip = 'Specifies the Calculated Quantity.';
                }
                field(Transferred; Rec.Transferred)
                {
                    ToolTip = 'Specifies the Transferred.';
                    Editable = false;
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    ToolTip = 'Specifies the Journal Template Name.';
                    Editable = false;
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ToolTip = 'Specifies the Journal Batch Name.';
                    Editable = false;
                }
            }
            part(Subform; "BET FN Stock Shlf Prot Ln")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Shelf/Bin No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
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
                action("Create &Areas")
                {
                    Caption = 'Create Areas';
                    ToolTip = 'Create Areas';
                    Image = NewBranch;

                    trigger OnAction()
                    var
                        CreateStocktakingAreas_LR: Report "BET FN Create Stock Shlfs";
                    begin
                        Clear(CreateStocktakingAreas_LR);
                        CreateStocktakingAreas_LR.GetStockTaking(CopyStr(Rec."No.", 1, 10));
                        CreateStocktakingAreas_LR.RunModal();
                    end;
                }
                separator(Action1117300027)
                {
                }
                action("Record Phys. Inventory")
                {
                    Caption = 'Record Phys. Inventory';
                    ToolTip = 'Record Phys. Inventory';
                    Image = PhysicalInventory;

                    trigger OnAction()
                    var
                        PhysInvRecordingScanform_LP: Page "BET FN Phys Invt Rcdg Barc";
                    begin
                        PhysInvRecordingScanform_LP.SetFormParameters('', '', false, '', 0, false, Rec."No.", true);
                        PhysInvRecordingScanform_LP.Run();
                    end;
                }
                separator(Action1117300024)
                {
                }
                action("&Transfer Phys. Inventory")
                {
                    Caption = 'Transfer Phys. Inventory';
                    ToolTip = 'Transfer Phys. Inventory';
                    Image = PhysicalInventory;

                    trigger OnAction()
                    var
                        StocktakingTransfer_LR: Report "BET FN Stocktaking Transfer";
                    begin
                        StocktakingTransfer_LR.SetReportParameters(Rec."No.");
                        StocktakingTransfer_LR.Run();
                    end;
                }
            }
            group("&Print")
            {
                Caption = 'Print';
                action("&Area Label")
                {
                    Caption = 'Area Label';
                    ToolTip = 'Area Label';
                    Image = Print;

                    trigger OnAction()
                    var
                        PrintLabelForEachAreaMsg: Label 'For each Area No. one Label (EAN) will be printed.';
                    begin
                        Message(PrintLabelForEachAreaMsg);
                    end;
                }
                separator(Action1117300026)
                {
                }
                action("Area &Difference List")
                {
                    Caption = 'Area Difference List';
                    ToolTip = 'Area Difference List';
                    Image = PrintChecklistReport;

                    trigger OnAction()
                    var
                        StocktakingAreaHeader_LT: Record "BET FN Stock Shlf Prot Hdr";
                    begin
                        StocktakingAreaHeader_LT.Reset();
                        StocktakingAreaHeader_LT.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Area Difference List", true, true, StocktakingAreaHeader_LT);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create &Areas_Promoted"; "Create &Areas")
                {
                }
                actionref("Record Phys. Inventory_Promoted"; "Record Phys. Inventory")
                {
                }
                actionref("&Transfer Phys. Inventory_Promoted"; "&Transfer Phys. Inventory")
                {
                }
                actionref("&Area Label_Promoted"; "&Area Label")
                {
                }
                actionref("Area &Difference List_Promoted"; "Area &Difference List")
                {
                }
            }
        }
    }
}

