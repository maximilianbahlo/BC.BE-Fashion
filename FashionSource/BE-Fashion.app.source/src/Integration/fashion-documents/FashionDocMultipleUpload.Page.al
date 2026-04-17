namespace BeTerna.Fashion.Integration.FashionDocuemnts;

/// <summary>
/// This page is for importiung multpile files into the fashion documents. The user has to select for all documents an attachment type.
/// The attachment type defines the storage type (Azure BLOB Storage, Database, URL). URL is not working here -> can be done in the exteral documents page.
/// </summary>
page 5594110 "Fashion Doc. Multiple Upload"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "BET FN Fashion Document";
    SourceTableTemporary = true;
    Caption = 'External Document Upload';
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    Editable = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Attachment Type Rec"; Rec."Attachment Type")
                {
                    Caption = 'Attachment Type';
                    ToolTip = 'Select an Attachment Type for storing the external document.';
                    TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = field("Source Table"), "Storage Type Ex" = field("Storage Type Filter"));
                    ShowMandatory = true;
                }

                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("BET FN Media Set FactBox"; "Tenant Media Set FactBox")
            {
                SubPageLink = "Entry No." = field("Entry No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SetAttachmentTypeInSelection)
            {
                Caption = 'Set Attachment Type';
                ToolTip = 'Chooes an Attachment Type for the selected documents.';
                Image = SelectField;

                trigger OnAction()
                var
                    TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary;
                begin
                    this.SetTempSelectionFilter(TempBETFNFashionDocument);
                    this.SetAttachmentType(TempBETFNFashionDocument);
                    CurrPage.Update();
                end;
            }

            action(ActOK)
            {
                ApplicationArea = All;
                Caption = 'Import files';
                Image = Approve;
                ToolTip = 'Store the uploaded files.';
                trigger OnAction()
                begin
                    Confirmed := true;
                    CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ActOK_Promoted; ActOK)
                {
                }
                actionref(SetAttachmentTypeInSelection_Promoted; SetAttachmentTypeInSelection)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        this.SetStorageTypeFilter();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage."BET FN Media Set FactBox".Page.SetRecord(Rec);
    end;

    procedure SetAttachmentType(var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary)
    var
        BETFNFNDocTypAssgdSelected: Record "BET FN Fashion Doc Typ Assgd";
    begin
        if TempBETFNFashionDocument.FindFirst() then begin
            BETFNFNDocTypAssgdSelected.Reset();
            BETFNFNDocTypAssgdSelected.SetRange("Source Table", TempBETFNFashionDocument."Source Table");
            BETFNFNDocTypAssgdSelected.SetFilter("Storage Type Ex", '<>%1', BETFNFNDocTypAssgdSelected."Storage Type Ex"::URL);
            if Page.RunModal(0, BETFNFNDocTypAssgdSelected) = Action::LookupOK then begin
                TempBETFNFashionDocument.FindSet();
                repeat
                    // Validate required to set Storage Type Ex and Use for Factbox Scrolling based on selected attachment type.
#pragma warning disable PC0027
                    TempBETFNFashionDocument.Validate("Attachment Type", BETFNFNDocTypAssgdSelected."Attachment Type");
#pragma warning restore PC0027
                    TempBETFNFashionDocument.Modify(false);
                until TempBETFNFashionDocument.Next() = 0;
            end;
        end else
            exit;
    end;

    local procedure SetTempSelectionFilter(var TempBETFNFashionDocument: Record "BET FN Fashion Document" temporary)
    begin
        TempBETFNFashionDocument.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempBETFNFashionDocument);
    end;

    procedure SetTempRecord(var BETFNFashionDocument: Record "BET FN Fashion Document" temporary)
    begin
        Rec.Copy(BETFNFashionDocument, true);
    end;

    procedure GetTempRecord(var BETFNFashionDocument: Record "BET FN Fashion Document" temporary)
    begin
        BETFNFashionDocument.Copy(Rec, true);
    end;

    procedure SetStorageTypeFilter()
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        BETFNFNDocStgProviderEx: Enum "BET FN FN Doc Stg Provider Ex";
        StorageTypeFilter: Text[100];
    begin
        BETFNFashionDocumentMgt.GetStorageTypeFilter(StorageTypeFilter, BETFNFNDocStgProviderEx::URL, true);
        Rec.SetFilter("Storage Type Filter", StorageTypeFilter);
    end;

    procedure GetConfirmed(): Boolean
    begin
        exit(this.Confirmed);
    end;

    var
        Confirmed: Boolean;
}