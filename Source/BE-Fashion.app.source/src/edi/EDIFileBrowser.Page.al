page 5079441 "EDI File Browser"
{
    Caption = 'EDI File Browser';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "EDI File Browser";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("File Name"; "File Name")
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
                field("ID Sender"; "ID Sender")
                {
                }
                field("For Current Company"; "For Current Company")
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Read from &EDI Import Path")
                {
                    Caption = 'Read from &EDI Import Path';
                    Image = ImportExport;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                    begin
                        Reset();
                        EDIMgt_LC.UpdateFileBrowser(Rec);
                    end;
                }
                action("Import files")
                {
                    Caption = 'Import files';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(Rec);
                        EDIMgt_LC.InitFileImportFromBrowser(Rec);
                        EDIMgt_LC.UpdateFileBrowser(Rec);
                        Reset();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        EDIMgt_LC: Codeunit "EDI Mgt.";
    begin
        EDIMgt_LC.UpdateFileBrowser(Rec);
    end;
}

