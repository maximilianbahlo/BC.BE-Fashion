/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079252 "Price Management"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 13.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV TB 16.01.15 neue Pageaction "Drucke Änderungsliste" um Bericht 5079252 zu drucken
    // Beterna PhK 16.03.18 Action Errichte Druckaufträge #1099
    // BETERNA TK 25.04.2018 ##1121 diverse Fehlerbehebungen

    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        AssistEdit(Rec);
                    end;
                }
                field("Reduction Date"; "Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("Expected Reduction Amount"; "Expected Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Inventory Sales Value"; "Expected Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Inventory Sales Value.';
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Visible = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Visible = false;
                }
                field(Barcode; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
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
                field("Use Rounded Prices"; "Use Rounded Prices")
                {
                }
                field("Rounded Price Code"; "Rounded Price Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord;
                    end;
                }
            }
            part(Subpage; "Price Management Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part(Control5079210; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Subpage;
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079209; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079208; Notes)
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
                action("Create Price Management Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Create Price Management Lines';
                    Tooltip = 'Create Price Management Lines';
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
                    ApplicationArea = All;
                    Caption = 'Finish Processing';
                    Tooltip = 'Finish Processing';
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
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Tooltip = 'Reopen';
                    Image = ResetStatus;

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.ReopenPriceManagement(Rec);
                    end;
                }
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Release';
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
                    ApplicationArea = All;
                    Caption = 'Print Change List';
                    Tooltip = 'Print Change List';
                    Image = PrintReport;

                    trigger OnAction()
                    var
                        PriceManagement_LT: Record "Price Management";
                    begin
                        PriceManagement_LT.SetRange("No.", "No.");
                        Report.RunModal(Report::"Gross Sales Price Mod.", true, false, PriceManagement_LT);
                    end;
                }
                action("Create Label Print Jobs")
                {
                    ApplicationArea = All;
                    Caption = 'Create Label Print Jobs';
                    Description = 'FN,LPJ';
                    Image = PrintForm;
                    ToolTip = 'One label print job per label type of the used items in the price management will be created.';

                    trigger OnAction()
                    var
                        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
                    begin
                        // beterna THK 20.04.20
                        LabelPrintJobMgt_LC.CreateLabelPrintJobFromPriceManagement(Rec, false, false, false, true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                action("&Post")
                {
                    ApplicationArea = All;
                    Caption = '&Post';
                    Tooltip = '&Post';
                    Image = Post;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostDocQst: Label 'Post price management %1?', Comment = '%1';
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
                    ApplicationArea = All;
                    Caption = 'Location Messages';
                    Tooltip = 'Location Messages';
                    Image = ExportMessage;
                    Promoted = true;
                    PromotedOnly = true;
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

