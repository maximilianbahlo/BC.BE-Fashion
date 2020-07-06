table 5232545 "Purchase Header Extended"
{
    // beterna USC 28.04.2017 Objekt angelegt (#901)
    // beterna FD 23.05.17  - Felder aus T38 ausgelagert
    // beterna DAN 16.10.17 - Absicherung, wenn Validate Vendor vor Insert

    Caption = 'Purchase Header Extended';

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
        field(5407711; "Agency Name"; Text[100])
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
        field(5407713; "Agency Address"; Text[100])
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
        field(5407720; "Factory Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory Name';
            Description = 'FN beterna FD 23.05.17';
        }
    }

    keys
    {
        key(Key1; "Document Type", "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure InsertPurchHeaderExtFromPurchHeader(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeaderExtended_LT: Record "Purchase Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        PurchaseHeaderExtended_LT.Init();
        PurchaseHeaderExtended_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseHeaderExtended_LT."No." := PurchaseHeader_PT."No.";
        PurchaseHeaderExtended_LT.Insert();

        // beterna DAN 16.10.17
        if PurchaseHeader_PT."Agency No." <> '' then
            PurchaseHeader_PT.Validate("Agency No.");
        if PurchaseHeader_PT."Factory No." <> '' then
            PurchaseHeader_PT.Validate("Factory No.");
        // ..beterna DAN 16.10.17
    end;

    [Scope('OnPrem')]
    procedure DeletePurchHeaderExtFromPurchHeader(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeaderExtended_LT: Record "Purchase Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        if PurchaseHeaderExtended_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.") then
            PurchaseHeaderExtended_LT.Delete();
    end;
}

