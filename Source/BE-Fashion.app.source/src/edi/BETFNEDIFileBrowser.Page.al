/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079441 "BET FN EDI File Browser"
{
    ApplicationArea = All;
    Caption = 'EDI File Browser';
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI File Browser";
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
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Full File Name"; Rec."Full File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Full File Name.';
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
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("For Current Company"; Rec."For Current Company")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies whether the file is intended for the current company.';
                }
            }
        }
        area(factboxes)
        {
            part(DragDrop; "BET FN EDI DragDrop Area")
            {
                ApplicationArea = All;
                Visible = true;
                UpdatePropagation = Both;
            }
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Read from &EDI Import Path")
                {
                    ApplicationArea = All;
                    Caption = 'Read EDI Import Path';
                    Tooltip = 'Read EDI Import Path';
                    Image = ImportExport;

                    trigger OnAction()
                    var
                        BETFNEDIFileBrowserMgt: Codeunit "BET FN EDI File Browser Mgt";
                    begin
                        Rec.Reset();
                        BETFNEDIFileBrowserMgt.UpdateFileBrowser(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Import files")
                {
                    ApplicationArea = All;
                    Caption = 'Import files';
                    Tooltip = 'Import files';
                    Image = Import;

                    trigger OnAction()
                    var
                        BETFNEDIFileBrowserMgt: Codeunit "BET FN EDI File Browser Mgt";
                    begin
                        CurrPage.SetSelectionFilter(Rec);
                        BETFNEDIFileBrowserMgt.InitFileImportFromBrowser(Rec);
                        BETFNEDIFileBrowserMgt.UpdateFileBrowser(Rec);
                        Rec.Reset();
                    end;
                }
                action("Archive file")
                {
                    ApplicationArea = All;
                    Caption = 'Archive file';
                    Tooltip = 'Archive file';
                    Image = Archive;

                    trigger OnAction()
                    var
                        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                        BETFNEDIStorage: Interface "BET FN EDI Storage";
                    begin
                        BETFNEDIMgt.GetHandler(BETFNEDIStorage);
                        BETFNEDIStorage.ArchiveFile(Rec."Full File Name");
                        CurrPage.Update(false);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Read from &EDI Import Path_Promoted"; "Read from &EDI Import Path")
                {
                }
                actionref("Import files_Promoted"; "Import files")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNEDIFileBrowserMgt: Codeunit "BET FN EDI File Browser Mgt";
    begin
        BETFNEDIFileBrowserMgt.UpdateFileBrowser(Rec);
        CurrPage.DragDrop.Page.SetRecord(Rec);
    end;

}