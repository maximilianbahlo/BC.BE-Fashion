/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
table 5407804 "BET FN Regd Invt Rstkg Lns"
{
    // //### 090219 LINK: Gruppennummer (eine pro Umschichtungsdurchlauf)
    // //RM 27.03.2009 Löschen der Sollbestände erst beim Freigeben
    // BEDAV LOS 090717 Field: 64300
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 05.10.2018 - #1205 Feld 63411 User ID: Code20 => Code50

    Caption = 'Reg. Inv. Restacking Lines';
    DrillDownPageID = "BET FN Regd Invt Rstkg Lns";
    LookupPageID = "BET FN Regd Invt Rstkg Lns";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(7; "From Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'From Location';
            TableRelation = Location;
        }
        field(8; "To Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'To Location';
            TableRelation = Location;
        }
        field(9; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(60300; "Remaining Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'RM 28.07.2008';
        }
        field(60301; "Applies-to Entry"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Applies-to Entry';
            Description = 'RM 28.07.2008';
        }
        field(60302; Open; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Open';
            Description = 'RM 28.07.2008';
        }
        field(60303; Positive; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Positive';
            Description = 'RM 28.07.2008';
        }
        field(60304; "External Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'External Document No.';
            Description = 'RM 28.07.2008';
        }
        field(60305; "Group No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Group No.';
            Description = '090219 LINK';
        }
        field(63400; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Description = 'AC FLB 210207';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(63401; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'AC FLB 220207, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(63402; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'AC FLB 220207';
            Editable = false;
            TableRelation = Vendor;
        }
        field(63403; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'AC FLB 220207';
        }
        field(63404; "Vendor Item Form"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Form';
            Description = 'AC FLB 220207';
        }
        field(63405; Colour; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(63406; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(63407; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'AC FLB 220207';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(63408; "Colour Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Text';
            Description = 'AC FLB 220207 RM 12.10.2007 Item No ergänzt';
            Editable = false;
        }
        field(63409; "Vendor Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Name';
            Description = 'AC FLB 220207';
            Editable = false;
        }
        field(63410; "Item Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            Description = 'AC FLB 220207';
            Editable = false;
        }
        field(63411; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Description = 'AC FLB 270207, beterna CLI 05.10.2018';
            NotBlank = true;
            TableRelation = User;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(63412; "Registration No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Registration No.';
            Description = 'AC FLB 270207';
        }
        field(63413; "Registration Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Registration Date';
            Description = 'AC FLB 270207';
        }
        field(63414; "Registration Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Registration Time';
            Description = 'AC FLB 270207';
        }
        field(63415; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Description = 'AC FLB 270207';
        }
        field(63416; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            Description = 'AC FLB 270207';
        }
        field(63417; "First Printing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Printing Date';
            Description = 'AC FLB 010307';
        }
        field(63418; "First Printing Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Druckzeit';
            Description = 'RM 28.07.2008';
        }
        field(63419; Printed; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Printed';
            Description = 'RM 28.07.2008';
        }
        field(63420; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Entry No.';
            Description = 'RM 29.07.2008 PRIMARY KEY';
        }
        field(63421; "Applied Document No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Applied-Document No.';
            Description = 'RM 29.07.2008';
        }
        field(64300; "Ident No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ident No.';
            Description = 'BEDAV LOS 090717';
            TableRelation = "BET FN Identification Card";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Registration No.", "Item No.", "Line No.")
        {
        }
        key(Key3; "Item No.", "Variant Code", "From Location")
        {
            SumIndexFields = Quantity;
        }
        key(Key4; "Item No.", "Variant Code", "To Location")
        {
            SumIndexFields = Quantity;
        }
        key(Key5; "Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size)
        {
        }
        key(Key6; "Registration Date", "Registration Time")
        {
        }
        key(Key7; Open, Positive, "Item No.", "Variant Code", "To Location", "Registration Date", "Registration No.")
        {
            SumIndexFields = Quantity;
        }
        key(Key8; "To Location", "From Location", "Item No.", "Variant Code", "Registration Date", "Registration No.")
        {
        }
        key(Key9; "From Location", "To Location", "Item No.", "Variant Code", "Registration Date", "Registration No.")
        {
        }
        key(Key10; "User ID")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        /*
        IF "Entry No." = 0 then begin
          RestackingLine_LT.Reset();
          RestackingLine_LT.SetCurrentKey("Entry No.");
          IF RestackingLine_LT.FindLast() then begin
            "Entry No." := RestackingLine_LT."Entry No." + 1;
          end;
        end;
        */

    end;
}

