page 5407802 "File Transfer Setup"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "File Transfer Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("File Transfer is active"; "File Transfer is active")
                {
                }
                field("File Transfer Nos."; "File Transfer Nos.")
                {
                }
                field("Default Sleep Time Betw. Files"; "Default Sleep Time Betw. Files")
                {
                }
                field("Default Max. No. of Filetrans."; "Default Max. No. of Filetrans.")
                {
                }
                field("Default Deactivate MD5 Check"; "Default Deactivate MD5 Check")
                {
                }
                field("Only Allow Transfers By UserID"; "Only Allow Transfers By UserID")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

