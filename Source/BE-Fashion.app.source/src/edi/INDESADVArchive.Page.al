page 5079431 "IN DESADV Archive"
{
    // BEDAV BL 27.05.2016 : Aktion "öffne geb. Belege" angepasst
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN DESADV Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN DESADV Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079200)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; "Manual Archived")
                    {
                    }
                    field("Date Archived"; "Date Archived")
                    {
                    }
                    field("Time Archived"; "Time Archived")
                    {
                    }
                    field("Archived By"; "Archived By")
                    {
                    }
                    field("Version No."; "Version No.")
                    {
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                    field("Posted Document No."; "Posted Document No.")
                    {
                    }
                }
                group(Control5079206)
                {
                    ShowCaption = false;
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
                }
            }
            part(Control1000000042; "IN DESADV Archive Subform")
            {
                SubPageLink = "Document No." = FIELD("No."),
                              "Version No." = FIELD("Version No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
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
            action("Öffne Geb. Wareneingänge")
            {
                Caption = 'Öffne Geb. Wareneingänge';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
                begin
                    // BEDAV OL CZ 14.11.14
                    PostedWhseReceiptHeader_LT.Reset();
                    PostedWhseReceiptHeader_LT.SetRange("Source Type", Database::"IN DESADV Header"); //Statt: SETRANGE("Created from IN DESADV",TRUE); BEDAV BL 27.05.2016
                    PostedWhseReceiptHeader_LT.SetRange("Source No.", "No."); //Statt: SETRANGE("IN DESADV No.","No."); //BEDAV BL 27.05.2016
                    if not PostedWhseReceiptHeader_LT.IsEmpty() then
                        Page.Run(0, PostedWhseReceiptHeader_LT);
                end;
            }
        }
        area(navigation)
        {
            group("&IN DESADV Archive")
            {
                Caption = '&IN DESADV Archive';
                Visible = false;
                action("Correction Protocol")
                {
                    Caption = 'Correction Protocol';
                    RunObject = Page "IN DESADV Correction Protocol";
                    RunPageLink = "IN DESADV No." = FIELD("No.");
                    RunPageView = SORTING("Source No.");
                }
            }
            action(VERPAC)
            {
                Caption = 'VERPAC';
                Image = List;
                RunObject = Page VERPAC;
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }
}

