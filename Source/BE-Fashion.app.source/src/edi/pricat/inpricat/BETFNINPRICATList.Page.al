/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079452 "BET FN IN PRICAT List"
{
    // beterna BL 10.05.2017 : Page nicht editierbar

    ApplicationArea = All;
    Caption = 'IN PRICATs';
    CardPageID = "BET FN IN PRICAT";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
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
            action("1 - Check &PRICAT (Selection)")
            {
                ApplicationArea = All;
                Caption = '1 - Check PRICAT (Selection)';
                ToolTip = '1 - Check PRICAT (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    RecordVariant: Variant;
                    CreateConversionsQst: Label 'Check %1 IN PRICAT Documents and create possible conversions?', Comment = '%1';
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if Confirm(CreateConversionsQst, false, INPRICATHeader_LT.Count(), Rec."No.") then begin
                        //INPRICATMgt_LC.BatchCheckInPricat(INPRICATHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("PRICAT Message Name");

                        RecordVariant := INPRICATHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."PRICAT Message Name", RecordVariant, false);
                    end;
                end;
            }
            action("2 - Process IN PRICAT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN PRICAT (Selection)';
                Tooltip = '2 - Process IN PRICAT (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    RecordVariant: Variant;
                    ProcessInPricatDocQst: Label 'Do you want to process %1 IN PRICAT Documents?', Comment = '%1';
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if Confirm(ProcessInPricatDocQst, false, INPRICATHeader_LT.Count(), Rec."No.") then begin
                        //INPRICATMgt_LC.ProcessBatchInPricat(INPRICATHeader_LT, false, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("PRICAT Message Name");

                        RecordVariant := INPRICATHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."PRICAT Message Name", RecordVariant, false, false, false);
                    end;
                end;
            }
            action("&Belege manuell archivieren")
            {
                ApplicationArea = All;
                Caption = 'Belege manuell archivieren';
                ToolTip = 'Belege manuell archivieren';
                Image = DeleteAllBreakpoints;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22599 Pending removal - action will be replaced by new action Archive Documents Manually';
                ObsoleteTag = '21.3';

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
            action("Archive Documents Manually")
            {
                ApplicationArea = All;
                Caption = 'Archive Documents Manually';
                Tooltip = 'Archive Documents Manually';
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
        area(navigation)
        {
            action("&Item Categories")
            {
                ApplicationArea = All;
                Caption = 'Item Categories';
                ToolTip = 'Item Categories';
                Image = ItemGroup;
                RunObject = Page "BET FN EDI Item Category Conv";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                ShortCutKey = 'Ctrl+3';
            }
            action("&Sizes")
            {
                ApplicationArea = All;
                Caption = 'Sizes';
                ToolTip = 'Sizes';
                Image = Segment;
                RunObject = Page "BET FN EDI Size Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Size Run", "Vendor Size");
                ShortCutKey = 'Ctrl+4';
            }
            action("&Brands")
            {
                ApplicationArea = All;
                Caption = 'Brands';
                ToolTip = 'Brands';
                Image = Relationship;
                RunObject = Page "BET FN EDI Brand Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Brand");
                ShortCutKey = 'Ctrl+5';
            }
            action("Seas&ons")
            {
                ApplicationArea = All;
                Caption = 'Seasons';
                ToolTip = 'Seasons';
                Image = Calendar;
                RunObject = Page "BET FN EDI Season Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Season");
                ShortCutKey = 'Ctrl+6';
            }
            action("&Colours")
            {
                ApplicationArea = All;
                Caption = 'Colours';
                ToolTip = 'Colours';
                Image = Category;
                RunObject = Page "BET FN EDI Colour Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Colour", "Vendor Colour Text");
                ShortCutKey = 'Ctrl+7';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("1 - Check &PRICAT (Selection)_Promoted"; "1 - Check &PRICAT (Selection)")
                {
                }
                actionref("2 - Process IN PRICAT (Selection)_Promoted"; "2 - Process IN PRICAT (Selection)")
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

                actionref("&Item Categories_Promoted"; "&Item Categories")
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
}