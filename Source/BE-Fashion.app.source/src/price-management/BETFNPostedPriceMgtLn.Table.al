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
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Prepared; Boolean)
        {
            Caption = 'Prepared';
        }
        field(4; "Preparing Date"; Date)
        {
            Caption = 'Preparing Date';
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(7; Modified; Boolean)
        {
            Caption = 'Modified';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Description = 'BEDAV USC 22.07.15 DataType und Length korrigiert';
            ToolTip = 'Specifies the Item No.';
        }
        field(12; Description; Text[100])
        {
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Length korrigiert';
            ToolTip = 'Specifies the Description.';
        }
        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(30; "Reduction Method"; Option)
        {
            Caption = 'Reduction Method';
            OptionCaption = 'New Gross Sales Price,Reduction %,Reduction Amount';
            OptionMembers = "New Gross Sales Price","Reduction %","Reduction Amount";
            ToolTip = 'Specifies the Reduction Method.';
        }
        field(31; Value; Decimal)
        {
            Caption = 'Value';
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            Caption = 'Change Gross Sales Prices';
            InitValue = true;
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            Caption = 'Change Sales Price Table';
            InitValue = true;
        }
        field(34; "Change Item Cards"; Boolean)
        {
            Caption = 'Change Item Cards';
            InitValue = true;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            Caption = 'Change Label Prices';
            InitValue = true;
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
            Caption = 'New Label Price (LCY)';
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            Caption = 'Use Rounded Prices Table';
            ToolTip = 'Specifies if the prices will be rounded according to the defined rounded prices.';
        }
        field(42; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 13.05.14 DataType korrigiert, BEDAV USC 15.10.15 Code10 => Code35';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(50; "Expected Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Expected Quantity" where("Document No." = field("Document No."),
                                                                                        "Line No." = field("Line No.")));
            Caption = 'Expected Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Quantity.';
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                 "Line No." = field("Line No.")));
            Caption = 'Exp. Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value for the expected inventory.';
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Exp. New Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                     "Line No." = field("Line No.")));
            Caption = 'Exp. New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value for the expected new inventory .';
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Reduction Amount" where("Document No." = field("Document No."),
                                                                                            "Line No." = field("Line No.")));
            Caption = 'Exp. Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the expected reduction amount.';
        }
        field(60; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                            "Line No." = field("Line No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value of the inventory.';
        }
        field(61; Quantity; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln".Quantity where("Document No." = field("Document No."),
                                                                             "Line No." = field("Line No.")));
            Caption = 'Quantity';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."New Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                "Line No." = field("Line No.")));
            Caption = 'New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value of the new inventory.';
        }
        field(63; "Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Reduction Amount" where("Document No." = field("Document No."),
                                                                                       "Line No." = field("Line No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reduction Amount.';
        }
        field(64; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(65; "Perform Reduction"; Boolean)
        {
            Caption = 'Perform Reduction';
        }
        field(66; "Last Reduction Date"; Date)
        {
            Caption = 'Last Reduction Date';
            Editable = false;
        }
        field(67; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            Editable = false;
        }
        field(68; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(69; "Vendor Item No."; Text[50])
        {

            CalcFormula = lookup(Item."Vendor Item No." where("No." = field("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(70; "Default Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(71; "Variant Prices Exist"; Boolean)
        {
            Caption = 'Variant Prices Exist';
        }
        field(72; "All Variants Included"; Boolean)
        {
            Caption = 'All Variants Included';
        }
        field(80; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Description = 'BEDAV FD 31.01.17';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(100; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(101; "Source Line No."; Integer)
        {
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

