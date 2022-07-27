/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079333 "BET FN Freight Document Line"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; Type; Option)
        {

            Caption = 'Typ';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Package,Posted Package,Warehouse,Posted Warehouse';
            OptionMembers = " ",Package,"Posted Package",Warehouse,"Posted Warehouse";
        }
        field(6; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; "Source Type Name"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Weight; Decimal)
        {

            Caption = 'Weight';
            DataClassification = CustomerContent;
        }
        field(11; "Destination No."; Code[20])
        {

            Caption = 'Destination No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(12; "Destination Name"; Text[100])
        {

            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Destination No.")));
            Caption = 'Destination Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; Quantity; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(20; "Shipment Date"; Date)
        {

            Caption = 'Shipment Date';
            DataClassification = CustomerContent;
        }
        field(21; "Logistic Document"; Code[20])
        {

            Caption = 'Logistic Document';
            DataClassification = CustomerContent;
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

