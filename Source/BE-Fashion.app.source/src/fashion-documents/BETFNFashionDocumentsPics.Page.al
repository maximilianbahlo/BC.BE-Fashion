/// <summary>
/// This page lists fashion document pictures.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079201 "BET FN Fashion Documents Pics"
{

    AutoSplitKey = true;
    Caption = 'External Documents Pictures';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Fashion Document";
    ShowFilter = false;
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type.';
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type Description.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Visible = ColourVisible;
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Storage Type.';
                    Editable = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by field Storage Type Ex';
                    ObsoleteTag = '20.4';
                }
                field("Storage Type Ex"; Rec."Storage Type Ex")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Storage Type field.';
                    Editable = false;
                    Visible = false;
                }
                field("Storage Pointer"; Rec."Storage Pointer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Storage Pointer.';
                    Editable = false;
                    Visible = true;
                }
                field("Original File Name"; Rec."Original File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original File Name.';
                    Editable = false;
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
            action(EditFashionDocuments)
            {
                ApplicationArea = All;
                Image = Edit;
                Caption = 'Edit External Documents';
                ToolTip = 'Edit External Documents for this item, e.g. set a new default picture.';

                trigger OnAction()
                var
                    Item: Record Item;
                    BETFNColoursAssigned: Record "BET FN Colours Assigned";
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecRef: RecordRef;
                begin
                    if Rec."Source Table" = 0 then
                        exit;

                    case Rec."Source Table" of
                        Database::Item:
                            begin
                                Item.GetBySystemId(Rec."Source SystemId");
                                RecRef.GetTable(Item);
                            end;
                        Database::"BET FN Colours Assigned":
                            begin
                                if not BETFNColoursAssigned.GetBySystemId(Rec."Source SystemId") then
                                    exit;
                                RecRef.GetTable(BETFNColoursAssigned);
                            end;
                    end;
                    BETFNFashionDocumentMgt.EditDocuments(RecRef);
                end;
            }
            action(Open)
            {
                ApplicationArea = All;
                Caption = 'Open';
                Ellipsis = true;
                Image = Export;
                ShortCutKey = 'Shift+Ctrl+L';
                ToolTip = 'Open file.';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by action Open Ex';
                ObsoleteTag = '20.4';

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                begin
                    BETFNFashionDocumentMgt.OpenFile(Rec);
                end;
            }
            action("Open Ex")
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

        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref(Open_Promoted; Open)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by action Open Ex';
                    ObsoleteTag = '20.4';
                }
                actionref("Open Ex_Promoted"; "Open Ex")
                {
                }
                actionref(EditFashionDocuments_Promoted; EditFashionDocuments)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Attachment', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnInit()
    begin
        CurrPage.LookupMode(true);
    end;

    trigger OnOpenPage()
    begin
        if Format(SourceRef) <> '' then begin
            SourceRefInitialized := true;
            CurrPage.Caption(SourceRef.Caption() + ' - ' + Format(SourceRef.KeyIndex(1).FieldIndex(1).Value()));
        end;
        CurrPage."BET FN Fashion Doc Prevw Part".Page.SetNoOfAssignedDocumentsVisibility(true);
    end;

    var
        SourceRef: RecordRef;
        SourceRefInitialized: Boolean;
        ColourVisible: Boolean;

    procedure SetShowColour(ShowColour: Boolean)
    begin
        ColourVisible := ShowColour;
    end;

    /// <summary>
    /// Sets the reference to the source table.
    /// </summary>
    /// <param name="SourceRef">The RecordRef of the source table.</param>
    procedure SetSourceRef(Source: RecordRef)
    begin
        SourceRef := Source;
    end;
}