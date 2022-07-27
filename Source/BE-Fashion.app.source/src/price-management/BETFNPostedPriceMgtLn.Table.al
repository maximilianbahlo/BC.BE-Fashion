/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079258 "BET FN Posted Price Mgt Ln"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    //                    Colour Code: Text250 => Code10
    // BEDAV USC 22.07.15 Item No.: Text250 => Code20
    //                    Description Text30 => Text50
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 31.01.17 Ticket #788 "Item No. 2"
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Posted Price Management Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Prepared; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepared';
        }
        field(4; "Preparing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparing Date';
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(7; Modified; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Modified';
        }
        field(11; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Description = 'BEDAV USC 22.07.15 DataType und Length korrigiert';
        }
        field(12; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Length korrigiert';
        }
        field(14; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(30; "Reduction Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Method';
            OptionCaption = 'New Gross Sales Price,Reduction %,Reduction Amount';
            OptionMembers = "New Gross Sales Price","Reduction %","Reduction Amount";
        }
        field(31; Value; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Value';
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Gross Sales Prices';
            InitValue = true;
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Sales Price Table';
            InitValue = true;
        }
        field(34; "Change Item Cards"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Item Cards';
            InitValue = true;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Label Prices';
            InitValue = true;
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Label Price (LCY)';
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Rounded Prices Table';
        }
        field(42; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 13.05.14 DataType korrigiert, BEDAV USC 15.10.15 Code10 => Code35';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(50; "Expected Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Expected Quantity" WHERE("Document No." = FIELD("Document No."),
                                                                                        "Line No." = FIELD("Line No.")));
            Caption = 'Expected Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                 "Line No." = FIELD("Line No.")));
            Caption = 'Exp. Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Exp. New Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                     "Line No." = FIELD("Line No.")));
            Caption = 'Exp. New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Reduction Amount" WHERE("Document No." = FIELD("Document No."),
                                                                                            "Line No." = FIELD("Line No.")));
            Caption = 'Exp. Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                            "Line No." = FIELD("Line No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61; Quantity; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln".Quantity WHERE("Document No." = FIELD("Document No."),
                                                                             "Line No." = FIELD("Line No.")));
            Caption = 'Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."New Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                "Line No." = FIELD("Line No.")));
            Caption = 'New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Reduction Amount" WHERE("Document No." = FIELD("Document No."),
                                                                                       "Line No." = FIELD("Line No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(65; "Perform Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Perform Reduction';
        }
        field(66; "Last Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Reduction Date';
            Editable = false;
        }
        field(67; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Date';
            Editable = false;
        }
        field(68; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(69; "Vendor Item No."; Text[50])
        {

            CalcFormula = Lookup(Item."Vendor Item No." WHERE("No." = FIELD("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Default Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(71; "Variant Prices Exist"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Prices Exist';
        }
        field(72; "All Variants Included"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'All Variants Included';
        }
        field(80; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'BEDAV FD 31.01.17';
        }
        field(100; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(101; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

