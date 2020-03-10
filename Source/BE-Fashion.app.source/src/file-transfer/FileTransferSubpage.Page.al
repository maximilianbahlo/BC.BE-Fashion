page 5407800 "File Transfer Subpage"
{
    // beterna StK 13.10.17 - Erstellt

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "File Transfer Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field("Local Folder"; "Local Folder")
                {
                }
                field("Remote Folder"; "Remote Folder")
                {
                }
                field("File Filter"; "File Filter")
                {
                }
                field("Overwrite Allowed"; "Overwrite Allowed")
                {
                }
                field("Move Files"; "Move Files")
                {
                }
                field("Transfer Type"; "Transfer Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Last Modification User ID"; "Last Modification User ID")
                {
                    Visible = false;
                }
                field("Last Modification Date"; "Last Modification Date")
                {
                    Visible = false;
                }
                field("Last Modification Time"; "Last Modification Time")
                {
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
                        Caption = 'Open Folder';
                        Image = Filed;
                        Promoted = true;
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

