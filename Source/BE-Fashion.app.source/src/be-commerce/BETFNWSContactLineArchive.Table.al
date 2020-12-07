/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407577 "BET FN WS Contact Line Archive"
{
    Caption = 'Webshop Contact Line Archive';
    LookupPageID = "BET FN WS Contacts";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;
        }
        field(5; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
            Editable = false;
        }
        field(6; Success; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Success';
        }
        field(9; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
            Editable = false;
        }
        field(10; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(12; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
            Editable = false;
        }
        field(13; "Event No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            Editable = false;
        }
        field(14; Warning; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Warning';
            Editable = false;
        }
        field(100; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Ship To,Newsletter';
            OptionMembers = "Ship To",Newsletter;
        }
        field(101; "Contact No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            Editable = false;
            TableRelation = Contact."No.";
        }
        field(104; "Address 1"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 1';
        }
        field(107; "Ship to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship to Code';
        }
        field(110; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
        }
        field(111; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
        }
        field(117; "Saluation Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Anredecode';
            TableRelation = Salutation.Code;
        }
        field(1000; importtype; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1001; contactNo; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(1002; contactname; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1003; contactName2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1004; contactAddress; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1005; contactAddress2; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(1006; contactCity; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1007; shiptoCode; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1009; phoneNo; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1010; iso_contactCountry; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1011; postCode; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1012; contactCounty; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1013; contactEmail; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(1014; firstName; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1015; contactSurname; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(1016; contactSalutation; Text[10])
        {
            DataClassification = CustomerContent;
        }
        field(1017; contactHouseNo; Text[10])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Has Error", Success)
        {
        }
    }

    fieldgroups
    {
    }
}

