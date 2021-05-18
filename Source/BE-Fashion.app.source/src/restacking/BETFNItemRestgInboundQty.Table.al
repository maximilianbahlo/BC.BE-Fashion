/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581075 "BET FN Item Restg Inbound Qty"
{
    Caption = 'Item Restacking Inbound Quantity';
    DrillDownPageID = "BET FN Item Restg InbndQtySub";
    LookupPageID = "BET FN Item Restg InbndQtySub";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Item Restg Header";
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            DataClassification = CustomerContent;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(11; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;
        }
        field(12; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(13; "From Source Company"; Text[30])
        {
            Caption = 'From Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(14; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(15; "To Source Company"; Text[30])
        {
            Caption = 'To Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(16; "Quantity to Receive"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Receive';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(17; "Quantity to Receive (calc.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Receive (calculated)';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(100; "From Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "From Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "From Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "From Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "From Location Coun./Reg. Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "To Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "To Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "To Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "To Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(109; "To Location Coun./Reg. Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(112; "Modified manually"; Boolean)
        {
            Caption = 'Modified manually';
            DataClassification = CustomerContent;
        }
        field(113; "To Ignore"; Boolean)
        {
            Caption = 'To Ignore';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "To Location Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Item No.", Colour)
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "From Location Code", "Item No.", Colour)
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNItemRestgScanRequest_LT: Record "BET FN Item Restg Scan Request";
        Delete_Err: Label 'You can not delete %1 %2 because %3 is present.', Comment = '%1 = TableCaption, %2 = Position, %3 = "BET FN Restg Scan Request".TableCaption';
    begin
        BETFNItemRestgScanRequest_LT.Reset();
        BETFNItemRestgScanRequest_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgScanRequest_LT.SetRange("From Location Code", "From Location Code");
        BETFNItemRestgScanRequest_LT.SetRange("To Location Code", "To Location Code");
        if not BETFNItemRestgScanRequest_LT.IsEmpty then
            Error(Delete_Err, TableCaption, GetPosition(), BETFNItemRestgScanRequest_LT.TableCaption);

        Validate("To Ignore", true); // für Update der Splitmengen
    end;
}

