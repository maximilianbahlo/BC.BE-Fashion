/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079397 "BET FN Replenishment Line"
{
    // Fashion NOS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'Replenishment Line';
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
        field(10; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(11; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(12; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(13; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(14; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            Description = 'BEDAV USC 30=>50';
        }
        field(15; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(16; "Replenishment from Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment from Location';
            TableRelation = Location;
        }
        field(18; "Restocking by"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Restocking by';
            OptionCaption = ' ,Keep on Stock Quantities,Sales';
            OptionMembers = " ","Keep on Stock Quantities",Sales;
        }
        field(19; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(20; "Document Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Created';
        }
        field(21; "Ranking Location"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking Location';
        }
        field(23; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Correction Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Correction Factor';
        }
        field(25; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
        }
        field(26; "Not to Replenish"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Not to Replenish';
        }
        field(27; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "NOS Order Limit Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Order Limit Quantity';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(29; "NOS Pick Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Pick Quantity';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        field(100; "Keep in Stock / Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Keep in Stock / Sales Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(101; "Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(102; "Qty. Not repl. from Last Doc."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Not repl. from Last Doc.';
            DecimalPlaces = 0 : 2;
        }
        field(103; "Purchase Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(104; "Quantity in Transfer Order"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Transfer Order';
            DecimalPlaces = 0 : 2;
        }
        field(105; "Quantity in Transit Location"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity in Transit Location';
            DecimalPlaces = 0 : 2;
        }
        field(106; "Quantity not possible to repl."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity not possible to repl.';
            DecimalPlaces = 0 : 2;
        }
        field(107; "Qty. Surcharge Corr.Fact."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Surcharge Corr.Fact.';
            DecimalPlaces = 0 : 2;
        }
        field(108; "Intentory Qty. Repl. Loc."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Intentory Qty. Repl. Loc.';
            DecimalPlaces = 0 : 2;
        }
        field(109; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            DataClassification = CustomerContent;
            BlankZero = true;
            DecimalPlaces = 0 : 5;
        }
        field(120; "Source Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(121; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity, "Quantity not possible to repl.";
        }
        key(Key2; "Item No.", Colour, "Size Run", "Size Sequence", Size, "Ranking Location", "Location Code")
        {
        }
        key(Key3; "Document No.", "Item No.", "Variant Code", "Location Code", "Document Created", "Replenishment from Location")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        NOSSalesEntryToReplenish_LT: Record "BET FN NOS Sales Ent To Rplnsh";
    begin
        if ("Restocking by" = "Restocking by"::Sales) and (not "Document Created") then begin
            NOSSalesEntryToReplenish_LT.Reset();
            NOSSalesEntryToReplenish_LT.SetCurrentKey("In Replenishment No.", "In Replenishment Line No.");
            NOSSalesEntryToReplenish_LT.SetRange("In Replenishment No.", "Document No.");
            NOSSalesEntryToReplenish_LT.SetRange("In Replenishment Line No.", "Line No.");
            if not NOSSalesEntryToReplenish_LT.IsEmpty() then begin
                NOSSalesEntryToReplenish_LT.FindSet(true, false);
                repeat
                    NOSSalesEntryToReplenish_LT."In Replenishment No." := '';
                    NOSSalesEntryToReplenish_LT."In Replenishment Line No." := 0;
                    NOSSalesEntryToReplenish_LT.Modify();
                until NOSSalesEntryToReplenish_LT.Next() = 0;
            end;
        end;
    end;

    trigger OnModify()
    begin
        TestField("Document Created", false);
    end;
}

