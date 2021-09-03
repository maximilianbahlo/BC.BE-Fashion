/// <summary>
/// This page displays a list of all fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5138707 "BET FN Fashion Documents"
{
    // SKe 30.08.2021 - #15219 Bugfix Caption().

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'External Documents';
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
                    ToolTip = 'Specifies the attachment type for the external document.';
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Rec.CalcFields("Attachment Type Description");
                    end;
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type description for the external document.';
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
                    ToolTip = 'Specifies the description of this external document.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Visible = ColourVisible;
                    ToolTip = 'Specifies the colour code where the external document is assigned to, e.g. a picture in a specific colour.';
                }
                field("Show in Colours Assigned"; Rec."Show in Colours Assigned")
                {
                    ApplicationArea = All;
                    Visible = ColourVisible;
                    ToolTip = 'Specifies if picture is used on assigned colours as default picture.';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    ApplicationArea = All;
                    Visible = OutputSequenceVisible;
                    ToolTip = 'Specifies the output seqeuence of the picture, e.g. on reports.';
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the storage type of the file.';
                }
                field("Storage Pointer"; Rec."Storage Pointer")
                {
                    ApplicationArea = All;
                    Editable = StoragePointerVisible;
                    ToolTip = 'Specifies the storage pointer of the file.';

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
                    ToolTip = 'Specifies if external document can be edited.';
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
                    ToolTip = 'Specifies the entry no. of the external document.';
                    Visible = false;
                    Editable = false;
                }
                field("Source Table"; Rec."Source Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source table of the external document.';
                    Visible = false;
                }
                field("Source Id"; Rec."Source SystemId")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source systemid of the source table record.';
                    Visible = false;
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
            part(BETFNFNDocDragDropArea; "BET FN FNDoc DragDrop Area")
            {
                ApplicationArea = All;
                Visible = SourceRefInitialized;
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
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
                ToolTip = 'Upload file and store as embedded external document.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocumentFromLocal(SourceRef);
                    CurrPage.Update();
                end;
            }
            action("New Ext. File Doc.")
            {
                ApplicationArea = All;
                Caption = 'New (External)';
                Image = New;
                ToolTip = 'Create new external document that is stored external (URL).';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocumentFromUrl(SourceRef, '');
                end;
            }
            action(TakePicture)
            {
                ApplicationArea = All;
                Caption = 'Take Picture';
                Image = Camera;
                ToolTip = 'Activate the camera on the device.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRef);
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
                    BETFNFashionDocStorage: Interface "BET FN Fashion Doc Storage";
                begin
                    // TODO: Storage type by assigned type
                    BETFNFashionDocStorage := Rec."Storage Type"::Database;
                    BETFNFashionDocStorage.DownloadFile(Rec);
                end;
            }
            action(Delete)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Ellipsis = true;
                Image = Delete;
                ToolTip = 'Delete external document.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.RemoveDocument(Rec, true);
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
                    if Rec."Storage Type" <> Rec."Storage Type"::Hyperlink then
                        Error(FileNotExtErr);

                    Rec.TestField("Storage Pointer");
                    Hyperlink(Rec."Storage Pointer");
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        StoragePointerVisible := (Rec."Storage Type" = Rec."Storage Type"::Hyperlink) or (Rec."Storage Type" = Rec."Storage Type"::"Local Network Share");
    end;

    // trigger OnInit()
    // begin
    //     CurrPage.LookupMode(true);
    // end;

    trigger OnOpenPage()
    begin
        if Format(SourceRef) <> '' then begin
            SourceRefInitialized := true;
            CurrPage.BETFNFNDocDragDropArea.Page.SetRecRef(SourceRef);
            CurrPage.Caption(SourceRef.Caption() + ' - ' + Format(SourceRef.KeyIndex(1).FieldIndex(1).Value()));
        end;
        CurrPage."BET FN Fashion Doc Prevw Part".Page.SetNoOfAssignedDocumentsVisibility(true);
    end;

    var
        SourceRef: RecordRef;
        ColourVisible: Boolean;
        OutputSequenceVisible: Boolean;
        SourceRefInitialized: Boolean;
        StoragePointerVisible: Boolean;


    /// <summary>
    /// Sets the reference to the source table.
    /// </summary>
    /// <param name="SourceRef">The RecordRef of the source table.</param>
    procedure SetSourceRef(Source: RecordRef)
    begin
        SourceRef := Source;
    end;

    procedure ManageColumns(RecRef: RecordRef)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        BETFNFashionDocTypAssgd.Reset();
        BETFNFashionDocTypAssgd.SetRange("Source Table", RecRef.Number());

        BETFNFashionDocSrcTabs.Get(RecRef.Number());
        ColourVisible := BETFNFashionDocSrcTabs."Show Colour Code";
        OutputSequenceVisible := BETFNFashionDocSrcTabs."Show Output Sequence";
    end;

    procedure EditFashionDocuments(RecRef: RecordRef)
    begin
        Rec.SetRange("Source SystemId", RecRef.Field(RecRef.SystemIdNo()).Value());
    end;
}