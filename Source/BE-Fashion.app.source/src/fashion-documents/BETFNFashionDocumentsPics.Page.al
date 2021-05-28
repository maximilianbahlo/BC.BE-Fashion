#if ONPREM
/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5079201 "BET FN Fashion Documents Pics"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Fashion Documents Pictures';
    DataCaptionExpression = Caption();
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    PromotedActionCategories = 'New,Process,Report,Attachment';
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
                    Visible = ShowColour_G;
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Storage Type.';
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
            action(EditFashionDocuments)
            {
                ApplicationArea = All;
                Image = Edit;
                Caption = 'Edit Fashion Documents';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                ToolTip = 'Edit Fashion Documents for this item, e.g. set a new default picture.';

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ColoursAssigned_LT: Record "BET FN Colours Assigned";
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    if Rec."Source Table" = 0 then
                        exit;

                    case Rec."Source Table" of
                        Database::Item:
                            begin
                                Item_LT.Get(Rec."Source Field 1");
                                RecRef_LRR.GetTable(Item_LT);
                            end;
                        Database::"BET FN Colours Assigned":
                            begin
                                if not ColoursAssigned_LT.Get(Rec."Source Field 1", Rec."Source Field 2") then
                                    exit;
                                RecRef_LRR.GetTable(ColoursAssigned_LT);
                            end;
                    end;
                    FashionDocumentMgt_LC.EditFashionDocuments(RecRef_LRR);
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
        SourceArray_G: array[4, 3] of Text;
        TableCaption_G: Text;
        Caption_G: Text;
        IsExternal_G: Boolean;
        ShowColour_G: Boolean;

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

    procedure SetShowColour(ShowColour_P: Boolean)
    begin
        ShowColour_G := ShowColour_P
    end;
}
#endif