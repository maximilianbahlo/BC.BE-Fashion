page 5079450 "IN PRICAT"
{
    // beterna BL 10.05.2017 : nicht editierbar

    Caption = 'IN PRICAT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Mapping';
    SourceTable = "IN PRICAT Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("File Name"; "File Name")
                {
                    Editable = false;
                }
                field("Event No."; "Event No.")
                {
                    Editable = false;
                }
                field("Has Error"; "Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                    Editable = false;
                }
                field("Record Key"; "Record Key")
                {
                    Editable = false;
                }
                field("Message Name"; "Message Name")
                {
                    Editable = false;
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
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
            }
            part(Control7; "IN PRICAT Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            part("EDI Sender Information"; "EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                Provider = Control7;
                SubPageLink = GLN = FIELD("GLN Vendor"),
                              "Source Type" = CONST(Vendor),
                              "Source No." = FIELD("Vendor No.");
            }
            part("EDI ungemappte Informationen"; "EDI Unmapped Information")
            {
                Caption = 'EDI ungemappte Informationen';
                Provider = Control7;
                SubPageLink = GLN = FIELD("GLN Vendor"),
                              "Source Type" = CONST(Vendor);
            }
            part("EDI Pricat FactBox"; "EDI Pricat FactBox")
            {
                Caption = 'EDI Pricat FactBox';
                Provider = Control7;
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Line No." = FIELD("Line No.");
            }
            part("EDI Error Code FactBox"; "EDI Error Codes Assgined")
            {
                Caption = 'EDI Error Code FactBox';
                Provider = Control7;
                SubPageLink = "Source Type" = CONST(5079451),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            part("EDI Item Information"; "EDI Item Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control7;
                SubPageLink = Code = FIELD("EAN (internal)");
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Check &PRICAT")
                {
                    Caption = 'Check &PRICAT';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1';
                    begin
                        if Confirm(CreateConversionsQst, false, TableCaption(), "No.") then
                            INPRICATMgt_LC.CheckINPRICAT(Rec);
                    end;
                }
                action("&Verarbeite IN PRICAT")
                {
                    Caption = '&Verarbeite IN PRICAT';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
                    begin
                        INPRICATMgt_LC.ProcessInPricat(Rec, false, false);
                    end;
                }
                action("&Process without Errors")
                {
                    Caption = '&Process without Errors';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        INPRICATMgt_LC: Codeunit "IN PRICAT Mgt.";
                    begin
                        INPRICATMgt_LC.ProcessInPricat(Rec, true, false);
                    end;
                }
                action("&Beleg manuell archivieren")
                {
                    Caption = '&Beleg manuell archivieren';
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
            group(Mapping)
            {
                Caption = 'Mapping';
                action("&Item Categories")
                {
                    Caption = '&Item Categories';
                    Image = ItemGroup;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "EDI Item Category Conversion";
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
}

