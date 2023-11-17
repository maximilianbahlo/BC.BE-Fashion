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
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; Type; Option)
        {

            Caption = 'Typ';
            OptionCaption = ' ,Package,Posted Package,Warehouse,Posted Warehouse';
            OptionMembers = " ",Package,"Posted Package",Warehouse,"Posted Warehouse";
        }
        field(6; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            Editable = false;
        }
        field(7; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            Editable = false;
        }
        field(8; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            Editable = false;
        }
        field(9; "Source Type Name"; Text[249])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                           "Object ID" = field("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; Weight; Decimal)
        {

            Caption = 'Weight';
        }
        field(11; "Destination No."; Code[20])
        {

            Caption = 'Destination No.';
            Editable = false;
        }
        field(12; "Destination Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Destination No.")));
            Caption = 'Destination Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; Quantity; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(20; "Shipment Date"; Date)
        {

            Caption = 'Shipment Date';
        }
        field(21; "Logistic Document"; Code[20])
        {

            Caption = 'Logistic Document';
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

