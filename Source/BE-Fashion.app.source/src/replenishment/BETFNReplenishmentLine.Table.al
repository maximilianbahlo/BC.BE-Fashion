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
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(12; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(13; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(14; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            Description = 'BEDAV USC 30=>50';
            ToolTip = 'Specifies the Item Description.';
        }
        field(15; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(16; "Replenishment from Location"; Code[10])
        {
            Caption = 'Replenishment from Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Replenishment from Location.';
        }
        field(18; "Restocking by"; Enum "BET FN Replenishment By")
        {
            Caption = 'Restocking by';
            ToolTip = 'Specifies how the item will be restocked.';
        }
        field(19; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(20; "Document Created"; Boolean)
        {
            Caption = 'Document Created';
            ToolTip = 'Specifies if the Document has been created.';
        }
        field(21; "Ranking Location"; Integer)
        {
            Caption = 'Ranking Location';
            ToolTip = 'Specifies the Ranking Location.';
        }
        field(23; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(24; "Correction Factor"; Decimal)
        {
            BlankZero = true;
            Caption = 'Correction Factor';
            ToolTip = 'Specifies the Correction Factor.';
        }
        field(25; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            ToolTip = 'Specifies the Size Sequence.';
        }
        field(26; "Not to Replenish"; Boolean)
        {
            Caption = 'Not to Replenish';
            ToolTip = 'Specifies if the line should not be replenished.';
        }
        field(27; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name.';
        }
        field(28; "NOS Order Limit Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'NOS Order Limit Quantity';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the NOS Order Limit Quantity.';
        }
        field(29; "NOS Pick Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'NOS Pick Quantity';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the NOS Pick Quantity.';
        }
        field(100; "Keep in Stock / Sales Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Keep in Stock / Sales Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Keep in Stock / Sales Quantity.';
        }
        field(101; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Inventory Quantity.';
        }
        field(102; "Qty. Not repl. from Last Doc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Not repl. from Last Doc.';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the quantity from the last document that has not been replenished.';
        }
        field(103; "Purchase Order Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Purchase Order Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Purchase Order Quantity.';
        }
        field(104; "Quantity in Transfer Order"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transfer Order';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity in Transfer Order.';
        }
        field(105; "Quantity in Transit Location"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transit Location';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity in the Transit Location.';
        }
        field(106; "Quantity not possible to repl."; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity not possible to repl.';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the quantity that cannot be replenished.';
        }
        field(107; "Qty. Surcharge Corr.Fact."; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Surcharge Corr.Fact.';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies "Qty. Surcharge Corr.Fact.".';
        }
        field(108; "Intentory Qty. Repl. Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Intentory Qty. Repl. Loc.';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the inventory of the replenishment location".';
        }
        field(109; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity that is already in Sales Orders.';
        }
        field(120; "Source Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Source Quantity.';
        }
        field(121; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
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
                NOSSalesEntryToReplenish_LT.FindSet(true);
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

