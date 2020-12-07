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
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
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
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("For Current Company"; "For Current Company")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the For Current Company.';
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Read from &EDI Import Path")
                {
                    ApplicationArea = All;
                    Caption = 'Read from &EDI Import Path';
                    Tooltip = 'Read from &EDI Import Path';
                    Image = ImportExport;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                    begin
                        Reset();
                        EDIMgt_LC.UpdateFileBrowser(Rec);
                    end;
                }
                action("Import files")
                {
                    ApplicationArea = All;
                    Caption = 'Import files';
                    Tooltip = 'Import files';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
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
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.UpdateFileBrowser(Rec);
    end;
}

