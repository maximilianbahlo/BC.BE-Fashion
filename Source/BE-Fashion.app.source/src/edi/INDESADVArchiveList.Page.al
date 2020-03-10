page 5079433 "IN DESADV Archive List"
{
    // BEDAV BL 27.05.2016 : Aktion "öffne geb. Belege" angepasst
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN DESADV Archive List';
    CardPageID = "IN DESADV Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN DESADV Header Archive";
    UsageCategory = History;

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
                field(Description; Description)
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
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
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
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
                    PostedWhseReceiptHeader_LT.SetRange("Source Type", Database::"IN DESADV Header"); //Statt: SETRANGE("Created from IN DESADV",TRUE); //BEDAV BL 27.05.2016
                    PostedWhseReceiptHeader_LT.SetRange("Source No.", "No."); //statt: SETRANGE("IN DESADV No.","No."); //BEDAV BL 27.05.2016
                    if not PostedWhseReceiptHeader_LT.IsEmpty() then
                        Page.Run(0, PostedWhseReceiptHeader_LT);
                end;
            }
        }
    }
}

