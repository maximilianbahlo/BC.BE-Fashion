/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079273 "BET FN FN Doc Typ Assgd Part"
{
    Caption = 'External Document Assigned Attachment Types';
    PageType = ListPart;
    SourceTable = "BET FN Fashion Doc Typ Assgd";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                ShowCaption = false;

                field("Source Table"; Rec."Source Table")
                {
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the source table id where the external documents are assigned to.';
                }
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ToolTip = 'Specifies the attachment type that is assigned to the source table.';
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the description of the attachment type.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    ToolTip = 'Specifies the value of the Storage Type field.';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
                }
                field("Set Use for Factbox Scrolling"; Rec."Set Use for Factbox Scrolling")
                {
                    ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
                }
                field("Create thumbnail"; Rec."Create thumbnail")
                {
                    ToolTip = 'Specifies if a thumbnail is created for external files. The thumbnail is used in images and factboxes. This is suggested for all images.';
                }
                field("Delete Storage File"; Rec."Delete Storage File")
                {
                    ToolTip = 'Specifies if a file will be physically deleted in the implemented storage when the external document record is deleted.';
                }
                field(Timeout; Rec.Timeout)
                {
                    ToolTip = 'Sets the duration in milliseconds to wait before the request times out.';
                }
                field("Shared Key"; Rec."Az Shared Key")
                {
                    ToolTip = 'Specifies the Azure Blob Storage Shared Key.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Shared Key IS"; AzSharedKey)
                {
                    Caption = 'Az Shared Key';
                    ToolTip = 'Specifies the Azure Blob Storage Shared Key.';
                    Editable = PageEdit;
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetAzSharedKey(AzSharedKey);
                    end;
                }
                field("Storage Account"; Rec."Az Storage Account")
                {
                    ToolTip = 'Specifies the Azure Blob Storage Account.';
                }
                field("Storage Container"; Rec."Az Storage Container")
                {
                    ToolTip = 'Specifies the Azure Blob Storage Container.';
                }
                field("Storage Directory"; Rec."Az Storage Directory")
                {
                    ToolTip = 'Specifies the Azure Blob Storage Directory.';
                }
                field("Az Shared Access Signature"; Rec."Az Shared Access Signature")
                {
                    ToolTip = 'Specifies the value of the Az Shared Access Signature field.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Az Shared Access Signature IS"; AzSharedAccessSignature)
                {
                    Caption = 'Az Shared Access Signature';
                    ToolTip = 'Specifies the value of the Az Shared Access Signature field.';
                    Editable = PageEdit;
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetAzSharedAccessSignature(AzSharedAccessSignature);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckConnectionEx)
            {
                Caption = 'Check Connection';
                ToolTip = 'Check Connection';
                Image = AboutNav;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.CheckConnectionEx(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEdit := CurrPage.Editable();
        AzSharedKey := Rec.GetAzSharedKey();
        AzSharedAccessSignature := Rec.GetAzSharedAccessSignature();
    end;

    trigger OnOpenPage()
    begin
        PageEdit := CurrPage.Editable();
    end;

    var
        PageEdit: Boolean;
        AzSharedAccessSignature, AzSharedKey : Text;
}