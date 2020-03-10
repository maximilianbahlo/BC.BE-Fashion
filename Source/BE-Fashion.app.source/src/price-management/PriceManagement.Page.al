page 5079252 "Price Management"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 13.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV TB 16.01.15 neue Pageaction "Drucke Änderungsliste" um Bericht 5079252 zu drucken
    // Beterna PhK 16.03.18 Action Errichte Druckaufträge #1099
    // BETERNA TK 25.04.2018 ##1121 diverse Fehlerbehebungen

    Caption = 'Price Management';
    PageType = Document;
    SourceTable = "Price Management";
    SourceTableView = SORTING("No.");

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        AssistEdit(Rec);
                    end;
                }
                field("Reduction Date"; "Reduction Date")
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                }
                field("Expected Reduction Amount"; "Expected Reduction Amount")
                {
                }
                field("Expected Inventory Sales Value"; "Expected Inventory Sales Value")
                {
                }
                field("Created by User"; "Created by User")
                {
                    Visible = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    Visible = false;
                }
                field(Barcode; Barcode_G)
                {
                    Caption = 'Scanfield';

                    trigger OnValidate()
                    var
                        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
                    begin
                        //BETERNA TK 25.04.2018 #1121 ...
                        Modify();
                        Commit();
                        //Ende

                        Clear(BarcodeScanMgt_LC);
                        if Barcode_G <> '' then
                            BarcodeScanMgt_LC.InsertPriceMgtDetailLineFromScanfield(Rec, Barcode_G);

                        CurrPage.Update();
                    end;
                }
            }
            part(Subpage; "Price Management Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Control5079210; "Item Picture Part")
            {
                Provider = Subpage;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079209; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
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
                action("Create Price Management Lines")
                {
                    Caption = 'Create Price Management Lines';
                    Image = CreateLinesFromJob;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        PriceManagement_GT.Reset();
                        PriceManagement_GT.Get("No.");
                        PriceManagement_GT.SetRecFilter();
                        if PriceManagement_GT.Find('-') then
                            Report.RunModal(Report::"Create Price Management Lines", true, false, PriceManagement_GT);
                    end;
                }
                action("Finish Processing")
                {
                    Caption = 'Finish Processing';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.FinishProcessing(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Reopen';
                    Image = ResetStatus;

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.ReopenPriceManagement(Rec);
                    end;
                }
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F11';

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.ReleasePriceManagement(Rec);
                    end;
                }
                action("Print Change List")
                {
                    Caption = 'Print Change List';
                    Image = PrintReport;

                    trigger OnAction()
                    var
                        PriceManagement_LT: Record "Price Management";
                    begin
                        PriceManagement_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"Gross Sales Price Mod.", true, false, PriceManagement_LT);
                    end;
                }
                action("Create Printjob")
                {
                    Caption = 'Create Printjob';
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Printjob_LT: Record Printjob;
                        CreatePrintjob_LC: Codeunit "Create Printjob";
                        PrintjobList_LP: Page "Printjob List";
                    begin
                        // Beterna PhK 16.03.18 #1099
                        Clear(CreatePrintjob_LC);
                        CreatePrintjob_LC.PrintjobFromPriceManagement(Printjob_LT, Rec);
                        CurrPage.Update();

                        Commit();
                        Printjob_LT.Reset();
                        Printjob_LT.SetRange("Document Type", Printjob_LT."Document Type"::"Price Management");
                        Printjob_LT.SetRange("Source Document No.", "No.");
                        PrintjobList_LP.SetTableView(Printjob_LT);
                        PrintjobList_LP.RunModal();
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                action("&Post")
                {
                    Caption = '&Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostDocQst: Label 'Post price management %1?';
                    begin
                        Clear(PostPriceManagment_GC);
                        if not Confirm(PostDocQst, true, "No.") then
                            exit;
                        PostPriceManagment_GC.Run(Rec);
                    end;
                }
            }
        }
        area(navigation)
        {
            group("Price Management")
            {
                Caption = 'Price Management';
                action("Location Messages")
                {
                    Caption = 'Location Messages';
                    Image = ExportMessage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Price Management Locations";
                    RunPageLink = "Document No." = FIELD("No.");
                }
            }
        }
    }

    var
        PriceManagement_GT: Record "Price Management";
        PriceManagementMgt_GC: Codeunit "Price Management Mgt.";
        PostPriceManagment_GC: Codeunit "Post Price Management";
        Barcode_G: Code[30];
}

