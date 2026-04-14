/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
table 5407804 "BET FN Regd Invt Rstkg Lns"
{
    // //### 090219 LINK: Gruppennummer (eine pro Umschichtungsdurchlauf)
    // //RM 27.03.2009 Löschen der Sollbestände erst beim Freigeben

    Caption = 'Reg. Inv. Restacking Lines';
    DrillDownPageId = "BET FN Regd Invt Rstkg Lns";
    LookupPageId = "BET FN Regd Invt Rstkg Lns";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the Item No.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(7; "From Location"; Code[10])
        {
            Caption = 'From Location';
            TableRelation = Location;
            ToolTip = 'Specifies the From-Location Code.';
        }
        field(8; "To Location"; Code[10])
        {
            Caption = 'To Location';
            TableRelation = Location;
            ToolTip = 'Specifies the To-Location Code.';
        }
        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(10; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(12; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(13; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(14; "Vendor Item Form"; Code[20])
        {
            Caption = 'Vendor Item Form';
            ToolTip = 'Specifies the Vendor Item Form.';
        }
        field(15; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(16; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(17; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(18; "Colour Text"; Text[50])
        {
            Caption = 'Colour Description';
            Editable = false;
        }
        field(19; "Vendor Name"; Text[50])
        {
            Caption = 'Vendor Name';
            Editable = false;
        }
        field(20; "Item Description"; Text[50])
        {
            Caption = 'Item Description';
            Editable = false;
            ToolTip = 'Specifies the Item Description.';
        }
        field(21; "User ID"; Code[50])
        {
            Caption = 'User ID';
            NotBlank = true;
            TableRelation = User;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the User ID.';
        }
        field(22; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(23; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
        }
        field(24; "First Printing Date"; Date)
        {
            Caption = 'First Printing Date';
            ToolTip = 'Specifies the First Printing Date.';
        }
#pragma warning disable AS0086
        field(25; "Ident No."; Code[50])
        {
            Caption = 'Ident No.';
            TableRelation = "BET FN Identification Card";
            ToolTip = 'Specifies the Ident No.';
        }
#pragma warning restore AS0086
        field(26; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Remaining Quantity.';
        }
        field(27; "Applies-to Entry"; Integer)
        {
            Caption = 'Applies-to Entry';
            ToolTip = 'Specifies the Applies-to Entry No.';
        }
        field(28; Open; Boolean)
        {
            Caption = 'Open';
            ToolTip = 'Specifies if the entry is open.';
        }
        field(29; Positive; Boolean)
        {
            Caption = 'Positive';
            ToolTip = 'Specifies if the entry is positive.';
        }
        field(30; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(31; "Group No."; Code[10])
        {
            Caption = 'Group No.';
        }
        field(32; "Registration No."; Code[20])
        {
            Caption = 'Registration No.';
            ToolTip = 'Specifies the Registration No.';
        }
        field(33; "Registration Date"; Date)
        {
            Caption = 'Registration Date';
            ToolTip = 'Specifies the Registration Date.';
        }
        field(34; "Registration Time"; Time)
        {
            Caption = 'Registration Time';
            ToolTip = 'Specifies the Registration Time.';
        }
        field(35; "First Printing Time"; Time)
        {
            Caption = 'Druckzeit';
            ToolTip = 'Specifies the First Printing Time.';
        }
        field(36; Printed; Boolean)
        {
            Caption = 'Printed';
            ToolTip = 'Specifies if the line was printed.';
        }
        field(37; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(38; "Applied Document No."; Text[30])
        {
            Caption = 'Applied-Document No.';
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
            IncludedFields = Quantity;
        }
        key(Key4; "Item No.", "Variant Code", "To Location")
        {
            IncludedFields = Quantity;
        }
        key(Key5; "Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size)
        {
        }
        key(Key6; "Registration Date", "Registration Time")
        {
        }
        key(Key7; Open, Positive, "Item No.", "Variant Code", "To Location", "Registration Date", "Registration No.")
        {
            IncludedFields = Quantity;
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
        if "Entry No." = 0 then begin
          RestackingLine_LT.Reset();
          RestackingLine_LT.SetCurrentKey("Entry No.");
          if RestackingLine_LT.FindLast() then begin
            "Entry No." := RestackingLine_LT."Entry No." + 1;
          end;
        end;
        */

    end;
}

