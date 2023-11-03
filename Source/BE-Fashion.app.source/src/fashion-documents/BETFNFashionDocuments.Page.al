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
                        SetStoragePointEditableEx();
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
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Storage Type field.';
                    Editable = false;
                }
                field("Storage Pointer"; Rec."Storage Pointer")
                {
                    ApplicationArea = All;
                    Editable = StoragePointerVisibleEx;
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
                SubPageLink = "Entry No." = field("Entry No.");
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
            action("New Ext. File Doc.")
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = New;
                ToolTip = 'Create a new external document.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CreateDocument(SourceRecordRef);
                end;
            }
            action("Upload File Ex")
            {
                ApplicationArea = All;
                Caption = 'Upload';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a file.';
                Visible = SourceRefInitialized;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.UploadFileEx(Rec);
                    CurrPage.Update();
                end;
            }
            action(OpenEx)
            {
                ApplicationArea = All;
                Caption = 'Open';
                Ellipsis = true;
                Image = Export;
                ShortCutKey = 'Shift+Ctrl+L';
                ToolTip = 'Open file.';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.OpenFileEx(Rec);
                end;
            }
            action("Delete Ex")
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
                    BETFNFashionDocumentMgt.RemoveDocumentEx(Rec, true);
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
                    BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRecordRef);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetStoragePointEditableEx();
    end;

    trigger OnOpenPage()
    begin
        if Format(SourceRecordRef) <> '' then begin
            SourceRefInitialized := true;
            CurrPage.BETFNFNDocDragDropArea.Page.SetRecRef(SourceRecordRef);
            CurrPage.Caption(SourceRecordRef.Caption() + ' - ' + Format(SourceRecordRef.KeyIndex(1).FieldIndex(1).Value()));
        end;
        CurrPage."BET FN Fashion Doc Prevw Part".Page.SetNoOfAssignedDocumentsVisibility(true);
    end;

    var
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
        SourceRecordRef := RecordRef;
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
    end;

    local procedure SetStoragePointEditableEx()
    begin
        case Rec."Storage Type Ex" of
            Rec."Storage Type Ex"::Database:
                StoragePointerVisibleEx := false;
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