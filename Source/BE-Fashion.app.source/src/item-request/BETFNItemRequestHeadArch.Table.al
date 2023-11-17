
table 5079289 "BET FN Item Request Head Arch"
{
    Caption = 'Item Request Archive';
    DataCaptionFields = "No.", Name, "Version No.";
    DrillDownPageId = "BET FN Item Request Archives";
    LookupPageId = "BET FN Item Request Archives";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = "Warehouse Employee"."Location Code";
        }
        field(5; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "Posting No. Series"; Code[20])
        {
            Caption = 'Posting No. Series';
            TableRelation = "No. Series";
        }
        field(8; Status; Enum "BET FN Item Request Status")
        {
            Caption = 'Status';
            Editable = false;
        }
        field(9; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Item Request Line Arch"."Quantity Received" where("Document No." = field("No.")));
        }
        field(10; "Contact informed"; Boolean)
        {
            Caption = 'Contact informed';
        }
        field(12; Canceled; Boolean)
        {
            Caption = 'Canceled';
        }
        field(13; "First Name"; Text[30])
        {
            Caption = 'First Name';
        }
        field(14; "Middle Name"; Text[30])
        {
            Caption = 'Middle Name';
        }
        field(15; Surname; Text[30])
        {
            Caption = 'Surname';
        }
        field(16; "Job Title"; Text[30])
        {
            Caption = 'Job Title';
        }
        field(17; "Is New Contact"; Boolean)
        {
            Caption = 'Is New Contact';
        }
        field(18; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
        }
        field(20; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact where(Type = const(Person));
        }
        field(24; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(25; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(26; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(27; "Address 2"; Text[100])
        {
            Caption = 'Address 2';
        }
        field(28; City; Text[30])
        {
            Caption = 'City';
            TableRelation = "Post Code".City;
            ValidateTableRelation = false;
        }
        field(29; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(30; County; Text[30])
        {
            Caption = 'County';
        }
        field(31; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(40; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(41; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(50; "Line Amount (LCY)"; Decimal)
        {
            CalcFormula = sum("BET FN Item Request Line Arch"."Line Amount" where("Document No." = field("No."),
                                                                                    "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                                                                    "Version No." = field("Version No.")));
            Caption = 'Line Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(71; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(200; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(201; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(202; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
        }
        field(203; "Version No."; Integer)
        {
            Caption = 'Version No.';
            DataClassification = SystemMetadata;
        }
        field(204; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
            DataClassification = SystemMetadata;
        }
        field(300; "No. of Archived Versions"; Integer)
        {
            CalcFormula = max("BET FN Item Request Head Arch"."Version No." where("No." = field("No."),
                                                                            "Doc. No. Occurrence" = field("Doc. No. Occurrence")));
            Caption = 'No. of Archived Versions';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.", "Doc. No. Occurrence", "Version No.")
        {
            Clustered = true;
        }
    }
}
