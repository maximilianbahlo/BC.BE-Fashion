table 5079494 "Freight Document Line Archive"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Line Archive';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; Type; Option)
        {
            Caption = 'Typ';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Package,Posted Package,Warehouse,Posted Warehouse';
            OptionMembers = " ",Package,"Posted Package",Warehouse,"Posted Warehouse";
        }
        field(6; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(8; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Source Type Name"; Text[50])
        {
            CalcFormula = Lookup (AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Weight; Decimal)
        {
            Caption = 'Weight';
            DataClassification = ToBeClassified;
        }
        field(11; "Destination No."; Code[20])
        {
            Caption = 'Destination No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Destination Name"; Text[100])
        {
            CalcFormula = Lookup (Customer.Name WHERE("No." = FIELD("Destination No.")));
            Caption = 'Destination Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(20; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            DataClassification = ToBeClassified;
        }
        field(21; "Logistic Document"; Code[20])
        {
            Caption = 'Logistic Document';
            DataClassification = ToBeClassified;
        }
        field(1000; "Logistic Document posted"; Boolean)
        {
            Caption = 'Logistic Document posted';
            DataClassification = ToBeClassified;
        }
        field(1001; "Error by Posting"; Boolean)
        {
            Caption = 'Fehler beim buchen';
            DataClassification = ToBeClassified;
        }
        field(1002; "Error Text"; Text[50])
        {
            Caption = 'Error Text';
            DataClassification = ToBeClassified;
        }
        field(1003; "Posted Logistic Document"; Code[20])
        {
            Caption = 'Posted Logistic Document';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.")
        {
        }
    }

    fieldgroups
    {
    }
}

