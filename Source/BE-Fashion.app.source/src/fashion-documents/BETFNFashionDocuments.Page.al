/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5138707 "BET FN Fashion Documents"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Fashion Documents';
    DataCaptionExpression = Caption();
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    PromotedActionCategories = 'New,Process,Report,Attachment';
    SourceTable = "BET FN Fashion Document";

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type for the fashion document.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        AttachmentTypeOnAfterValidate();
                    end;
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type description for the fashion document.';
                }
                field("Default Picture"; Rec."Default Picture")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this picture is used as default picture, e.g. on item card.';
                }
                field("Use for Factbox Scrolling"; Rec."Use for Factbox Scrolling")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies is picture is used for scrolling from a factbox, e.g. on the item card.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of this fashion document.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Visible = ShowColour_G;
                    ToolTip = 'Specifies the colour code where the fashion document is assigned to, e.g. a picture in a specific colour.';
                }
                field("Show in Colours Assigned"; Rec."Show in Colours Assigned")
                {
                    ApplicationArea = All;
                    Visible = ShowColour_G;
                    ToolTip = 'Specifies if picture is used on assigned colours as default picture.';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    ApplicationArea = All;
                    Visible = ShowOutputSequence_G;
                    ToolTip = 'Specifies the output seqeuence of the picture, e.g. on reports.';
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the storage type of the file. Files can be stored embedded in the database or can be referenced by url.';
                }
                field("Storage Pointer"; Rec."Storage Pointer")
                {
                    ApplicationArea = All;
                    Editable = IsExternal_G;
                    ToolTip = 'Specifies the url of an external stored file.';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the file name of the picture.';
                }
                field("Read Only"; Rec."Read Only")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies if fashion document can be edited.';
                }
                field("Original File Name"; Rec."Original File Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the original file name of the picture.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry no. of the fashion document.';
                    Visible = false;
                    Editable = false;
                }
                field("Source Table"; Rec."Source Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source table of the fashion document.';
                    Visible = false;
                }
                field("Source Field 1"; Rec."Source Field 1")
                {
                    ApplicationArea = All;
                    CaptionClass = SourceArray_G[1] [2];
                    Visible = Source1Visible_G;
                    ToolTip = 'Specifies the primary key field 1 of the source table.';
                }
                field("Source Field 2"; Rec."Source Field 2")
                {
                    ApplicationArea = All;
                    CaptionClass = SourceArray_G[2] [2];
                    Visible = Source2Visible_G;
                    ToolTip = 'Specifies the primary key field 2 of the source table.';
                }
                field("Source Field 3"; Rec."Source Field 3")
                {
                    ApplicationArea = All;
                    CaptionClass = SourceArray_G[3] [2];
                    Visible = Source3Visible_G;
                    ToolTip = 'Specifies the primary key field 3 of the source table.';
                }
                field("Source Field 4"; Rec."Source Field 4")
                {
                    ApplicationArea = All;
                    CaptionClass = SourceArray_G[4] [2];
                    Visible = Source4Visible_G;
                    ToolTip = 'Specifies the primary key field 4 of the source table.';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Indicates the time at which the data record was modifed.';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user who modified the data record.';
                    Visible = false;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Indicates the time at which the data record was created.';
                    Visible = false;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user who created the data record.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Entry No." = FIELD("Entry No.");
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
            action("Upload File")
            {
                ApplicationArea = All;
                Caption = 'Upload';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload file and store as embedded fashion document.';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                begin
                    FashionDocumentMgt_LC.ImportNewFileWithSourceArray(SourceArray_G, TableNo_G);
                    CurrPage.Update();
                end;
            }
            action("New Ext. File Doc.")
            {
                ApplicationArea = All;
                Caption = 'New (External)';
                Image = New;
                ToolTip = 'Create new fashion document that is stored external (URL).';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                begin
                    FashionDocumentMgt_LC.CreateNewFNDocWithSourceArrayForExternalFile(SourceArray_G, TableNo_G, '');
                end;
            }
            action(TakePicture)
            {
                ApplicationArea = All;
                Caption = 'Take Picture';
                Image = Camera;
                ToolTip = 'Activate the camera on the device.';
                visible = false;

                trigger OnAction()
                var
                    TempBlob: Codeunit "Temp Blob";
                    CameraInteraction_LP: Page "Camera";
                    InStream_L: InStream;
                begin
                    CameraInteraction_LP.SetAllowEdit(true);
                    CameraInteraction_LP.SetQuality(100);
                    CameraInteraction_LP.SetEncodingType(Enum::"Image Encoding"::PNG);

                    CameraInteraction_LP.RunModal();

                    CameraInteraction_LP.GetPicture(TempBlob);
                    if TempBlob.HasValue() then begin
                        TempBlob.CreateInStream(InStream_L);
                        Rec.Media.ImportStream(InStream_L, 'Camera');
                    end;
                end;
            }
            action("Upload Camera Dir.")
            {
                ApplicationArea = All;
                Caption = 'Upload Camera Dir.';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload all files that are stored in the defined photo camera directory.';
                visible = false;

                trigger OnAction()
                var
                    UserSetup_LT: Record "User Setup";
                    Photos_LP: Page "BET FN Photos";
                    ItemNo_L: Code[20];
                    VendItemNo_L: Code[35];
                begin
                    ItemNo_L := Rec."Source Field 1";
                    VendItemNo_L := 'Test';
                    Photos_LP.ParamTrans(ItemNo_L, VendItemNo_L, '', true);
                    UserSetup_LT.Get(UserId());
                    if UserSetup_LT."BET FN Photo Camera Path" <> '' then
                        Photos_LP.ParamTransFNDoc(TableNo_G, SourceArray_G[1] [3], SourceArray_G[2] [3], SourceArray_G[3] [3], SourceArray_G[4] [3], true)
                    else
                        Photos_LP.ParamTransFNDoc(TableNo_G, SourceArray_G[1] [3], SourceArray_G[2] [3], SourceArray_G[3] [3], SourceArray_G[4] [3], false);
                    Photos_LP.RunModal();
                end;
            }
            action("Download")
            {
                ApplicationArea = All;
                Caption = 'Download';
                Ellipsis = true;
                Image = Export;
                ShortCutKey = 'Shift+Ctrl+L';
                ToolTip = 'Download embedded file.';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                begin
                    FashionDocumentMgt_LC.ExportDocumentToClientFile(Rec);
                end;
            }
            action(Delete)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Ellipsis = true;
                Image = Delete;
                ToolTip = 'Delete fashion document.';

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                begin
                    FashionDocumentMgt_LC.RemoveDocument(Rec, true);
                end;
            }
            action(OpenURL)
            {
                ApplicationArea = All;
                Image = DocInBrowser;
                Caption = 'Open URL';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open URL in default browser';

                trigger OnAction()
                var
                    FileNotExtErr: Label 'File is not external.';
                begin
                    if Rec."Storage Type" <> Rec."Storage Type"::External then
                        Error(FileNotExtErr);

                    Rec.TestField("Storage Pointer");
                    Hyperlink(Rec."Storage Pointer");
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsExternal_G := Rec."Storage Type" = Rec."Storage Type"::External;
    end;

    trigger OnInit()
    begin
        CurrPage.LookupMode(true);
    end;

    var
        Source1Visible_G: Boolean;
        Source2Visible_G: Boolean;
        Source3Visible_G: Boolean;
        Source4Visible_G: Boolean;
        SourceArray_G: array[4, 3] of Text;
        OptionValueCaption_G: array[4] of Text;
        TableNo_G: Integer;
        TableCaption_G: Text;
        ShowColour_G: Boolean;
        ShowOutputSequence_G: Boolean;
        Caption_G: Text;
        IsExternal_G: Boolean;

    local procedure Caption(): Text
    begin
        Clear(Caption_G);

        if TableCaption_G <> '' then
            Caption_G := TableCaption_G + ': ';

        if Rec."Source Field 1" <> '' then
            Caption_G := Caption_G + SourceArray_G[1] [2] + ': ' + SourceArray_G[1] [3] + ', ';

        if Rec."Source Field 2" <> '' then
            Caption_G := Caption_G + SourceArray_G[2] [2] + ': ' + SourceArray_G[2] [3] + ', ';

        if Rec."Source Field 3" <> '' then
            Caption_G := Caption_G + SourceArray_G[3] [2] + ': ' + SourceArray_G[3] [3] + ', ';

        if Rec."Source Field 4" <> '' then
            Caption_G := Caption_G + SourceArray_G[4] [2] + ': ' + SourceArray_G[4] [3];

        Caption_G := DelChr(Caption_G, '>', ', ');

        exit(Caption_G);
    end;

    local procedure AttachmentTypeOnAfterValidate()
    begin
        Rec.CalcFields("Attachment Type Description");
    end;

    [Scope('OnPrem')]
    procedure ManageColumns(RecRef_PRR: RecordRef)
    var
        FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
    begin
        FashionDocTypesAssigned_LT.Reset();
        FashionDocTypesAssigned_LT.SetRange("Source Table", RecRef_PRR.Number());

        FashionDocumentSourceTables_LT.Get(RecRef_PRR.Number());
        ShowColour_G := FashionDocumentSourceTables_LT."Show Colour Code";
        ShowOutputSequence_G := FashionDocumentSourceTables_LT."Show Output Sequence";
    end;

    [Scope('OnPrem')]
    procedure EditFashionDocuments(RecRef_PRR: RecordRef)
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        i: Integer;
    begin
        FashionDocumentMgt_LC.FillFashionDocumentsArray(RecRef_PRR, SourceArray_G, OptionValueCaption_G);

        TableNo_G := RecRef_PRR.Number();
        TableCaption_G := RecRef_PRR.Name();

        Rec.SetRange("Source Table", TableNo_G);
        for i := 1 to ArrayLen(SourceArray_G) do begin
            case i of
                1:
                    Rec.SetRange("Source Field 1", SourceArray_G[i] [3]);
                2:
                    Rec.SetRange("Source Field 2", SourceArray_G[i] [3]);
                3:
                    Rec.SetRange("Source Field 3", SourceArray_G[i] [3]);
                4:
                    Rec.SetRange("Source Field 4", SourceArray_G[i] [3]);
            end;
        end;

        SetVisibility();
    end;

    [Scope('OnPrem')]
    procedure SetVisibility()
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArray_G) do begin
            case i of
                1:
                    Source1Visible_G := SourceArray_G[i, 3] <> '';
                2:
                    Source2Visible_G := SourceArray_G[i, 3] <> '';
                3:
                    Source3Visible_G := SourceArray_G[i, 3] <> '';
                4:
                    Source4Visible_G := SourceArray_G[i, 3] <> '';
            end;
        end;
    end;
}

