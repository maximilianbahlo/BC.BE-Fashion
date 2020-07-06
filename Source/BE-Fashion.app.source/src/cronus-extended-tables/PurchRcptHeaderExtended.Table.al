table 5232546 "Purch. Rcpt. Header Extended"
{
    // beterna USC 27.04.2017 Objekt angelegt (#901)
    // beterna FD 23.05.17  - Felder aus T120 ausgelagert

    Caption = 'Purch. Rcpt. Header Extended';

    fields
    {
        field(3; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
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
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure InsertPurchRcptHeaderExtFromPurchRcptHeader(PurchRcptHeader_PT: Record "Purch. Rcpt. Header")
    var
        PurchRcptHeaderExtended_LT: Record "Purch. Rcpt. Header Extended";
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        // beterna USC 28.04.2017 (#901)
        PurchRcptHeaderExtended_LT.Init();
        PurchRcptHeaderExtended_LT."No." := PurchRcptHeader_PT."No.";
        PurchRcptHeaderExtended_LT.Insert();

        VendorTypeMgt_LC.FromPurchHeaderExt2PurchRcptHeaderExt(PurchRcptHeaderExtended_LT, PurchRcptHeader_PT);  // beterna FD 23.05.17
        PurchRcptHeaderExtended_LT.Modify();                                                                      // beterna FD 23.05.17
    end;

    [Scope('OnPrem')]
    procedure DeletePurchRcptHeaderExtFromPurchRcptHeader(PurchRcptHeader_PT: Record "Purch. Rcpt. Header")
    var
        PurchRcptHeaderExtended_LT: Record "Purch. Rcpt. Header Extended";
    begin
        // beterna USC 28.04.2017 (#901)
        if PurchRcptHeaderExtended_LT.Get(PurchRcptHeader_PT."No.") then
            PurchRcptHeaderExtended_LT.Delete();
    end;
}

