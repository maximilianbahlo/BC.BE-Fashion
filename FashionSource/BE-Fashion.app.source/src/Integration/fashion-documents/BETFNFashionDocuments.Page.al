/// <summary>
/// This page displays a list of all fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5138707 "BET FN Fashion Documents"
{
    // SKe 30.08.2021 - #15219 Bugfix Caption().

    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'External Documents';
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Fashion Document";
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Doc Src Tabs" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        Rec.CalcFields("Attachment Type Description");
                        SetStoragePointEditableEx();
                    end;
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                }
                field("Default Picture"; Rec."Default Picture")
                {
                }
                field("Use for Factbox Scrolling"; Rec."Use for Factbox Scrolling")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Visible = ColourVisible;
                }
                field("Show in Colours Assigned"; Rec."Show in Colours Assigned")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'This field is not used anymore. Displayed picture is managed by fields "Default Picture" and "Use for Factbox Scrolling".';
                    ObsoleteTag = '25.5';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    Visible = OutputSequenceVisible;
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    Editable = false;
                }
                field("Storage Pointer"; Rec."Storage Pointer")
                {
                    Editable = StoragePointerVisibleEx;
                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Read Only"; Rec."Read Only")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Original File Name"; Rec."Original File Name")
                {
                    Editable = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Source Table"; Rec."Source Table")
                {
                    Visible = false;
                }
                field("Source Id"; Rec."Source SystemId")
                {
                    Visible = false;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Indicates the time at which the data record was modifed.';
                }
                field(SystemModifiedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemModifiedBy))
                {
                    Caption = 'Modified by User';
                    ToolTip = 'Specifies the user who modified the data record.';
                    Visible = false;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Indicates the time at which the data record was created.';
                    Visible = false;
                }
                field(SystemCreatedBy; FNHelperFuncs.GetUserNameFromSecurityId(Rec.SystemCreatedBy))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the user who created the data record.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(BETFNFNDocDragDropArea; "BET FN FNDoc DragDrop Area")
            {
                Visible = SourceRefInitialized;
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Entry No." = field("Entry No.");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("New Ext. File Doc.")
            {
                Caption = 'Add URL';
                Image = LinkWeb;
                ToolTip = 'Create a new entry in external document, insert the URL in field "storage pointer". If the file format is supported, it will be shown in the factbox.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocument(this.SourceRecordRef);
                end;
            }
            fileuploadaction(UploadMultipleFiles)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Upload files...';
                AllowMultipleFiles = true;
                ToolTip = 'Upload one or more files. After selecting the files you have to assign Attachment Types to each file.';
                Visible = SourceRefInitialized;
                Image = Import;

                trigger OnAction(files: List of [FileUpload])
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.UploadMultipleFiles(files, this.SourceRecordRef);
                end;
            }
            action("Upload File Ex")
            {
                Caption = 'Upload';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a file.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47796 TicketNo. Pending removal - Not in use anymore. For Uploading files use "Upload files" action or "Drag&Drop" FactBox, for creating an URL use "Add URL"';
                ObsoleteTag = '27.3';
                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.UploadFileEx(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(OpenEx)
            {
                Caption = 'Download';
                Ellipsis = true;
                Image = Export;
                ShortcutKey = 'Shift+Ctrl+L';
                ToolTip = 'Download file.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.OpenFileEx(Rec);
                end;
            }
            action("Delete Ex")
            {
                Caption = 'Delete';
                Ellipsis = true;
                Image = Delete;
                ToolTip = 'Delete external document.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.RemoveDocumentEx(Rec, true);
                end;
            }
            action(TakePicture)
            {
                Caption = 'Take Picture';
                Image = Camera;
                ToolTip = 'Activate the camera on the device.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocumentFromCamera(this.SourceRecordRef);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                actionref("New Ext. File Doc._Promoted"; "New Ext. File Doc.")
                {
                }
                actionref(TakePicture_Promoted; TakePicture)
                {
                }
            }
            group(Category_Process)
            {
                actionref(UploadMultipleFilesPromoted; UploadMultipleFiles)
                {
                }
                actionref(OpenEx_Promoted; OpenEx)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetStoragePointEditableEx();
    end;

    trigger OnOpenPage()
    begin
        if Format(this.SourceRecordRef) <> '' then begin
            this.SourceRefInitialized := true;
            CurrPage.BETFNFNDocDragDropArea.Page.SetRecRef(this.SourceRecordRef);
            CurrPage.Caption(Rec.TableCaption + ' - ' + this.SourceRecordRef.Caption() + ' ' + Format(this.SourceRecordRef.KeyIndex(1).FieldIndex(1).Caption) + ' ' + Format(this.SourceRecordRef.KeyIndex(1).FieldIndex(1).Value()));
        end;
        CurrPage."BET FN Fashion Doc Prevw Part".Page.SetNoOfAssignedDocumentsVisibility(true);
    end;

    var
        FNHelperFuncs: Codeunit "BET FN Helpers General";
        SourceRecordRef: RecordRef;
        ColourVisible: Boolean;
        OutputSequenceVisible: Boolean;
        SourceRefInitialized: Boolean;
        StoragePointerVisibleEx: Boolean;


    /// <summary>
    /// Sets the reference to the source table.
    /// </summary>
    /// <param name="RecordRef">The RecordRef of the source table.</param>
    procedure SetSourceRef(RecordRef: RecordRef)
    begin
        this.SourceRecordRef := RecordRef;
    end;

    procedure ManageColumns(RecordRef: RecordRef)
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        NoExternalDocsFoundForTableErr: Label 'No record was found in table "%1 %2" for source table "%3 %4".', Comment = '%1 = BETFNFashionDocSrcTabs.RecordId.TableNo, %2 = BETFNFashionDocSrcTabs.TableCaption, %3 = RecRef.Number, %4 = RecRef.Name';
    begin
        if not BETFNFashionDocSrcTabs.Get(RecordRef.Number()) then
            Error(NoExternalDocsFoundForTableErr, BETFNFashionDocSrcTabs.RecordId.TableNo(), BETFNFashionDocSrcTabs.TableCaption(), RecordRef.Number(), RecordRef.Name());

        ColourVisible := BETFNFashionDocSrcTabs."Show Colour Code";
        OutputSequenceVisible := BETFNFashionDocSrcTabs."Show Output Sequence";
    end;

    procedure EditFashionDocuments(RecordRef: RecordRef)
    begin
        Rec.SetRange("Source SystemId", RecordRef.Field(RecordRef.SystemIdNo()).Value());
        Rec.SetRange("Source Table", RecordRef.Number());
    end;

    local procedure SetStoragePointEditableEx()
    begin
        case Rec."Storage Type Ex" of
            Rec."Storage Type Ex"::Database:
                StoragePointerVisibleEx := false;
            Rec."Storage Type Ex"::URL:
                StoragePointerVisibleEx := true;
            else
                OnElseStoragePointerVisibleEx(Rec, StoragePointerVisibleEx);
        end;
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Replaced by event OnElseStoragePointerVisibleEx', '20.4')]
    local procedure OnElseStoragePointerVisible(BETFNFashionDocument: Record "BET FN Fashion Document"; var StoragePointerVisible: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseStoragePointerVisibleEx(BETFNFashionDocument: Record "BET FN Fashion Document"; var StoragePointerVisible: Boolean)
    begin
    end;
}