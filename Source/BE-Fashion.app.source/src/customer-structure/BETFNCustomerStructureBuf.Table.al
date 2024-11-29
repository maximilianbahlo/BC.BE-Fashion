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
            Caption = 'Entry No.';
        }
        field(2; "Indentation Level"; Integer)
        {
            Caption = 'Indentation Level';
        }
        field(3; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Head Establishment,Organization Unit,Customer,Ship-to Address';
            OptionMembers = "Head Establishment","Organization Unit",Customer,"Ship-to Address";
            ToolTip = 'Specifies the Line Type.';
        }
        field(4; "Customer No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No.';
        }
        field(5; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the Name.';
        }
        field(6; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
            ToolTip = 'Specifies the Name 2.';
        }
        field(7; City; Text[30])
        {
            Caption = 'City';
            ToolTip = 'Specifies the City.';
        }
        field(14; "Ship-to Adress Code"; Code[10])
        {
            Caption = 'Ship-to Address Code';
            NotBlank = false;
            ToolTip = 'Specifies the Ship-to Adress Code.';
        }
        field(15; "Division No."; Code[10])
        {
            Caption = 'Division No.';
            ToolTip = 'Specifies the Division No.';
        }
        field(21; "Branch No."; Code[10])
        {
            Caption = 'Branch No.';
            ToolTip = 'Specifies the Branch No.';
        }
        field(22; "Search Name"; Code[100])
        {
            Caption = 'Search Name';
            ToolTip = 'Specifies the Search Name.';
        }
        field(24; Address; Text[100])
        {
            Caption = 'Address';
            ToolTip = 'Specifies the Address.';
        }
        field(25; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
            ToolTip = 'Specifies the Address 2.';
        }
        field(27; "Distribution Center"; Boolean)
        {
            Caption = 'Distribution Center';
            ToolTip = 'Specifies the Distribution Center.';
        }
        field(28; "Source Ship-to-Addr. Cust. No."; Code[20])
        {
            Caption = 'Source Ship-to-Addr. Cust. No.';
            TableRelation = "Ship-to Address"."Customer No.";
            ToolTip = 'Specifies the Source Ship-to-Addr. Cust. No.';
        }
        field(29; "Source Ship-to Code"; Code[10])
        {
            Caption = 'Source Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Customer No."));
            ToolTip = 'Specifies the Source Ship-to Code.';
        }
        field(32; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Country/Region Code.';
        }
        field(33; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(34; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
            ToolTip = 'Specifies the Phone No.';
        }
        field(36; Contact; Text[100])
        {
            Caption = 'Contact';
            ToolTip = 'Specifies the Contact No.';
        }
        field(37; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(38; "Payment Method Code"; Code[10])
        {
            Caption = 'Payment Method Code';
            TableRelation = "Payment Method";
            ToolTip = 'Specifies the Payment Method Code.';
        }
        field(39; "Planning Dimension Value 1"; Code[20])
        {
            Caption = 'Planning Dimension Value 1';
            TableRelation = "Dimension Value";
            ToolTip = 'Specifies the Planning Dimension Value 1.';
        }
        field(40; "Planning Dimension Value 2"; Code[20])
        {
            Caption = 'Planning Dimension Value 2';
            TableRelation = "Dimension Value";
            ToolTip = 'Specifies the Planning Dimension Value 2.';
        }
        field(42; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(45; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(47; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(48; "Basic Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Basic Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Basic Gen. Bus. Posting Group.';
        }
        field(53; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Consignee,Sell-to Customer,Bill-to Customer';
            OptionMembers = Consignee,"Sell-to Customer","Bill to Customer";
            ToolTip = 'Specifies the Source Type.';
        }
        field(54; "VAT Registration No."; Text[20])
        {
            Caption = 'VAT Registration No.';
            ToolTip = 'Specifies the VAT Registration No.';
        }
        field(55; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center";
            ToolTip = 'Specifies the Responsibility Center.';
        }
        field(56; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(58; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = if ("Country/Region Code" = const('')) "Post Code"
            else
            if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Post Code.';
        }
        field(59; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
            ToolTip = 'Specifies the Payment Terms Code.';
        }
        field(60; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Salesperson Code.';
        }
        field(61; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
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

