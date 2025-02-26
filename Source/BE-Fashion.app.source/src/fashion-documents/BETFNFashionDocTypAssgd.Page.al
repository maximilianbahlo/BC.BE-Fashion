/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232723 "BET FN Fashion Doc Typ Assgd"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'External Document Assigned Attachment Types';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Typ Assgd";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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
                field("Shrink Image"; Rec."Shrink Image")
                {
                }
                field("Shared Key"; Rec."Az Shared Key")
                {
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
                field(Timeout; Rec.Timeout)
                {
                }
                field("SAS Expiry Date"; Rec."SAS Expiry Date")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
            }
        }

        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEdit := CurrPage.Editable;

    end;

    trigger OnOpenPage()
    begin
        PageEdit := CurrPage.Editable;
    end;

    var
        PageEdit: Boolean;
        AzSharedAccessSignature, AzSharedKey : Text;
}