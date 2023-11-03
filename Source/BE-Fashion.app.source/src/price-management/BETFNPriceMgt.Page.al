/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079252 "BET FN Price Mgt"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 13.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV TB 16.01.15 neue Pageaction "Drucke Änderungsliste" um Bericht 5079252 zu drucken
    // Beterna PhK 16.03.18 Action Errichte Druckaufträge #1099
    // BETERNA TK 25.04.2018 ##1121 diverse Fehlerbehebungen

    Caption = 'Price Management';
    PageType = Document;
    SourceTable = "BET FN Price Mgt Header";
    SourceTableView = sorting("No.");
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Inventory Sales Value.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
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
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                    begin
                        //BETERNA TK 25.04.2018 #1121 ...
                        Rec.Modify();
                        Commit();
                        //Ende

                        Clear(BarcodeScanMgt_LC);
                        if Barcode_G <> '' then
                            BarcodeScanMgt_LC.InsertPriceMgtDetailLineFromScanfield(Rec, Barcode_G);

                        CurrPage.Update();
                    end;
                }
                field("Use Rounded Prices"; Rec."Use Rounded Prices")
                {
                    ToolTip = 'Specifies if rounded prices should be used.';
                    ApplicationArea = All;
                }
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
                    ToolTip = 'Specifies the Rounded Price Code.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Quantity.';
                    Importance = Additional;
                }
            }
            part(Subpage; "BET FN Price Mgt Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(factboxes)
        {
            part(Control5079210; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Subpage;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Subpage;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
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
                Caption = 'Functions';
                action("Create Price Management Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Create Price Management Lines';
                    Tooltip = 'Create Price Management Lines';
                    Image = CreateLinesFromJob;

                    trigger OnAction()
                    begin
                        PriceManagement_GT.Reset();
                        PriceManagement_GT.Get(Rec."No.");
                        PriceManagement_GT.SetRecFilter();
                        if PriceManagement_GT.Find('-') then
                            Report.RunModal(Report::"BET FN Create Price Mgt Lns", true, false, PriceManagement_GT);
                    end;
                }
                action("Finish Processing")
                {
                    ApplicationArea = All;
                    Caption = 'Finish Processing';
                    Tooltip = 'Finish Processing';
                    Image = Close;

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
                        PriceManagement_LT: Record "BET FN Price Mgt Header";
                    begin
                        PriceManagement_LT.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Gross Sales Price Mods", true, false, PriceManagement_LT);
                    end;
                }
                action("Create Label Print Jobs")
                {
                    ApplicationArea = All;
                    Caption = 'Create Label Print Jobs';
                    Image = PrintForm;
                    ToolTip = 'One label print job per label type of the used items in the price management will be created.';

                    trigger OnAction()
                    var
                        LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                    begin
                        // beterna THK 20.04.20
                        LabelPrintJobMgt_LC.CreateLabelPrintJobFromPriceManagement(Rec, false, false, false, true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'Posting';
                action("&Post")
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    Tooltip = 'Post';
                    Image = Post;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostDocQst: Label 'Post price management %1?', Comment = '%1';
                    begin
                        Clear(PostPriceManagment_GC);
                        if not Confirm(PostDocQst, true, Rec."No.") then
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
                action("Price Notifications")
                {
                    ApplicationArea = All;
                    Caption = 'Price Notifications';
                    Tooltip = 'Price Notifications';
                    Image = ExportMessage;
                    Visible = UsePriceNotifEntry;
                    RunObject = Page "BET FN Price Notif. Entries";
                    RunPageLink = "Document No." = field("No.");
                }
#pragma warning disable AL0432
                action("Location Messages")
                {
                    ApplicationArea = All;
                    Caption = 'Location Messages';
                    Tooltip = 'Location Messages';
                    Image = ExportMessage;
                    Visible = not UsePriceNotifEntry;
                    RunObject = Page "BET FN Price Mgt Locs";
                    RunPageLink = "Document No." = field("No.");
                }
#pragma warning restore AL0432
            }
            group("Print Jobs")
            {
                Caption = 'Label Print Jobs';

                action("Label Print Jobs")
                {
                    ApplicationArea = All;
                    Caption = 'Label Print Jobs';
                    Tooltip = 'Shows the label print jobs that have been created based on this price management.';
                    Image = PrintForm;
                    RunObject = Page "BET FN Label Print Jobs";
                    RunPageLink = "Source Type" = const(5079251),
                                  "Source No." = field("No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Price Management Lines_Promoted"; "Create Price Management Lines")
                {
                }
                actionref("Finish Processing_Promoted"; "Finish Processing")
                {
                }
                actionref("Open_Promoted"; Reopen)
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref("&Post_Promoted"; "&Post")
                {
                }
                actionref("Price Notifications_Promoted"; "Price Notifications")
                {
                }
                actionref("Location Messages_Promoted"; "Location Messages")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PriceManagement_GT: Record "BET FN Price Mgt Header";
        PriceManagementMgt_GC: Codeunit "BET FN Price Mgt";
        PostPriceManagment_GC: Codeunit "BET FN Posting Price Mgt";
        Barcode_G: Code[30];
        UsePriceNotifEntry: Boolean;
        UseAssignedColours: Boolean;
}

