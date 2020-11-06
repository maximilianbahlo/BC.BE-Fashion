/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079298 "Posted Whse. Shipment Line Ext" extends "Posted Whse. Shipment Line"
{
    // Fashion Keys:  Item No.
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 09.12.2018 - Feld 5079225Product Group Code im zuge Upgrade auf BC130 gelöscht

    // Alte Fashion Keys:
    // key(Key4; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
    // {
    //     SumIndexFields = Quantity, Amount, "Amount (LCY)";
    // }
    // key(Key5; "Item No.")
    // {
    // }

    fields
    {
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
        }
        field(5079202; "Sales Order Outst. Qty."; Decimal)
        {

            CalcFormula = Sum ("Sales Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                         "Document No." = FIELD("Source No."),
                                                                         "Line No." = FIELD("Source Line No.")));
            Caption = 'Sales Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
        }
        field(5079224; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079226; "Header Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Header Status';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(5079227; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079228; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Description = 'FN';
            Editable = false;
        }
        field(5079230; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            Description = 'FN';
            Editable = false;
        }
        field(5079231; "Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
        }
        field(5079232; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079233; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079234; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079235; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
            Description = 'FN';
        }
        field(5407507; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                //BEDAV EB LT 27.02.14...
                Item_LT.Reset();
                Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
                //...BEDAV EB LT 27.02.14
            end;
        }
        field(5407508; "Quantity for manual Package"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity for manual Package';
            DecimalPlaces = 0 : 2;
            Description = 'FN Scan';
            MinValue = 0;
        }
    }
}
