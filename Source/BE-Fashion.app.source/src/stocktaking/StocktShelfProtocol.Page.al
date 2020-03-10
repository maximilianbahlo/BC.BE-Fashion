page 5079285 "Stockt. Shelf Protocol"
{
    Caption = 'Stockt. Shelf Protocol';
    DataCaptionFields = "No.", Description;
    PageType = Document;
    SourceTable = "Stockt. Shelf Protocol Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Calculated Quantity"; "Calculated Quantity")
                {
                }
                field(Transferred; Transferred)
                {
                    Editable = false;
                }
                field("Journal Template Name"; "Journal Template Name")
                {
                    Editable = false;
                }
                field("Journal Batch Name"; "Journal Batch Name")
                {
                    Editable = false;
                }
            }
            part(Subform; "Stockt. Shelf Protocol Line")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Shelf/Bin No.");
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create &Areas")
                {
                    Caption = 'Create &Areas';
                    Promoted = true;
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
                    Caption = 'Record Phys. Inventory';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PhysInvRecordingScanform_LP: Page "Phys. Inv. Recording Barcode";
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
                    Caption = '&Transfer Phys. Inventory';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        StocktakingTransfer_LR: Report "Stocktaking Transfer";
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
                    Caption = '&Area Label';
                    Image = Print;
                    Promoted = true;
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
                    Caption = 'Area &Difference List';
                    Image = PrintChecklistReport;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        StocktakingAreaHeader_LT: Record "Stockt. Shelf Protocol Header";
                    begin
                        StocktakingAreaHeader_LT.Reset();
                        StocktakingAreaHeader_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"Area Difference List", true, true, StocktakingAreaHeader_LT);
                    end;
                }
            }
        }
    }

    var
        CreateStocktakingAreas_GR: Report "Create Stocktaking Shelfs";
}

