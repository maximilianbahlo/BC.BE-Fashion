/// <summary>
/// 
/// Modules: [fashion-documents] [shipping-label]
/// </summary>
table 5232722 "BET FN Fashion Document"
{
    Caption = 'External Document';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Fashion Documents";
    DrillDownPageId = "BET FN Fashion Documents";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'No.';
            NotBlank = true;
            ToolTip = 'Specifies the entry no. of the external document.';
        }
        field(3; Description; Text[150])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this external document.';
        }
#pragma warning disable AL0432
        field(4; "Storage Type"; Enum "BET FN FN Doc Stg Provider")
        {
            Caption = 'Storage Type';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
#pragma warning restore AL0432
        field(29; "Storage Type Ex"; Enum "BET FN FN Doc Stg Provider Ex")
        {
            Caption = 'Storage Type';
            ToolTip = 'Specifies the value of the Storage Type field.';
        }

        field(5; "Storage Pointer"; Text[2048])
        {
            Caption = 'Storage Pointer';
            ToolTip = 'Specifies the storage pointer of the file.';
            trigger OnValidate()
            var
                StorageTypeEmptyErr: Label 'The attachment type cannot be empty.';
                StorageTypeErr: Label 'The storage type of this attachment type cannot be embedded.';
            begin
                if Rec."Attachment Type" = '' then
                    Error(StorageTypeEmptyErr);
                if Rec."Storage Type Ex" = Rec."Storage Type Ex"::"Database" then
                    Error(StorageTypeErr);
            end;
        }
        field(6; "File Name"; Text[150])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the file name of the picture.';
        }
        field(8; "Original File Name"; Text[150])
        {
            Caption = 'Original File Name';
            ToolTip = 'Specifies the original file name of the picture.';
        }
        field(9; "Read Only"; Boolean)
        {
            Caption = 'Read Only';
            ToolTip = 'Specifies if external document can be edited.';
        }
        field(10; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            Editable = false;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the source table of the external document.';
        }
        field(15; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour code where the external document is assigned to, e.g. a picture in a specific colour.';
            trigger OnLookup()
            var
                BETFNColour: Record "BET FN Colour";
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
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
                end else
                    if Page.RunModal(0, BETFNColour) = Action::LookupOK then
                        Validate("Colour Code", BETFNColour.Code);
            end;

            trigger OnValidate()
            var
                BETFNColour: Record "BET FN Colour";
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                Item: Record Item;
                ColourNotFoundErr: Label 'Colour %1 is not assigned to item %2.', Comment = '%1 %2';
                FieldMustNotBeSetErr: Label '%1 must not be set if you want to remove the colour code.', Comment = '%1';
            begin
                if "Colour Code" <> '' then
                    if "Source Table" = Database::Item then begin
                        BETFNColoursAssigned.Reset();
                        Item.GetBySystemId("Source SystemId");
                        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
                        BETFNColoursAssigned.SetRange("Colour Code", "Colour Code");
                        if BETFNColoursAssigned.IsEmpty() then
                            Error(ColourNotFoundErr, "Colour Code", Item."No.");
                    end else
                        BETFNColour.Get("Colour Code");

                if "Show in Colours Assigned" and ("Colour Code" = '') then
                    Error(FieldMustNotBeSetErr, FieldCaption("Show in Colours Assigned"));
            end;
        }
        field(16; "Output Sequence"; Integer)
        {
            Caption = 'Output Sequence';
            ToolTip = 'Specifies the output seqeuence of the picture, e.g. on reports.';
        }
        field(17; "Delete Not Allowed"; Boolean)
        {
            Caption = 'Delete Not Allowed';
        }
        field(18; "Default Picture"; Boolean)
        {
            Caption = 'Default Picture';
            ToolTip = 'Specifies if this picture is used as default picture, e.g. on item card.';
            trigger OnValidate()
            var
                BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
                BETFNFashionDocument: Record "BET FN Fashion Document";
                BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                MissingThumbnailErr: Label 'This external document has no thumbnail. Please activate the option to fetch a thumbnail in the external document setup.';
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1';
            begin
                if "Default Picture" then begin
                    // fetch thumbnail
                    if IsNullGuid(Rec.Media.MediaId()) then begin
                        Rec.TestField("Source Table");
                        Rec.TestField("Attachment Type");
                        BETFNFashionDocTypAssgd.Get(Rec."Source Table", Rec."Attachment Type");
                        if BETFNFashionDocTypAssgd."Create thumbnail" then
                            BETFNFashionDocumentMgt.CreateThumbnailEx(Rec)
                        else
                            Error(MissingThumbnailErr);
                    end;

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
                if "Default Picture" then
                    BETFNFashionDocumentMgt.UpdateMediaOnSourceTable(Rec);
            end;
        }
        field(19; "Attachment Type"; Code[10])
        {
            Caption = 'Attachment Type';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = field("Source Table"));
            ToolTip = 'Specifies the attachment type for the external document.';
            trigger OnValidate()
            var
                BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
                BETFNFashionDocTypAssgd2: Record "BET FN Fashion Doc Typ Assgd";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                EmbeddedFileExistsErr: Label 'The storage type of this attachment type is defined as external. It cannot be used because an embedded file exists.';
                FileuploadSupportBlobOnlyErr: Label 'The storage type of this attachment type is defined as embedded. It cannot be used because a storage pointer exists.';
            begin
                if (xRec."Attachment Type" <> Rec."Attachment Type") and ("Attachment Type" <> '') then begin
                    BETFNFashionDocTypAssgd2.Get(Rec."Source Table", Rec."Attachment Type");

                    // embedded cannot be used with a storage pointer
                    if (Rec."Storage Pointer" <> '') and (BETFNFashionDocTypAssgd2."Storage Type Ex" = BETFNFashionDocTypAssgd2."Storage Type Ex"::"Database") then
                        Error(FileuploadSupportBlobOnlyErr);

                    // external cannot be used with a mediaset
                    if (Rec.Media.Count > 0) and (BETFNFashionDocTypAssgd2."Storage Type Ex" <> BETFNFashionDocTypAssgd2."Storage Type Ex"::"Database") then
                        Error(EmbeddedFileExistsErr);

                    Rec."Storage Type Ex" := BETFNFashionDocTypAssgd2."Storage Type Ex";
                end;

                "Use for Factbox Scrolling" := false;
                if BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId()) then
                    if BETFNFashionDocTypAssgd.Get("Source Table", "Attachment Type") then
                        "Use for Factbox Scrolling" := BETFNFashionDocTypAssgd."Set Use for Factbox Scrolling";
            end;
        }
        field(20; "Attachment Type Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Attachment Type".Description where(Code = field("Attachment Type")));
            Caption = 'Attachment Type Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the attachment type description for the external document.';
        }
        field(25; "Show in Colours Assigned"; Boolean)
        {
            Caption = 'Show in Colours Assigned';
            ToolTip = 'Specifies if picture is used on assigned colours as default picture.';
            trigger OnValidate()
            var
                BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
                BETFNFashionDocument: Record "BET FN Fashion Document";
                BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                ChooseColourCodeErr: Label 'Please choose a Colour Code first.';
                OptionNotAllowedErr: Label 'The option ''%1'' is only allowed for pictures', Comment = '%1: Show in Colours Assigned';
            begin
                // Colours assigned must be used with media fields
                BETFNFashionDocSrcTabs.Get("Source Table");
                BETFNFashionDocSrcTabs.TestField("Use Media on Source Table", true);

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
            Caption = 'Use for Scrolling';
            InitValue = false;
            ToolTip = 'Specifies is picture is used for scrolling from a factbox, e.g. on the item card.';
            trigger OnValidate()
            var
                BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                OnlyAllowedForTypeErr: Label 'The option ''%1'' is only allowed for pictures of type *.jpg and *.png.', Comment = '%1: Use for Factbox Scrolling';
            begin
                if "Use for Factbox Scrolling" then
                    if (not IsNullGuid(Rec.Media.MediaId())) and (not BETFNTenantMediaMgt.IsPicture(Rec.Media.MediaId())) then ///
                        Error(OnlyAllowedForTypeErr, FieldCaption("Use for Factbox Scrolling"));
            end;
        }
        field(27; Media; MediaSet)
        {
            Caption = 'Media';
            ToolTip = 'Specifies the media preview.';
        }
        field(28; "Source SystemId"; Guid)
        {
            Caption = 'Source SystemId';
            ToolTip = 'Specifies the source systemid of the source table record.';
        }
        #region [shipping-label]
        field(5079200; "Tracking-ID"; Text[30])
        {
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
        key(Key4; "Source Table", "Source SystemId")
        {
        }
        key(Key5; "Source Table", "Source SystemId", "Default Picture", "Show in Colours Assigned", "Output Sequence")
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
        if (Rec."Storage Type Ex" in [Rec."Storage Type Ex"::URL, Rec."Storage Type Ex"::"Azure Blob Storage"]) and
            (xRec."Storage Pointer" <> Rec."Storage Pointer") and (Rec."Storage Pointer" <> '') then
            BETFNFashionDocumentMgt.CreateThumbnailEx(Rec);
    end;

    trigger OnInsert()
    begin
        Rec.TestField("Source Table");
        Rec.TestField("Source SystemId");
    end;
}