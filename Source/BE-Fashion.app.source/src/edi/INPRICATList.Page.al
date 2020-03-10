page 5079452 "IN PRICAT List"
{
    // beterna BL 10.05.2017 : Page nicht editierbar

    Caption = 'IN PRICAT List';
    CardPageID = "IN PRICAT";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Mapping';
    SourceTable = "IN PRICAT Header";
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
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("Receiver Name"; "Receiver Name")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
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
            action("1 - Check &PRICAT (Selection)")
            {
                Caption = '1 - Check &PRICAT (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "IN PRICAT Header";
                    INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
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
                Caption = '2 - Process IN PRICAT (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "IN PRICAT Header";
                    INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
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
                Caption = '&Belege manuell archivieren';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    INPRICATHeader_LT: Record "IN PRICAT Header";
                    EDIMgt_LC: Codeunit "EDI Mgt.";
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
                Caption = '&Item Categories';
                Image = ItemGroup;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "EDI Item Category Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code");
                ShortCutKey = 'Ctrl+3';
            }
            action("&Sizes")
            {
                Caption = '&Sizes';
                Image = Segment;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "EDI Size Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Size Run", "Vendor Size");
                ShortCutKey = 'Ctrl+4';
            }
            action("&Brands")
            {
                Caption = '&Brands';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "EDI Brand Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Brand");
                ShortCutKey = 'Ctrl+5';
            }
            action("Seas&ons")
            {
                Caption = 'Seas&ons';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "EDI Season Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Season");
                ShortCutKey = 'Ctrl+6';
            }
            action("&Colours")
            {
                Caption = '&Colours';
                Image = Category;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "EDI Colour Conversion";
                RunPageLink = "Vendor No. internal" = FIELD("Vendor No.");
                RunPageView = SORTING("Vendor No. internal", "Vendor Colour", "Vendor Colour Text");
                ShortCutKey = 'Ctrl+7';
            }
        }
    }
}

