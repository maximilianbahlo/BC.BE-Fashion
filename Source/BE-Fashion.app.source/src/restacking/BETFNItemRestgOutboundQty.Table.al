/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581074 "BET FN Item Restg Outbound Qty"
{
    Caption = 'Item Restacking Outbound Quantity';
    DrillDownPageID = "BET FN Item Restg OutbndQtySub";
    LookupPageID = "BET FN Item Restg OutbndQtySub";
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
        field(12; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(13; "Quantity to Give Away (calc.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Give Away (calculated)';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(14; "Source Company"; Text[30])
        {
            Caption = 'Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(15; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(16; "Qty. in Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. in Transfer (out)';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(17; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
        }
        field(18; "No. of Weeks First Receipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Receipt';
            DataClassification = CustomerContent;
        }
        field(19; "Sales Rate Colour"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(20; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(21; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(22; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(23; "Sales Margin %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin %';
            DecimalPlaces = 2 : 2;
            DataClassification = CustomerContent;
        }
        field(24; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            DataClassification = CustomerContent;
        }
        field(25; "Sequence of Sorting"; Integer)
        {
            BlankZero = true;
            Caption = 'Sequence of Give Away';
            DataClassification = CustomerContent;
        }
        field(26; "Quantity to Give Away"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Give Away';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Quantity_Err: Label '%1 must not be greater than %2.', Comment = '%1 = "Quantity to Give Away",%2 = "Quantity to Give Away (calc.)"';
            begin
                if "Quantity to Give Away" > "Quantity to Give Away (calc.)" then
                    Error(Quantity_Err, FieldCaption("Quantity to Give Away"), "Quantity to Give Away (calc.)");
                "To Give Away" := "Quantity to Give Away" > 0;
            end;
        }
        field(27; "To Give Away"; Boolean)
        {
            Caption = 'To Give Away';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
                BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
            begin
                if "To Give Away" <> xRec."To Give Away" then
                    if "To Give Away" then begin
                        TestField("Document No.");
                        TestField("Location Code");
                        BETFNItemRestgFromLoc_LT.Get("Document No.", "Location Code");
                        "Quantity to Give Away" := BETFNItemRestgMgt_LC.GetOutboundQty(BETFNItemRestgFromLoc_LT, Rec);
                    end else
                        "Quantity to Give Away" := 0;
            end;
        }
        field(28; "To Ignore"; Boolean)
        {
            Caption = 'To Ignore';
            DataClassification = CustomerContent;
        }
        field(29; "Modified Manually"; Boolean)
        {
            Caption = 'Modified Manually';
            DataClassification = CustomerContent;
        }
        field(100; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("Location Code")));
            Caption = 'Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Location Country/Region Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Country/Region";
        }
        field(105; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Item No.", Colour)
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Location Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; Inventory)
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Sequence of Sorting", "To Ignore", "To Give Away")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

