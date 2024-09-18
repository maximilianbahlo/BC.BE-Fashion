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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ToolTip = 'Specifies the Customer Price Group.';
                }
                field("Expected Reduction Amount"; Rec."Expected Reduction Amount")
                {
                    ToolTip = 'Specifies the Expected Reduction Amount.';
                }
                field("Expected Inventory Sales Value"; Rec."Expected Inventory Sales Value")
                {
                    ToolTip = 'Specifies the Expected Inventory Sales Value.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(Barcode; Barcode_G)
                {
                    ToolTip = 'Specifies the Scanfield.';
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
                field("Price Correction"; Rec."Price Correction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Price Correction';
                }
                field("Use Rounded Prices"; Rec."Use Rounded Prices")
                {
                    ToolTip = 'Specifies if rounded prices should be used.';
                }
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
                    ToolTip = 'Specifies the Rounded Price Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    ToolTip = 'Specifies the Expected Quantity.';
                    Importance = Additional;
                }
            }
            part(Subpage; "BET FN Price Mgt Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            part(Control5079210; "BET FN Item Picture Part")
            {
                Provider = Subpage;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Subpage;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create Price Management Lines")
                {
                    Caption = 'Create Price Management Lines';
                    ToolTip = 'Create Price Management Lines';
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
                    Caption = 'Finish Processing';
                    ToolTip = 'Finish Processing';
                    Image = Close;

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.FinishProcessing(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Reopen';
                    ToolTip = 'Reopen';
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
                    ToolTip = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F11';

                    trigger OnAction()
                    begin
                        Clear(PriceManagementMgt_GC);
                        PriceManagementMgt_GC.ReleasePriceManagement(Rec);
                    end;
                }
                action("Print Change List")
                {
                    Caption = 'Print Change List';
                    ToolTip = 'Print Change List';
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
                    Caption = 'Post';
                    ToolTip = 'Post';
                    Image = Post;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        PostDocQst: Label 'Post price management %1?', Comment = '%1';
                    begin
                        Clear(PostPriceManagment_GC);
                        if not ConfirmManagement.GetResponse(StrSubstNo(PostDocQst, Rec."No."), true) then
                            exit;
                        PostPriceManagment_GC.Run(Rec);
                    end;
                }
            }
        }
        area(Navigation)
        {
            group("Price Management")
            {
                Caption = 'Price Management';
                action("Price Notifications")
                {
                    Caption = 'Price Notifications';
                    ToolTip = 'Price Notifications';
                    Image = ExportMessage;
                    Visible = UsePriceNotifEntry;
                    RunObject = page "BET FN Price Notif. Entries";
                    RunPageLink = "Document No." = field("No.");
                }
#pragma warning disable AL0432
                action("Location Messages")
                {
                    Caption = 'Location Messages';
                    ToolTip = 'Location Messages';
                    Image = ExportMessage;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Page BET FN Price Mgt Locs has been removed.';
                    ObsoleteTag = '24.0';
                    trigger OnAction()
                    begin
                        ;
                    end;
                }
#pragma warning restore AL0432
            }
            group("Print Jobs")
            {
                Caption = 'Label Print Jobs';

                action("Label Print Jobs")
                {
                    Caption = 'Label Print Jobs';
                    ToolTip = 'Shows the label print jobs that have been created based on this price management.';
                    Image = PrintForm;
                    RunObject = page "BET FN Label Print Jobs";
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
                actionref(Open_Promoted; Reopen)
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
#pragma warning disable AL0432
                actionref("Location Messages_Promoted"; "Location Messages")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33542 Resolve warnings. Field is obsolete.';
                    ObsoleteTag = '24.4';
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
#pragma warning disable AL0432
        UsePriceNotifEntry := BETFNFashionSetup."Use Price Notif. Entry";
#pragma warning restore AL0432

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PriceManagement_GT: Record "BET FN Price Mgt Header";
        PostPriceManagment_GC: Codeunit "BET FN Posting Price Mgt";
        PriceManagementMgt_GC: Codeunit "BET FN Price Mgt";
        UseAssignedColours: Boolean;
        UsePriceNotifEntry: Boolean;
        Barcode_G: Code[30];
}

