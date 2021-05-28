#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407802 "BET FN File Transfer Setup"
{
    // beterna StK 13.10.17 - Erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'File Transfer Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN File Transfer Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("File Transfer is active"; Rec."File Transfer is active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if File Transfer is active.';
                }
                field("File Transfer Nos."; Rec."File Transfer Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Transfer number-series.';
                }
                field("Default Sleep Time Betw. Files"; Rec."Default Sleep Time Betw. Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Sleep Time Between Files.';
                }
                field("Default Max. No. of Filetrans."; Rec."Default Max. No. of Filetrans.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Max. No. of Filetransfers.';
                }
                field("Default Deactivate MD5 Check"; Rec."Default Deactivate MD5 Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if MD5 Check is deactivated by default.';
                }
                field("Only Allow Transfers By UserID"; Rec."Only Allow Transfers By UserID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if transfers are only allowed for specific UserID.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
#endif