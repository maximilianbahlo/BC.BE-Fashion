#pragma implicitwith disable
page 5079403 "BET FN BE-Code Picture Preview"
{
    ApplicationArea = All;
    Caption = 'BE-Code Picture Preview';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN BE-Code Register";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            field(Picture; Rec.Picture)
            {
                ApplicationArea = Invoicing, Basic, Suite;
                ShowCaption = false;
                ToolTip = 'Specifies the picture that has been inserted by BE-Code Service.';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ExportFile)
            {
                ApplicationArea = All;
                Caption = 'Export';
                Enabled = DeleteExportEnabled;
                Image = Export;
                ToolTip = 'Export the data to a file.';
                Visible = HideActions = FALSE;

                trigger OnAction()
                var
                    BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
                    FileManagement: Codeunit "File Management";
                    TempBlob: Codeunit "Temp Blob";
                    ToFile: Text;
                    // ExportPath: Text;
                    FileExtension: Text;
                    ToFileFormatLbl: Label '%1 %2.%3', Locked = true;
                // FormatLbl: Label '%1', Locked = true;
                begin
                    Rec.TestField("Primary Key");
                    Rec.TestField(Content);

                    FileExtension := BETFNBECodeFunctions.GetFileExtensionFromMediaID(Rec.Picture.MediaId());
                    ToFile := StrSubstNo(ToFileFormatLbl, 'Becode ', Rec.Content, FileExtension);

                    // ExportPath := TemporaryPath + StrSubstNo(FormatLbl, Rec."Primary Key") + Format(Rec.Picture.MediaId()) + '\';
                    // Rec.Picture.ExportFile(ExportPath + ToFile);
                    // FileManagement.ExportImage(ExportPath, ToFile);

                    TempBlob.FromRecord(Rec, Rec.FieldNo(Picture));
                    FileManagement.BLOBExport(TempBlob, ToFile, true);
                end;
            }
            action(DeletePicture)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Enabled = DeleteExportEnabled;
                Image = Delete;
                ToolTip = 'Delete the record.';
                Visible = HideActions = FALSE;

                trigger OnAction()
                begin
                    DeleteItemPicture();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetEditableOnPictureActions();
    end;

    var
        DeleteImageQst: Label 'Are you sure you want to delete the picture?';
        DeleteExportEnabled: Boolean;
        HideActions: Boolean;

    local procedure SetEditableOnPictureActions()
    begin
        DeleteExportEnabled := Rec.Picture.Count() <> 0;
    end;

    procedure SetHideActions()
    begin
        HideActions := true;
    end;

    procedure DeleteItemPicture()
    begin
        Rec.TestField("Primary Key");

        if not Confirm(DeleteImageQst) then
            exit;

        Clear(Rec.Picture);
        Rec.Modify(true);
    end;
}

#pragma implicitwith restore

