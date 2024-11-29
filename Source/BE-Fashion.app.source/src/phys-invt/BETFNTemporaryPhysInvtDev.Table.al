/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407534 "BET FN Temporary Phys Invt Dev"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    Caption = 'Temp. Phys. Inventory Deviances';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(2; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Phys. Invt. Order,Post. Phys. Invt. Order';
            OptionMembers = "Phys. Invt. Order","Post. Phys. Invt. Order";
            ToolTip = 'Specifies the Source Type.';
        }
        field(3; "Source Doc. No"; Code[20])
        {
            Caption = 'Source Doc. No';
            Editable = false;
            TableRelation = if ("Source Type" = const("Post. Phys. Invt. Order")) "Pstd. Phys. Invt. Order Hdr"
            else
            if ("Source Type" = const("Phys. Invt. Order")) "Phys. Invt. Order Header";
            ToolTip = 'Specifies the Source Doc. No.';
            trigger OnLookup()
            var
                PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                PstdPhysInvtOrderHdr_LT: Record "Pstd. Phys. Invt. Order Hdr";
                PhysInventoryOrder_LP: Page "Physical Inventory Order";
                PostedPhysInvtOrder_LP: Page "Posted Phys. Invt. Order";
            begin
                if "Source Type" = "Source Type"::"Phys. Invt. Order" then begin
                    PhysInventoryOrderHeader_LT.Reset();
                    PhysInventoryOrderHeader_LT.SetRange("No.", "Source Doc. No");
                    PhysInventoryOrder_LP.SetTableView(PhysInventoryOrderHeader_LT);
                    PhysInventoryOrder_LP.RunModal();
                end else
                    if "Source Type" = "Source Type"::"Post. Phys. Invt. Order" then begin
                        PstdPhysInvtOrderHdr_LT.Reset();
                        PstdPhysInvtOrderHdr_LT.SetRange("No.", "Source Doc. No");
                        PostedPhysInvtOrder_LP.SetTableView(PstdPhysInvtOrderHdr_LT);
                        PostedPhysInvtOrder_LP.RunModal();
                    end;
            end;
        }
        field(4; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "Purchase Area"; Code[10])
        {
            Caption = 'Purchase Area';
            TableRelation = Purchasing;
        }
        field(7; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(10; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code';
        }
        field(11; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
        }
        field(12; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(14; "Qty. Expected (Base)"; Decimal)
        {
            Caption = 'Qty. Expected (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Quantity Expected (Base).';
        }
        field(15; "Qty. Recorded (Base)"; Decimal)
        {
            Caption = 'Qty. Recorded (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Quantity Recorded (Base).';
        }
        field(16; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(17; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            Editable = false;
            OptionCaption = ' ,Positive Adjmt.,Negative Adjmt.';
            OptionMembers = " ","Positive Adjmt.","Negative Adjmt.";
        }
        field(18; "Pos. Qty. (Base)"; Decimal)
        {
            Caption = 'Pos. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Pos. Qty. (Base).';
        }
        field(19; "Neg. Qty. (Base)"; Decimal)
        {
            Caption = 'Neg. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Neg. Qty. (Base).';
        }
        field(20; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(21; Level; Option)
        {
            Caption = 'Compression Level';
            Editable = false;
            OptionCaption = 'Document,Division,Main Waregroup,Item Category,Item,Item Colour,Item Variant';
            OptionMembers = Document,Division,"Main Waregroup","Item Category",Item,"Item Colour","Item Variant";
            ToolTip = 'Specifies the Level.';
        }
        field(22; "Purchase Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Purchase Amount';
            DecimalPlaces = 2 : 5;
            Editable = false;
            ToolTip = 'Specifies the Purchase Amount.';
        }
        field(23; "Sales Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Sales Amount';
            DecimalPlaces = 2 : 5;
            Editable = false;
        }
        field(24; "Deviance Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Deviance Amount';
            DecimalPlaces = 2 : 5;
            Editable = false;
        }
        field(25; "Has Difference"; Boolean)
        {
            Caption = 'Has Difference';
            Editable = false;
            ToolTip = 'Specifies the HasDifferenceCol.';
        }
        field(26; Deviance; Decimal)
        {
            Caption = 'Deviance';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Deviance.';
        }
        field(100; "Shop Code"; Code[10])
        {
            Caption = 'Shop';
        }
        field(101; Brand; Code[10])
        {
            Caption = 'Brand Code';
        }
        field(102; "Sales Amount Past"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Sales Amount Past';
        }
        field(103; "Deviation Sales Amount"; Decimal)
        {
            Caption = 'Deviation Sales Amount';
            DecimalPlaces = 2 : 2;
        }
        field(104; "Item No. Filter"; Text[250])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Item No. Filter.';
        }
        field(105; "Item Category Filter"; Text[250])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Item Category Filter.';
        }
        field(106; "Colour Filter"; Text[250])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
        }
        field(107; "Applies to Entry No."; Integer)
        {
            Caption = 'Assigned to Entry No.';
        }
        field(108; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Sales Quantity.';
        }
        field(109; "Purchase - Sales Amount"; Decimal)
        {
            Caption = 'Purchase - Sales Amount';
        }
        field(110; "Item No.2 Filter"; Text[250])
        {

            Caption = 'Item No.2 Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Item No.2 Filter.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Doc. No", "Entry No.")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Location Code")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Item No.", "Variant Code", "Location Code")
        {
        }
    }

    fieldgroups
    {
    }

    procedure InitNextRecord(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer)
    var
        Indentation_L: Integer;
    begin
        Indentation_L := GetIndentation(TempPhysInventoryDeviances_PTT, ApplyToEntryNo_P);
        TempPhysInventoryDeviances_PTT.Init();
        EntryNo_P := EntryNo_P + 1;
        TempPhysInventoryDeviances_PTT."Entry No." := EntryNo_P;
        TempPhysInventoryDeviances_PTT.Indentation := Indentation_L;
        TempPhysInventoryDeviances_PTT."Applies to Entry No." := ApplyToEntryNo_P;
        TempPhysInventoryDeviances_PTT.Insert();
    end;

    procedure GetIndentation(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; ApplyToEntryNo_P: Integer): Integer
    begin
        if TempPhysInventoryDeviances_PTT.Get(ApplyToEntryNo_P) then
            exit(TempPhysInventoryDeviances_PTT.Indentation + 1);
        exit(0);
    end;
}

