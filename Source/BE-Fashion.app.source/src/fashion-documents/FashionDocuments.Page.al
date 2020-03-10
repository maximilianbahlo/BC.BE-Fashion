page 5138707 "Fashion Documents"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV SF 19.02.16 Mehrfachauswahl Dateien
    // BEDAV DAN 08.11.16 Neue Funktion zum Aufnehmen von Bildern
    // beterna DAN 18.05.17 #896 Anpassungen FN-Dokumentverwaltung
    // beterna KWE 12.06.18 FileUploadArea FactBox hinzugefügt
    // beterna CLI 06.12.18 - Globale Variable CameraProvider Version angepasst (13.0.0.0)
    //                      - Lokale Variable CameraOptions in Fkt. TakePicture Version angepasst (13.0.0.0)
    // beterna KWE 04.04.19 - CameraInteraction auf P1910 umgestellt
    // beterna KWE 23.04.19 - Code-Isolierung: FileUploadArea Factbox entfernt
    //                                         Import und Export von Dateien umgestellt

    AutoSplitKey = true;
    Caption = 'Fashion Documents';
    DataCaptionExpression = Caption();
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    PromotedActionCategories = 'New,Process,Report,Attachment';
    SourceTable = "Fashion Document";

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Attachment Type"; "Attachment Type")
                {
                    Visible = HasDocType_G;

                    trigger OnValidate()
                    begin
                        AttachmentTypeOnAfterValidate();
                    end;
                }
                field("Attachment Type Description"; "Attachment Type Description")
                {
                    Visible = HasDocType_G;
                }
                field("Show on Card"; "Show on Card")
                {
                }
                field("Use for Scrolling"; "Use for Scrolling")
                {
                }
                field(Description; Description)
                {
                }
                field("Colour Code"; "Colour Code")
                {
                    Visible = ShowColour_G;
                }
                field("Show in Colours Assigned"; "Show in Colours Assigned")
                {
                    Visible = ShowColour_G;
                }
                field("Output Sequence"; "Output Sequence")
                {
                    Visible = ShowOutputSequence_G;
                }
                field("Storage Type"; "Storage Type")
                {
                    Editable = false;
                }
                field("Storage Pointer"; "Storage Pointer")
                {
                    Editable = IsHyperlink_G;
                }
                field("File Name"; "File Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Read Only"; "Read Only")
                {
                    Editable = false;
                    Visible = false;
                }
                field("File Extension"; "File Extension")
                {
                    Editable = false;
                }
                field("Original File Name"; "Original File Name")
                {
                    Editable = false;
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Source Table"; "Source Table")
                {
                }
                field("Source Field 1"; "Source Field 1")
                {
                    CaptionClass = SourceArray_G[1] [2];
                    Visible = Source1Visible_G;
                }
                field("Source Field 2"; "Source Field 2")
                {
                    CaptionClass = SourceArray_G[2] [2];
                    Visible = Source2Visible_G;
                }
                field("Source Field 3"; "Source Field 3")
                {
                    CaptionClass = SourceArray_G[3] [2];
                    Visible = Source3Visible_G;
                }
                field("Source Field 4"; "Source Field 4")
                {
                    CaptionClass = SourceArray_G[4] [2];
                    Visible = Source4Visible_G;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
                field("Last Time Modified"; "Last Time Modified")
                {
                }
                field("Last User Modified"; "Last User Modified")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "Attachment Preview Part")
            {
                SubPageLink = "Entry No." = FIELD("Entry No.");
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
        area(processing)
        {
            group("&Attachment")
            {
                Caption = '&Attachment';
                action(TakePicture)
                {
                    ApplicationArea = All;
                    Caption = 'Take';
                    Image = Camera;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Activate the camera on the device.';

                    trigger OnAction()
                    var
                        CameraInteraction_LP: Page "Camera Interaction";
                        InStream_L: InStream;
                        OutStream_L: OutStream;
                    begin
                        CameraInteraction_LP.AllowEdit(true);
                        CameraInteraction_LP.Quality(100);
                        CameraInteraction_LP.EncodingType('PNG');

                        CameraInteraction_LP.RunModal();

                        if CameraInteraction_LP.GetPicture(InStream_L) then begin
                            Attachment.CreateOutStream(OutStream_L);
                            CopyStream(OutStream_L, InStream_L);
                        end;
                    end;
                }
                action("Import File")
                {
                    Caption = 'Import File';
                    Ellipsis = true;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    begin
                        FashionDocumentMgt_LC.ImportNewFileWithSourceArray(SourceArray_G, TableNo_G, '');
                        CurrPage.Update();
                    end;
                }
                action("Import From Local Path")
                {
                    Caption = 'Import From Local Path';
                    Ellipsis = true;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        UserSetup_LT: Record "User Setup";
                        Photos_LP: Page Photos;
                        ItemNo_L: Code[20];
                        VendItemNo_L: Code[35];
                    begin
                        ItemNo_L := "Source Field 1";
                        VendItemNo_L := 'Test';
                        Photos_LP.ParamTrans(ItemNo_L, VendItemNo_L, '', true);
                        UserSetup_LT.Get(UserId());
                        if UserSetup_LT."Photo Camera Path" <> '' then
                            Photos_LP.ParamTransFNDoc(TableNo_G, SourceArray_G[1] [3], SourceArray_G[2] [3], SourceArray_G[3] [3], SourceArray_G[4] [3], true)
                        else
                            Photos_LP.ParamTransFNDoc(TableNo_G, SourceArray_G[1] [3], SourceArray_G[2] [3], SourceArray_G[3] [3], SourceArray_G[4] [3], false);
                        Photos_LP.RunModal();
                    end;
                }
                action("E&xport")
                {
                    Caption = 'E&xport';
                    Ellipsis = true;
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ShortCutKey = 'Shift+Ctrl+L';
                    Visible = true;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    begin
                        if "Storage Type" = "Storage Type"::Embedded then begin
                            CalcFields(Attachment);
                            if Attachment.HasValue() then
                                FashionDocumentMgt_LC.ExportDocumentToClientFile(Rec);
                        end;
                    end;
                }
                action(Remove)
                {
                    Caption = 'Remove';
                    Ellipsis = true;
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    begin
                        FashionDocumentMgt_LC.RemoveDocument(Rec, true);
                    end;
                }
                action("Neue Zeile für Hyperlink erstellen")
                {
                    Caption = 'Neue Zeile für Hyperlink erstellen';

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    begin
                        FashionDocumentMgt_LC.CreateNewDocWithSourceArrayForHyperlink(SourceArray_G, TableNo_G, '');
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsHyperlink_G := "Storage Type" = "Storage Type"::Hyperlink;
    end;

    trigger OnInit()
    begin
        CurrPage.LookupMode(true);
    end;

    var
        HasDocType_G: Boolean;
        Source1Visible_G: Boolean;
        Source2Visible_G: Boolean;
        Source3Visible_G: Boolean;
        Source4Visible_G: Boolean;
        SourceArray_G: array[4, 3] of Text;
        OptionValueCaption_G: array[4] of Text;
        TableNo_G: Integer;
        TableCaption_G: Text;
        ShowColour_G: Boolean;
        ShowOutputSequence_G: Boolean;
        Caption_G: Text;
        IsHyperlink_G: Boolean;

    local procedure Caption(): Text
    begin
        Clear(Caption_G);

        if TableCaption_G <> '' then
            Caption_G := TableCaption_G + ': ';

        if "Source Field 1" <> '' then
            Caption_G := Caption_G + SourceArray_G[1] [2] + ': ' + SourceArray_G[1] [3] + ', ';

        if "Source Field 2" <> '' then
            Caption_G := Caption_G + SourceArray_G[2] [2] + ': ' + SourceArray_G[2] [3] + ', ';

        if "Source Field 3" <> '' then
            Caption_G := Caption_G + SourceArray_G[3] [2] + ': ' + SourceArray_G[3] [3] + ', ';

        if "Source Field 4" <> '' then
            Caption_G := Caption_G + SourceArray_G[4] [2] + ': ' + SourceArray_G[4] [3];

        Caption_G := DelChr(Caption_G, '>', ', ');

        exit(Caption_G);
    end;

    local procedure AttachmentTypeOnAfterValidate()
    begin
        CalcFields("Attachment Type Description");
    end;

    [Scope('OnPrem')]
    procedure ManageColumns(RecRef_PRR: RecordRef)
    var
        FashionDocTypesAssigned_LT: Record "Fashion Doc. Types Assigned";
        FashionDocumentSourceTables_LT: Record "Fashion Document Source Tables";
    begin
        FashionDocTypesAssigned_LT.Reset();
        FashionDocTypesAssigned_LT.SetRange("Source Table", RecRef_PRR.Number());
        HasDocType_G := not FashionDocTypesAssigned_LT.IsEmpty();

        FashionDocumentSourceTables_LT.Get(RecRef_PRR.Number());
        ShowColour_G := FashionDocumentSourceTables_LT."Show Colour Code";
        ShowOutputSequence_G := FashionDocumentSourceTables_LT."Show Output Sequence";
    end;

    [Scope('OnPrem')]
    procedure EditFashionDocuments(RecRef_PRR: RecordRef)
    var
        Object_GT: Record "NAV App Object Metadata";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        i: Integer;
    begin
        FashionDocumentMgt_LC.FillFashionDocumentsArray(RecRef_PRR, SourceArray_G, OptionValueCaption_G);

        TableNo_G := RecRef_PRR.Number();
        Object_GT.SetRange("Object Type", 1);
        Object_GT.SetRange("Object ID", RecRef_PRR.Number());
        TableCaption_G := Object_GT."Object Name";

        SetRange("Source Table", TableNo_G);
        for i := 1 to ArrayLen(SourceArray_G) do
            case i of
                1:
                    SetRange("Source Field 1", SourceArray_G[i] [3]);
                2:
                    SetRange("Source Field 2", SourceArray_G[i] [3]);
                3:
                    SetRange("Source Field 3", SourceArray_G[i] [3]);
                4:
                    SetRange("Source Field 4", SourceArray_G[i] [3]);
            end;

        //Todo Prüfen, ob die Felder auf der Tabelle notwendig sind
        //SetSource(SourceArray_G,TableNo_G);
        SetVisibility();
    end;

    [Scope('OnPrem')]
    procedure SetVisibility()
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArray_G) do
            case i of
                1:
                    Source1Visible_G := SourceArray_G[i, 3] <> '';
                2:
                    Source2Visible_G := SourceArray_G[i, 3] <> '';
                3:
                    Source3Visible_G := SourceArray_G[i, 3] <> '';
                4:
                    Source4Visible_G := SourceArray_G[i, 3] <> '';
            end;
    end;
}

