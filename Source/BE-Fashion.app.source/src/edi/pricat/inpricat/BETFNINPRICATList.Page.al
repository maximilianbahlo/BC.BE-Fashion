/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079452 "BET FN IN PRICAT List"
{
    // beterna BL 10.05.2017 : Page nicht editierbar

    ApplicationArea = All;
    Caption = 'IN PRICATs';
    CardPageId = "BET FN IN PRICAT";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN PRICAT Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ToolTip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ToolTip = 'Specifies the GLN Participant Name.';
                }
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
            action("1 - Check &PRICAT (Selection)")
            {
                Caption = '1 - Check PRICAT (Selection)';
                ToolTip = '1 - Check PRICAT (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateConversionsQst: Label 'Check %1 IN PRICAT Documents and create possible conversions?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec."No."), false) then begin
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
                Caption = '2 - Process IN PRICAT (Selection)';
                ToolTip = '2 - Process IN PRICAT (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    //INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInPricatDocQst: Label 'Do you want to process %1 IN PRICAT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInPricatDocQst, Rec."No."), false) then begin
                        //INPRICATMgt_LC.ProcessBatchInPricat(INPRICATHeader_LT, false, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("PRICAT Message Name");

                        RecordVariant := INPRICATHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."PRICAT Message Name", RecordVariant, false, false, false);
                    end;
                end;
            }
            action("Archive Documents Manually")
            {
                Caption = 'Archive Documents Manually';
                ToolTip = 'Archive Documents Manually';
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
        area(Navigation)
        {
            action("&Item Categories")
            {
                Caption = 'Item Categories';
                ToolTip = 'Item Categories';
                Image = ItemGroup;
                RunObject = page "BET FN EDI Item Category Conv";
                RunPageLink = "Vendor No. internal" = field("Vendor No.");
                RunPageView = sorting("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                ShortcutKey = 'Ctrl+3';
                ObsoleteState = Pending;
                ObsoleteReason = '#32422: replaced by action &Item Categories New';
                ObsoleteTag = '25.0';
                Visible = not ItemCategoryNewActionVisible;
            }
            action("&Item Categories New")
            {
                Caption = 'Item Categories';
                ToolTip = 'Item Categories';
                Image = ItemGroup;
                RunObject = page "BET FN EDI Item Category Con";
                RunPageLink = "Vendor No. internal" = field("Vendor No.");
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
}