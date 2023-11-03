/// <summary>
/// [customer-structure]
/// Modules: 
/// </summary>
table 5407529 "BET FN Customer Structure Buf"
{
    // HB SKe 10.12.14 erstellt.
    // HB SKe 05.01.14 Feld 31 "Post Code", 32 "Country/Region Code" (Ticket #1167).
    // HB SKe 14.01.15 Felder 33 - 55. Caption Feld Name 2 korrigiert (Workshop 14.01.15).
    // HB SKe 15.01.15 Felder 56 - 61 (Workshop 14.01.15).
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Customer Structure Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Indentation Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation Level';
        }
        field(3; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Head Establishment,Organization Unit,Customer,Ship-to Address';
            OptionMembers = "Head Establishment","Organization Unit",Customer,"Ship-to Address";
        }
        field(4; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = Customer;
        }
        field(5; Name; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Name';
        }
        field(6; "Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Name 2';
        }
        field(7; City; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'City';
        }
        field(14; "Ship-to Adress Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address Code';
            NotBlank = false;
        }
        field(15; "Division No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division No.';
        }
        field(21; "Branch No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Branch No.';
        }
        field(22; "Search Name"; Code[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Search Name';
        }
        field(24; Address; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Address';
        }
        field(25; "Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Address 2';
        }
        field(27; "Distribution Center"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Center';
        }
        field(28; "Source Ship-to-Addr. Cust. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to-Addr. Cust. No.';
            TableRelation = "Ship-to Address"."Customer No.";
        }
        field(29; "Source Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No."));
        }
        field(32; "Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(33; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(34; "Phone No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(36; Contact; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact';
        }
        field(37; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(38; "Payment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";
        }
        field(39; "Planning Dimension Value 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Dimension Value 1';
            TableRelation = "Dimension Value";
        }
        field(40; "Planning Dimension Value 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Dimension Value 2';
            TableRelation = "Dimension Value";
        }
        field(42; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(45; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(47; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(48; "Basic Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Basic Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(53; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Consignee,Sell-to Customer,Bill-to Customer';
            OptionMembers = Consignee,"Sell-to Customer","Bill to Customer";
        }
        field(54; "VAT Registration No."; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Registration No.';
        }
        field(55; "Responsibility Center"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center";
        }
        field(56; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(58; "Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Post Code';
            TableRelation = if ("Country/Region Code" = const('')) "Post Code"
            else
            if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
        }
        field(59; "Payment Terms Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
        }
        field(60; "Salesperson Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(61; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

