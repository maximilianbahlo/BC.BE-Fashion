/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079452 "BET FN IN PRICAT List"
{
    // beterna BL 10.05.2017 : Page nicht editierbar

    ApplicationArea = All;
    Caption = 'IN PRICAT List';
    CardPageID = "BET FN IN PRICAT";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Mapping';
    SourceTable = "BET FN IN PRICAT Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; "Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("GLN Participant Name"; "GLN Participant Name")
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
                Caption = '1 - Check &PRICAT (Selection)';
                Tooltip = '1 - Check &PRICAT (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    CreateConversionsQst: Label 'Check %1 IN PRICAT Documents and create possible conversions?', Comment = '%1';
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if Confirm(CreateConversionsQst, false, INPRICATHeader_LT.Count(), "No.") then
                        INPRICATMgt_LC.BatchCheckInPricat(INPRICATHeader_LT);
                end;
            }
            action("2 - Process IN PRICAT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN PRICAT (Selection)';
                Tooltip = '2 - Process IN PRICAT (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
                    INPRICATMgt_LC: Codeunit "BET FN IN PRICAT Mgt";
                    ProcessInPricatDocQst: Label 'Do you want to process %1 IN PRICAT Documents?', Comment = '%1';
                begin
                    INPRICATHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INPRICATHeader_LT);
                    if Confirm(ProcessInPricatDocQst, false, INPRICATHeader_LT.Count(), "No.") then
                        INPRICATMgt_LC.ProcessBatchInPricat(INPRICATHeader_LT, false, false);
                end;
            }
            action("&Belege manuell archivieren")
            {
                ApplicationArea = All;
                Caption = '&Belege manuell archivieren';
                Tooltip = '&Belege manuell archivieren';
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
                Caption = '&Item Categories';
                Tooltip = '&Item Categories';
                Image = ItemGroup;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "BET FN EDI Item Category Conv";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                ShortCutKey = 'Ctrl+3';
            }
            action("&Sizes")
            {
                ApplicationArea = All;
                Caption = '&Sizes';
                Tooltip = '&Sizes';
                Image = Segment;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "BET FN EDI Size Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Size Run", "Vendor Size");
                ShortCutKey = 'Ctrl+4';
            }
            action("&Brands")
            {
                ApplicationArea = All;
                Caption = '&Brands';
                Tooltip = '&Brands';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "BET FN EDI Brand Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Brand");
                ShortCutKey = 'Ctrl+5';
            }
            action("Seas&ons")
            {
                ApplicationArea = All;
                Caption = 'Seas&ons';
                Tooltip = 'Seas&ons';
                Image = Calendar;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "BET FN EDI Season Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Season");
                ShortCutKey = 'Ctrl+6';
            }
            action("&Colours")
            {
                ApplicationArea = All;
                Caption = '&Colours';
                Tooltip = '&Colours';
                Image = Category;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "BET FN EDI Colour Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Colour", "Vendor Colour Text");
                ShortCutKey = 'Ctrl+7';
            }
        }
    }
}

