/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407681 "BET FN Advc Info Buffer MDE"
{
    // beterna WX MG 12.03.20  #29827

    Caption = 'Advice Information Buffer';
    TableType = Temporary;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Description = 'Order / AVIS';
            TableRelation = Vendor;
            ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
        }
        field(3; "Buy-from Vendor Name"; Text[50])
        {
            Caption = 'Buy-from Vendor Name';
            Description = 'Order / AVIS';
            ToolTip = 'Specifies the value of the Buy-from Vendor Name field.';
        }
        field(9; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            Description = 'Order / AVIS';
            ToolTip = 'Specifies the value of the Expected Receipt Date field.';
        }
        field(11; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Description = 'Order / AVIS';
            ToolTip = 'Specifies the value of the Quantity field.';
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'Order / AVIS';
            Editable = false;
            ToolTip = 'Specifies the value of the Source Type field.';
        }
        field(21; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'Order / AVIS';
            Editable = false;
            ToolTip = 'Specifies the value of the Source No. field.';
        }
        field(22; "Source Type Description Int."; Text[249])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                           "Object ID" = field("Source Type")));
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Source Type Description field.';
        }
        field(23; "Source Type Description"; Text[50])
        {
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            ToolTip = 'Specifies the value of the Source Type Description field.';
        }
        field(39; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Description = 'Order / AVIS';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(40; "Target Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            Description = 'AVIS';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Receiving Location Code field.';
        }
        field(42; "Buy-from Country/Region Code"; Code[10])
        {
            Caption = 'Buy-from Country/Region Code';
            Description = 'Order / AVIS';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the value of the Buy-from Country/Region Code field.';
        }
        field(43; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            Description = 'Order / AVIS, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the value of the Purchaser Code field.';
        }
        field(44; "Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Location Name field.';
        }
        field(45; "Target Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Target Location Code")));
            Caption = 'Target Location Name';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Target Location Name field.';
        }
        field(46; "Purchaser Name"; Text[50])
        {
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Purchaser Code")));
            Caption = 'Purchaser Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchaser Name field.';
        }
        field(49; "Order No. (First)"; Code[20])
        {
            Caption = 'Order No. (First)';
            Description = 'AVIS';
            Editable = false;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the value of the Order No. (First) field.';
        }
        field(58; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            Description = 'Order / AVIS';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the value of the Shipping Agent Code field.';
        }
        field(59; "Shipping Agent Description"; Text[50])
        {
            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the value of the Shipping Agent Description field.';
        }
        field(100; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Description = 'Order / AVIS';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(101; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(102; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Description = 'Order / AVIS';
            ToolTip = 'Specifies the value of the Item No. 2 field.';
        }
        field(103; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'Order / AVIS';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the value of the Colour field.';
        }
        field(104; "Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Colour Description field.';
        }
        field(200; "Order Type (variable)"; Code[80])
        {
            Caption = 'Order Type (variable)';
            Description = 'AVIS';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the value of the Order Type (variable) field.';
        }
        field(201; "Transport Reference"; Text[30])
        {
            Caption = 'Transport Reference';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Transport Reference field.';
        }
        field(202; "Est. Time of Departure ETD"; Date)
        {
            Caption = 'Est. Time of Departure ETD';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Est. Time of Departure ETD field.';
        }
        field(203; "Port of Departure"; Code[10])
        {
            Caption = 'Port of Departure';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the value of the Port of Departure field.';
        }
        field(204; "Port of Arrival"; Code[10])
        {
            Caption = 'Port of Arrival';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the value of the Port of Arrival field.';
        }
        field(205; "Estimated Time of Arrival ETA"; Date)
        {
            Caption = 'Estimated Time of Arrival ETA';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Estimated Time of Arrival ETA field.';
        }
        field(206; "Bill of Lading No."; Code[20])
        {
            Caption = 'Bill of Lading No.';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Bill of Lading No. field.';
        }
        field(207; "Container No."; Code[20])
        {
            Caption = 'Information Container No.';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Information Container No. field.';
        }
        field(208; "No. of Boxes"; Decimal)
        {
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the No. of Boxes field.';
        }
        field(209; "Type of shipment"; Option)
        {
            Caption = 'Type of shipment';
            Description = 'AVIS';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
            ToolTip = 'Specifies the value of the Type of shipment field.';
        }
        field(210; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            ToolTip = 'Specifies the value of the Unit Volume (m³) field.';
        }
        field(211; Weight; Decimal)
        {
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            ToolTip = 'Specifies the value of the Weight (kg) field.';
        }
        field(212; "Customs Registration No."; Text[30])
        {
            Caption = 'Customs Registration No.';
            Description = 'AVIS';
            ToolTip = 'Specifies the value of the Customs Registration No. field.';
        }
        field(213; "Container Type"; Option)
        {
            Caption = 'Container Type';
            Description = 'AVIS';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
            ToolTip = 'Specifies the value of the Container Type field.';
        }
        field(214; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            Description = 'AVIS';
            TableRelation = "Transport Method";
            ToolTip = 'Specifies the value of the Transport Method field.';
        }
        field(215; "Transport Method Desc."; Text[100])
        {
            CalcFormula = lookup("Transport Method".Description where(Code = field("Transport Method")));
            Caption = 'Transport Method Description';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Transport Method Description field.';
        }
        field(216; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the value of the Item Category Code field.';
        }
        field(217; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the value of the Main Waregroup Code field.';
        }
        field(218; Division; Code[10])
        {
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the value of the Divison Code field.';
        }
        field(219; "Item Category Description"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Category Description field.';
        }
        field(220; "Main Waregroup Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Main Waregroup".Description where(Code = field("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Main Waregroup Description field.';
        }
        field(221; "Division Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Division Description field.';
        }
        field(1000; Identation; Integer)
        {
            Caption = 'Identation';
            Description = 'Identation';
            ToolTip = 'Specifies the value of the Identation field.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source No.", "Expected Receipt Date")
        {
        }
        key(Key3; "Expected Receipt Date")
        {
        }
    }

    fieldgroups
    {
    }

}

