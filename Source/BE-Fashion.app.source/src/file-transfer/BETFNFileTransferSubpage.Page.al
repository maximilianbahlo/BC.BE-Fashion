#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407800 "BET FN File Transfer Subpage"
{
    // beterna StK 13.10.17 - Erstellt

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN File Transfer Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Local Folder"; Rec."Local Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Local Folder.';
                }
                field("Remote Folder"; Rec."Remote Folder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remote Folder.';
                }
                field("File Filter"; Rec."File Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Filter.';
                }
                field("Overwrite Allowed"; Rec."Overwrite Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Overwriting of files is allowed.';
                }
                field("Move Files"; Rec."Move Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Files are moved.';
                }
                field("Transfer Type"; Rec."Transfer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Last Modification User ID"; Rec."Last Modification User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Modification User ID.';
                    Visible = false;
                }
                field("Last Modification Date"; Rec."Last Modification Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Modification Date.';
                    Visible = false;
                }
                field("Last Modification Time"; Rec."Last Modification Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Modification Time.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                group("F&unctions")
                {
                    Caption = 'F&unctions';
                    Image = "Action";
                    action(OpenFolder)
                    {
                        ApplicationArea = All;
                        Caption = 'Open Folder';
                        Tooltip = 'Open Folder';
                        Image = Filed;
                        Promoted = true;
                        PromotedOnly = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            HyperLink(Rec."Local Folder");
                        end;
                    }
                }
            }
        }
    }
}
#endif