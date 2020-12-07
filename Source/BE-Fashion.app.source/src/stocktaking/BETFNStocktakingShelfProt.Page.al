/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079285 "BET FN Stocktaking Shelf Prot"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Shelf Protocol';
    DataCaptionFields = "No.", Description;
    PageType = Document;
    SourceTable = "BET FN Stock Shlf Prot Hdr";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Calculated Quantity"; "Calculated Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Quantity.';
                }
                field(Transferred; Transferred)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transferred.';
                    Editable = false;
                }
                field("Journal Template Name"; "Journal Template Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Template Name.';
                    Editable = false;
                }
                field("Journal Batch Name"; "Journal Batch Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Batch Name.';
                    Editable = false;
                }
            }
            part(Subform; "BET FN Stock Shlf Prot Ln")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Shelf/Bin No.");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create &Areas")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Areas';
                    Tooltip = 'Create &Areas';
                    Image = NewBranch;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Clear(CreateStocktakingAreas_GR);
                        CreateStocktakingAreas_GR.GetStockTaking("No.");
                        CreateStocktakingAreas_GR.RunModal();
                    end;
                }
                separator(Action1117300027)
                {
                }
                action("Record Phys. Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Record Phys. Inventory';
                    Tooltip = 'Record Phys. Inventory';
                    Image = PhysicalInventory;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhysInvRecordingScanform_LP: Page "BET FN Phys Invt Rcdg Barc";
                    begin
                        PhysInvRecordingScanform_LP.SetFormParameters('', '', false, '', 0, false, "No.", true);
                        PhysInvRecordingScanform_LP.Run();
                    end;
                }
                separator(Action1117300024)
                {
                }
                action("&Transfer Phys. Inventory")
                {
                    ApplicationArea = All;
                    Caption = '&Transfer Phys. Inventory';
                    Tooltip = '&Transfer Phys. Inventory';
                    Image = PhysicalInventory;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        StocktakingTransfer_LR: Report "BET FN Stocktaking Transfer";
                    begin
                        StocktakingTransfer_LR.SetReportParameters("No.");
                        StocktakingTransfer_LR.Run();
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("&Area Label")
                {
                    ApplicationArea = All;
                    Caption = '&Area Label';
                    Tooltip = '&Area Label';
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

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
                    ApplicationArea = All;
                    Caption = 'Area &Difference List';
                    Tooltip = 'Area &Difference List';
                    Image = PrintChecklistReport;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        StocktakingAreaHeader_LT: Record "BET FN Stock Shlf Prot Hdr";
                    begin
                        StocktakingAreaHeader_LT.Reset();
                        StocktakingAreaHeader_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"BET FN Area Difference List", true, true, StocktakingAreaHeader_LT);
                    end;
                }
            }
        }
    }

    var
        CreateStocktakingAreas_GR: Report "BET FN Create Stock Shlfs";
}

