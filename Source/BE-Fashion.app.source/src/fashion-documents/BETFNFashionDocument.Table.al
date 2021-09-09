/// <summary>
/// 
/// Modules: [fashion-documents] [shipping-label]
/// </summary>
table 5232722 "BET FN Fashion Document"
{
    Caption = 'External Document';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
            Caption = 'No.';
            NotBlank = true;
        }
        field(3; Description; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Storage Type"; Enum "BET FN FN Doc Stg Provider")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';
        }
        field(5; "Storage Pointer"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Pointer';

            trigger OnValidate()
            var
                BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                FileManagement: Codeunit "File Management";
                FileNameErr: Label '%1 is not a valide file name.', Comment = '%1 = file name';
                StorageTypeEmptyErr: Label 'The attachment type cannot be empty.';
                StorageTypeErr: Label 'The storage type of this attachment type cannot be embedded.';
            begin
                if Rec."Attachment Type" = '' then
                    Error(StorageTypeEmptyErr);
                if Rec."Storage Type" = Rec."Storage Type"::"Database" then
                    Error(StorageTypeErr);

#if ONPREM
                if Rec."Storage Type" = Rec."Storage Type"::"Local Network Share" then begin
                    if (xRec."Storage Pointer" <> Rec."Storage Pointer") and (Rec."Storage Pointer" <> '') then begin
                        if not FileManagement.IsValidFileName(Rec."Storage Pointer") then
                            Error(FileNameErr);
                    end;
                end;
#endif
            end;
        }
        field(6; "File Name"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(8; "Original File Name"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Original File Name';
        }
        field(9; "Read Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Read Only';
        }
        field(10; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            Editable = false;
            TableRelation = AllObj."Object ID" WHERE("Object Type" = const(Table));
        }
        field(11; "Source Field 1"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(12; "Source Field 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 2';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(13; "Source Field 3"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 3';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(14; "Source Field 4"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 4';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(15; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';

            trigger OnLookup()
            var
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                BETFNColour: Record "BET FN Colour";
                Item: Record Item;
            begin
                if "Source Table" = Database::Item then begin
                    BETFNColoursAssigned.Reset();
                    BETFNColoursAssigned.FilterGroup(2);
                    Item.GetBySystemId("Source SystemId");
                    BETFNColoursAssigned.SetRange("Item No.", Item."No.");
                    BETFNColoursAssigned.FilterGroup(0);
                    if Page.RunModal(0, BETFNColoursAssigned) = Action::LookupOK then
                        Validate("Colour Code", BETFNColoursAssigned."Colour Code");
                end else begin
                    if Page.RunModal(0, BETFNColour) = Action::LookupOK then
                        Validate("Colour Code", BETFNColour.Code);
                end;
            end;

            trigger OnValidate()
            var
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                BETFNColour: Record "BET FN Colour";
                Item: Record Item;
                FieldMustNotBeSetErr: Label '%1 must not be set if you want to remove the colour code.', Comment = '%1';
                ColourNotFoundErr: Label 'Colour %1 is not assigned to item %2.', Comment = '%1 %2';
            begin
                if "Colour Code" <> '' then begin
                    if "Source Table" = Database::Item then begin
                        BETFNColoursAssigned.Reset();
                        Item.GetBySystemId("Source SystemId");
                        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
                        BETFNColoursAssigned.SetRange("Colour Code", "Colour Code");
                        if BETFNColoursAssigned.IsEmpty() then
                            Error(ColourNotFoundErr, "Colour Code", Item."No.");
                    end else begin
                        BETFNColour.Get("Colour Code");
                    end;
                end;

                if "Show in Colours Assigned" and ("Colour Code" = '') then
                    Error(FieldMustNotBeSetErr, FieldCaption("Show in Colours Assigned"));
            end;
        }
        field(16; "Output Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Output Sequence';
        }
        field(17; "Delete Not Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Not Allowed';
        }
        field(18; "Default Picture"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Picture';

            trigger OnValidate()
            var
                BETFNFashionDocument: Record "BET FN Fashion Document";
                BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
                MissingThumbnailErr: Label 'This external document hast no thumbnail. Please activate the option to fetch a thumbnail in the external document setup.';
            begin
                if "Default Picture" then begin
                    if IsNullGuid(Rec.Media.MediaId()) then
                        Error(MissingThumbnailErr);

                    if not BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId()) then
                        Error(OptionNotAllowedErr, FieldCaption("Default Picture"));
                end;

                // Picture on Item card must always be used for scroling
                "Use for Factbox Scrolling" := true;

                // Reset "Show in Item Card" for all other pictures
                if "Default Picture" then begin
                    BETFNFashionDocument.Reset();
                    BETFNFashionDocument.SetCurrentKey("Source SystemId");
                    BETFNFashionDocument.SetFilter("Entry No.", '<>%1', "Entry No.");
                    BETFNFashionDocument.SetRange("Source Table", "Source Table");
                    BETFNFashionDocument.SetRange("Source SystemId", "Source SystemId");
                    BETFNFashionDocument.SetRange("Default Picture", true);
                    BETFNFashionDocument.LockTable();
                    if not BETFNFashionDocument.IsEmpty() then
                        BETFNFashionDocument.ModifyAll("Default Picture", false);
                end;

                // Update media field on source table
                BETFNFashionDocumentMgt.UpdateMediaOnSourceTable(Rec);
            end;
        }
        field(19; "Attachment Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" WHERE("Source Table" = FIELD("Source Table"));

            trigger OnValidate()
            var
                BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
                BETFNFashionDocTypAssgd2: Record "BET FN Fashion Doc Typ Assgd";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                FileuploadSupportBlobOnlyErr: Label 'The storage type of this attachment type is defined as embedded. It cannot be used because a storage pointer exists.';
                EmbeddedFileExistsErr: Label 'The storage type of this attachment type is defined as external. It cannot be used because an embedded file exists.';
            begin
                if (xRec."Attachment Type" <> Rec."Attachment Type") and ("Attachment Type" <> '') then begin
                    BETFNFashionDocTypAssgd2.Get(Rec."Source Table", Rec."Attachment Type");

                    // embedded cannot be used with a storage pointer
                    if (Rec."Storage Pointer" <> '') and (BETFNFashionDocTypAssgd2."Storage Type" = BETFNFashionDocTypAssgd2."Storage Type"::"Database") then
                        Error(FileuploadSupportBlobOnlyErr);

                    // external cannot be used with a mediaset
                    if (Rec.Media.Count > 0) and (BETFNFashionDocTypAssgd2."Storage Type" <> BETFNFashionDocTypAssgd2."Storage Type"::"Database") then
                        Error(EmbeddedFileExistsErr);

                    Rec."Storage Type" := BETFNFashionDocTypAssgd2."Storage Type";
                end;

                "Use for Factbox Scrolling" := false;
                if BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId()) then
                    if BETFNFashionDocTypAssgd.Get("Source Table", "Attachment Type") then
                        "Use for Factbox Scrolling" := BETFNFashionDocTypAssgd."Set Use for Factbox Scrolling";
            end;
        }
        field(20; "Attachment Type Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
            Caption = 'Attachment Type Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Preview Picture"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(25; "Show in Colours Assigned"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show in Colours Assigned';

            trigger OnValidate()
            var
                BETFNFashionDocument: Record "BET FN Fashion Document";
                BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
                BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
                ChooseColourCodeErr: Label 'Please choose a Colour Code first.';
            begin
                // Colours assigned must be used with media fields
                BETFNFashionDocSrcTabs.Get("Source Table");
                BETFNFashionDocSrcTabs.Testfield("Use Media on Source Table", true);

                if "Show in Colours Assigned" then begin
                    if not BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId()) then
                        Error(OptionNotAllowedErr, FieldCaption("Show in Colours Assigned"));

                    if "Colour Code" = '' then
                        Error(ChooseColourCodeErr);

                    BETFNFashionDocument.Reset();
                    BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId");
                    BETFNFashionDocument.SetFilter("Entry No.", '<>%1', "Entry No.");
                    BETFNFashionDocument.SetRange("Source Table", "Source Table");
                    BETFNFashionDocument.SetRange("Source SystemId", "Source SystemId");
                    BETFNFashionDocument.SetRange("Colour Code", "Colour Code");
                    BETFNFashionDocument.SetRange("Show in Colours Assigned", true);
                    BETFNFashionDocument.LockTable();
                    if not BETFNFashionDocument.IsEmpty() then
                        BETFNFashionDocument.ModifyAll("Show in Colours Assigned", false);

                    // Update media field on colours assigned table with picture from this fashion document
                    BETFNFashionDocumentMgt.UpdateMediaOnColoursAssignedFromItem(Rec);
                end else
                    // Delete media field on colours assigned table
                    BETFNFashionDocumentMgt.DeleteMediaOnColoursAssigned(Rec);
            end;
        }
        field(26; "Use for Factbox Scrolling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use for Scrolling';
            InitValue = false;

            trigger OnValidate()
            var
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                OnlyAllowedForTypeErr: Label 'The option ''%1'' is only allowed for pictures of type *.jpg and *.png.', Comment = '%1';
            begin
                if "Use for Factbox Scrolling" then
                    if (not IsNullGuid(Rec.Media.MediaId())) and (not BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId())) then ///
                        Error(OnlyAllowedForTypeErr, FieldCaption("Use for Factbox Scrolling"));
            end;
        }
        field(27; Media; MediaSet)
        {
            DataClassification = CustomerContent;
            Caption = 'Media';
        }
        field(28; "Source SystemId"; Guid)
        {
            Caption = 'Source SystemId';
            DataClassification = CustomerContent;
        }
        #region [shipping-label]
        field(5032700; "Tracking-ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking-ID';
        }
        #endregion [shipping-label]
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table")
        {
        }
        key(Key3; "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table", "Default Picture", "Show in Colours Assigned", "Output Sequence")
        {
        }
        key(Key4; "Source Table", "Source SystemId")
        {

        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Media, "Attachment Type", Description, "Colour Code")
        {

        }
    }

    trigger OnDelete()
    begin
        Rec.TestField("Delete Not Allowed", false);
    end;

    trigger OnModify()
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
    begin
        if (xRec."Storage Pointer" <> Rec."Storage Pointer") and ("Storage Pointer" <> '') then
            BETFNFashionDocumentMgt.CreateThumbnail(Rec);
    end;

    trigger OnInsert()
    begin
        Rec.TestField("Source Table");
        Rec.TestField("Source SystemId");
    end;
}