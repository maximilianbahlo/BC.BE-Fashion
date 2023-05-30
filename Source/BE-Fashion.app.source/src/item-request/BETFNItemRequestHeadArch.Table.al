
table 5079289 "BET FN Item Request Head Arch"
{
    Caption = 'Item Request Archive';
    DataCaptionFields = "No.", "Name", "Version No.";
    DrillDownPageId = "BET FN Item Request Archives";
    LookupPageId = "BET FN Item Request Archives";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = "Warehouse Employee"."Location Code";
        }
        field(5; "Salesperson Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(6; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "Posting No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting No. Series';
            TableRelation = "No. Series";
        }
        field(8; Status; Enum "BET FN Item Request Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
        }
        field(9; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("BET FN Item Request Line Arch"."Quantity Received" Where("Document No." = field("No.")));
        }
        field(10; "Contact informed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Contact informed';
        }
        field(12; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
        }
        field(13; "First Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'First Name';
        }
        field(14; "Middle Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Middle Name';
        }
        field(15; Surname; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Surname';
        }
        field(16; "Job Title"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Job Title';
        }
        field(17; "Is New Contact"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is New Contact';
        }
        field(18; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            DataClassification = CustomerContent;
        }
        field(20; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            TableRelation = Contact where(Type = const(Person));
        }
        field(24; "Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Name';
        }
        field(25; "Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Name 2';
        }
        field(26; "Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address';
        }
        field(27; "Address 2"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 2';
        }
        field(28; "City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'City';
            TableRelation = "Post Code".City;
            ValidateTableRelation = false;
        }
        field(29; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(30; "County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'County';
        }
        field(31; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(40; "Phone No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(41; "E-Mail"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(50; "Line Amount (LCY)"; Decimal)
        {
            CalcFormula = sum("BET FN Item Request Line Arch"."Line Amount" where("Document No." = field("No."),
                                                                                    "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"),
                                                                                    "Version No." = FIELD("Version No.")));
            Caption = 'Line Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(71; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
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
            CalcFormula = Max("BET FN Item Request Head Arch"."Version No." WHERE("No." = FIELD("No."),
                                                                            "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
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
