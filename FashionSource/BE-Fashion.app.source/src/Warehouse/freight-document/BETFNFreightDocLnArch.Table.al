/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
table 5079494 "BET FN Freight Doc Ln Arch"
{
    // BLOCK Start Field 1000 for Archive

    Caption = 'Freight Document Line Archive';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            ToolTip = 'Specifies the Type.';
        }
        field(6; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(7; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(8; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(9; "Source Type Name"; Text[249])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                           "Object ID" = field("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Source Type Name.';
        }
        field(10; Weight; Decimal)
        {

            Caption = 'Weight';
            ToolTip = 'Specifies the Weight.';
        }
        field(11; "Destination No."; Code[20])
        {

            Caption = 'Destination No.';
            Editable = false;
            ToolTip = 'Specifies the Destination No.';
        }
        field(12; "Destination Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Destination No.")));
            Caption = 'Destination Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Destination Name.';
        }
        field(13; Quantity; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Quantity.';
        }
        field(20; "Shipment Date"; Date)
        {

            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(21; "Logistic Document"; Code[20])
        {

            Caption = 'Logistic Document';
            ToolTip = 'Specifies the Logistic Document No.';
        }
        field(1000; "Logistic Document posted"; Boolean)
        {

            Caption = 'Logistic Document posted';
            ToolTip = 'Specifies if the Logistic Document is posted.';
        }
        field(1001; "Error by Posting"; Boolean)
        {

            Caption = 'Fehler beim buchen';
            ToolTip = 'Specifies "Error by Posting".';
        }
        field(1002; "Error Text"; Text[50])
        {

            Caption = 'Error Text';
            ToolTip = 'Specifies the Error Text.';
        }
        field(1003; "Posted Logistic Document"; Code[20])
        {

            Caption = 'Posted Logistic Document';
            ToolTip = 'Specifies the Posted Logistic Document No.';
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

