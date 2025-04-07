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
    Extensible = true;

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
                }
                field("Attachment Type"; Rec."Attachment Type")
                {
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    Importance = Additional;
                }
                field(Description; Rec.Description)
                {
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                }
                field("Set Use for Factbox Scrolling"; Rec."Set Use for Factbox Scrolling")
                {
                }
                field("Create thumbnail"; Rec."Create thumbnail")
                {
                }
                field("Adjust Resolution"; Rec."Adjust Resolution")
                {
                }
                field("Default Resolution"; Rec."Default Resolution")
                {
                }
                field("Delete Storage File"; Rec."Delete Storage File")
                {
                }
                field("Shared Key"; Rec."Az Shared Key")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Storage Account"; Rec."Az Storage Account")
                {
                }
                field("Storage Container"; Rec."Az Storage Container")
                {
                }
                field("Storage Directory"; Rec."Az Storage Directory")
                {
                }
                field("Az Shared Access Signature"; Rec."Az Shared Access Signature")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
                    ObsoleteTag = '22.0';
                    Visible = false;
                }
                field("Shared Key IS"; this.AzSharedKey)
                {
                    Caption = 'Az Shared Key';
                    ToolTip = 'Specifies the Azure Blob Storage Shared Key.';
                    Editable = PageEdit;
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetAzSharedKey(this.AzSharedKey);
                    end;
                }
                field("Az Shared Access Signature IS"; this.AzSharedAccessSignature)
                {
                    Caption = 'Az Shared Access Signature';
                    ToolTip = 'Please enter the Blob shared access token. The token is generated on azure and needs the following permissions: Read, Add, Create, Write, Delete and List.';
                    Editable = PageEdit;
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetAzSharedAccessSignature(this.AzSharedAccessSignature);
                    end;
                }
                field(Timeout; Rec.Timeout)
                {
                    ToolTip = 'Sets the duration in milliseconds to wait before the request times out. Timeout is used with Attachment Type "URL".';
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
        this.PageEdit := CurrPage.Editable();
    end;

    trigger OnOpenPage()
    begin
        this.PageEdit := CurrPage.Editable();
    end;

    var
        PageEdit: Boolean;
        AzSharedAccessSignature, AzSharedKey : Text;
}