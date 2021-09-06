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
                    Tooltip = 'Specifies the For Current Company.';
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
#if ONPREM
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
                        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                    begin
                        Rec.Reset();
                        BETFNEDIMgt.UpdateFileBrowser(Rec);
                    end;
                }
#endif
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
                        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                    begin
                        CurrPage.SetSelectionFilter(Rec);
                        BETFNEDIMgt.InitFileImportFromBrowser(Rec);
#if ONPREM
                        BETFNEDIMgt.UpdateFileBrowser(Rec);
#endif
                        Rec.Reset();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
#if ONPREM
        BETFNEDIMgt.UpdateFileBrowser(Rec);
#endif
        CurrPage.DragDrop.Page.SetRecord(Rec);
    end;

}