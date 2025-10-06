/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079450 "BET FN IN PRICAT"
{

    Caption = 'IN PRICAT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN PRICAT Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN PRICAT Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    Editable = false;
                }
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    Editable = false;
                }
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    Editable = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    Editable = false;
                }
                field("Message Name"; Rec."Message Name")
                {
                    Editable = false;
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
            }
            part(Control7; "BET FN IN PRICAT Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
        area(FactBoxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                Provider = Control7;
                SubPageLink = GLN = field("GLN Vendor"),
                              "SourceType" = const(Vendor),
                              "Source No." = field("Vendor No.");
            }
            part("EDI ungemappte Informationen"; "BET FN EDI Unmapped Info")
            {
                Caption = 'EDI ungemappte Informationen';
                Provider = Control7;
                SubPageLink = GLN = field("GLN Vendor"),
                              "SourceType" = const(Vendor);
            }
            part("EDI Pricat FactBox"; "BET FN EDI PRICAT FactBox")
            {
                Caption = 'EDI Pricat FactBox';
                Provider = Control7;
                SubPageLink = "Document No." = field("Document No."),
                              "Line No." = field("Line No.");
            }
            part("EDI Error Code FactBox"; "BET FN EDI Error Codes Assgd")
            {
                Caption = 'EDI Error Code FactBox';
                Provider = Control7;
                SubPageLink = "Source Type" = const(5079451),
                              "Source No." = field("Document No."),
                              "Source Line No." = field("Line No.");
            }
            part("EDI Item Information"; "BET FN EDI GTIN Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control7;
                SubPageLink = "Reference No." = field("EAN (internal)");
                SubPageView = where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            }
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
                action("Check &PRICAT")
                {
                    Caption = 'Check PRICAT';
                    ToolTip = 'Check PRICAT';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ConfirmManagement: Codeunit "Confirm Management";
                        //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //INPRICATMgt_LC.CheckINPRICAT(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("PRICAT Message Name");
                            BETFNINPRICATHeader := Rec;
                            BETFNINPRICATHeader.SetRecFilter();
                            RecordVariant := BETFNINPRICATHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."PRICAT Message Name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Process IN PRICAT")
                {
                    Caption = 'Process IN PRICAT';
                    ToolTip = 'Process IN PRICAT';
                    Image = New;
                    ShortcutKey = 'Ctrl+2';

                    trigger OnAction()
                    //var
                    //    INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    begin
                        //INPRICATMgt_LC.ProcessInPricat(Rec, false, false);
                        ProcessINPRICAT(Rec, false);
                    end;
                }
                action("&Process without Errors")
                {
                    Caption = 'Process without Errors';
                    ToolTip = 'Process without Errors';
                    Image = New;

                    trigger OnAction()
                    //var
                    //    INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    begin
                        //INPRICATMgt_LC.ProcessInPricat(Rec, true, false);
                        ProcessINPRICAT(Rec, true);
                    end;
                }
                action("Archive Document Manually")
                {
                    Caption = 'Archive Document Manually';
                    ToolTip = 'Archive Document Manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                        RecRef_LTR.GetTable(INPRICATHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
            }
            group(Mapping)
            {
                Caption = 'Mapping';
                action("&Item Categories")
                {
                    Caption = 'Item Categories';
                    ToolTip = 'Item Categories';
                    Image = ItemGroup;
                    RunObject = page "BET FN EDI Item Category Conv";
                    RunPageView = sorting("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                    ShortcutKey = 'Ctrl+3';
                    Visible = not ItemCategoryNewActionVisible;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32422: replaced by action &Item Categories New';
                    ObsoleteTag = '25.0';
                }
                action("&Item Categories New")
                {
                    Caption = 'Item Categories';
                    ToolTip = 'Item Categories';
                    Image = ItemGroup;
                    RunObject = page "BET FN EDI Item Category Con";
                    RunPageView = sorting("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                    ShortcutKey = 'Ctrl+3';
                    Visible = ItemCategoryNewActionVisible;
                }
                action("&Sizes")
                {
                    Caption = 'Sizes';
                    ToolTip = 'Sizes';
                    Image = Segment;
                    RunObject = page "BET FN EDI Size Conversion";
                    RunPageLink = "Vendor No. internal" = field("Vendor No.");
                    RunPageView = sorting("Vendor No. internal", "Vendor Size Run", "Vendor Size");
                    ShortcutKey = 'Ctrl+4';
                }
                action("&Brands")
                {
                    Caption = 'Brands';
                    ToolTip = 'Brands';
                    Image = Relationship;
                    RunObject = page "BET FN EDI Brand Conversion";
                    RunPageLink = "Vendor No. internal" = field("Vendor No.");
                    RunPageView = sorting("Vendor No. internal", "Vendor Brand");
                    ShortcutKey = 'Ctrl+5';
                }
                action("Seas&ons")
                {
                    Caption = 'Seasons';
                    ToolTip = 'Seasons';
                    Image = Calendar;
                    RunObject = page "BET FN EDI Season Conversion";
                    RunPageLink = "Vendor No. internal" = field("Vendor No.");
                    RunPageView = sorting("Vendor No. internal", "Vendor Season");
                    ShortcutKey = 'Ctrl+6';
                }
                action("&Colours")
                {
                    Caption = 'Colours';
                    ToolTip = 'Colours';
                    Image = Category;
                    RunObject = page "BET FN EDI Colour Conversion";
                    RunPageLink = "Vendor No. internal" = field("Vendor No.");
                    RunPageView = sorting("Vendor No. internal", "Vendor Colour", "Vendor Colour Text");
                    ShortcutKey = 'Ctrl+7';
                }
            }
            action(DownloadFile)
            {
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    if Rec."File Name (Archive)" <> '' then
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name (Archive)")
                    else
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Check &PRICAT_Promoted"; "Check &PRICAT")
                {
                }
                actionref("&Process IN PRICAT_Promoted"; "&Process IN PRICAT")
                {
                }
                actionref("&Process without Errors_Promoted"; "&Process without Errors")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Mapping', Comment = 'Generated from the PromotedActionCategories property index 3.';

#pragma warning disable AL0432
                actionref("&Item Categories_Promoted"; "&Item Categories")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32422: replaced by action &Item Categories New';
                    ObsoleteTag = '25.0';
                }

#pragma warning restore AL0432
                actionref("&Item Categories_Promoted New"; "&Item Categories New")
                {
                }
                actionref("&Sizes_Promoted"; "&Sizes")
                {
                }
                actionref("&Brands_Promoted"; "&Brands")
                {
                }
                actionref("Seas&ons_Promoted"; "Seas&ons")
                {
                }
                actionref("&Colours_Promoted"; "&Colours")
                {
                }
            }
        }
    }

    var
        ItemCategoryNewActionVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        ItemCategoryNewActionVisible := BETFNFeatureKeyMgt.IsCronusEDIFieldLengthEnabled();
    end;

    local procedure ProcessINPRICAT(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"; IgnoreErrorLines: Boolean)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINPRICATHeader2: Record "BET FN IN PRICAT Header";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        RecordVariant: Variant;
    begin
        BETFNINPRICATHeader2 := BETFNINPRICATHeader;
        BETFNINPRICATHeader2.SetRecFilter();

        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("PRICAT Message Name");

        RecordVariant := BETFNINPRICATHeader2;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."PRICAT Message Name", RecordVariant, IgnoreErrorLines, false, false);

        if BETFNINPRICATHeader.Find('=') then;
    end;
}