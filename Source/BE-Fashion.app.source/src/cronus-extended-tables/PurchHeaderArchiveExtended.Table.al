table 5232549 "Purch. Header Archive Extended"
{
    // beterna USC 28.04.2017 Objekt angelegt (#901)
    // beterna FD 23.05.17  - Felder aus T5109 ausgelagert

    Caption = 'Purchase Header Archive Extended';

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Editable = false;
        }
        field(3; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(5047; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
            Editable = false;
        }
        field(5048; "Doc. No. Occurrence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Doc. No. Occurrence';
            Editable = false;
        }
        field(5407711; "Agency Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407712; "Agency Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Name 2';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407713; "Agency Address"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407714; "Agency Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Address 2';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407715; "Agency City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency City';
            Description = 'FN beterna FD 23.05.17';
            TableRelation = IF ("Agency Country/Region Code" = CONST('')) "Post Code".City
            ELSE
            IF ("Agency Country/Region Code" = FILTER(<> '')) "Post Code".City WHERE("Country/Region Code" = FIELD("Agency Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407716; "Agency Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency Post Code';
            Description = 'FN beterna FD 23.05.17';
            TableRelation = IF ("Agency Country/Region Code" = CONST('')) "Post Code"
            ELSE
            IF ("Agency Country/Region Code" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("Agency Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407717; "Agency County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency County';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407718; "Agency Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Agentur Länder-/Regionscode';
            Description = 'FN beterna FD 23.05.17';
        }
        field(5407720; "Factory Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Name';
            Description = 'FN beterna FD 23.05.17';
        }
    }

    keys
    {
        key(Key1; "Document Type", "No.", "Doc. No. Occurrence", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure InsertPurchHeaderArchExtFromPurchHeaderArch(PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchaseHdrArchiveExtended_LT: Record "Purch. Header Archive Extended";
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        // beterna USC 28.04.2017 (#901)
        PurchaseHdrArchiveExtended_LT.Init();
        PurchaseHdrArchiveExtended_LT."Document Type" := PurchaseHeaderArchive_PT."Document Type";
        PurchaseHdrArchiveExtended_LT."No." := PurchaseHeaderArchive_PT."No.";
        PurchaseHdrArchiveExtended_LT."Doc. No. Occurrence" := PurchaseHeaderArchive_PT."Doc. No. Occurrence";
        PurchaseHdrArchiveExtended_LT."Version No." := PurchaseHeaderArchive_PT."Version No.";
        PurchaseHdrArchiveExtended_LT.Insert();

        VendorTypeMgt_LC.FromPurchHeaderExt2PurchHeaderArchiveExt(PurchaseHdrArchiveExtended_LT, PurchaseHeaderArchive_PT);  // beterna FD 23.05.17
        PurchaseHdrArchiveExtended_LT.Modify();
    end;

    [Scope('OnPrem')]
    procedure DeletePurchHeaderArchExtFromPurchHeaderArch(PurchaseHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchaseHdrArchiveExtended_LT: Record "Purch. Header Archive Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        if PurchaseHdrArchiveExtended_LT.Get(PurchaseHeaderArchive_PT."Document Type",
                                             PurchaseHeaderArchive_PT."No.",
                                             PurchaseHeaderArchive_PT."Doc. No. Occurrence",
                                             PurchaseHeaderArchive_PT."Version No.")
        then
            PurchaseHdrArchiveExtended_LT.Delete();
    end;
}

