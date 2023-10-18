/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232723 "BET FN Fashion Doc Typ Assgd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'External Document Assigned Attachment Types';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Typ Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table"; Rec."Source Table")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the source table id where the external documents are assigned to.';
                }
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type that is assigned to the source table.';
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the description of the attachment type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage type of the file.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'replaced by field "Storage Type Ex"';
                    ObsoleteTag = '20.4';
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Storage Type field.';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
                }
                field("Set Use for Factbox Scrolling"; Rec."Set Use for Factbox Scrolling")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
                }
                field("Create thumbnail"; Rec."Create thumbnail")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a thumbnail is created for external files. The thumbnail is used in images and factboxes. This is suggested for all images.';
                }
                field("Shrink Image"; Rec."Shrink Image")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if an image will be shrunk for the thumbnail.';
                }
                field(Timeout; Rec.Timeout)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration in milliseconds to wait before the request times out.';
                }
                field("Shared Key"; Rec."Az Shared Key")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Azure Blob Storage Shared Key.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Shared Key IS"; AzSharedKey)
                {
                    Caption = 'Az Shared Key';
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Azure Blob Storage Account.';
                }
                field("Storage Container"; Rec."Az Storage Container")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Azure Blob Storage Container.';
                }
                field("Storage Directory"; Rec."Az Storage Directory")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Azure Blob Storage Directory.';
                }
                field("Az Shared Access Signature"; Rec."Az Shared Access Signature")
                {
                    ToolTip = 'Specifies the value of the Az Shared Access Signature field.';
                    ApplicationArea = All;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Az Shared Access Signature IS"; AzSharedAccessSignature)
                {
                    Caption = 'Az Shared Access Signature';
                    ApplicationArea = All;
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
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEdit := CurrPage.Editable;
        AzSharedKey := Rec.GetAzSharedKey();
        AzSharedAccessSignature := Rec.GetAzSharedAccessSignature();
    end;

    trigger OnOpenPage()
    begin
        PageEdit := CurrPage.Editable;
    end;

    var
        AzSharedKey, AzSharedAccessSignature : Text;
        PageEdit: Boolean;
}