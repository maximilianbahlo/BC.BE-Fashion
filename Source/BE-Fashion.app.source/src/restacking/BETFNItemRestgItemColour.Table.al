/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581071 "BET FN Item Restg Item Colour"
{
    Caption = 'Item Restacking Item Colour';
    DrillDownPageID = "BET FN Item Restg Item Col Sub";
    LookupPageID = "BET FN Item Restg Item Col Sub";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Item Restg Header";
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(3; Colour; Code[35])
        {
            Caption = 'Colour Code';
            NotBlank = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;
        }
        field(10; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Keep in Stock Qty. existing"; Boolean)
        {
            CalcFormula = Exist("BET FN Keep In Stock Qties" WHERE("Item No." = FIELD("Item No."),
                                                                  Colour = FIELD(Colour)));
            Caption = 'Keep in Stock Qty. existing';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Keep in Stock Qty."; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("BET FN Keep In Stock Qties"."Keep in Stock Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                         Colour = FIELD(Colour)));
            Caption = 'Keep in Stock Qty.';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; Brand; Code[10])
        {
            CalcFormula = Lookup(Item."BET FN Brand" WHERE("No." = FIELD("Item No.")));
            Caption = 'Brand Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Vendor Item No."; Text[50])
        {
            CalcFormula = Lookup(Item."Vendor Item No." WHERE("No." = FIELD("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", Colour)
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
    begin
        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetCurrentKey("Document No.", "Item No.", Colour);
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgOutboundQty_LT.SetRange("Item No.", "Item No.");
        BETFNItemRestgOutboundQty_LT.SetRange(Colour, Colour);
        if not BETFNItemRestgOutboundQty_LT.IsEmpty then
            BETFNItemRestgOutboundQty_LT.DeleteAll();

        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetCurrentKey("Document No.", "Item No.", Colour, "Location Code");
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgColourToLoc_LT.SetRange("Item No.", "Item No.");
        BETFNItemRestgColourToLoc_LT.SetRange(Colour, Colour);
        if not BETFNItemRestgColourToLoc_LT.IsEmpty then
            BETFNItemRestgColourToLoc_LT.DeleteAll();

        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetCurrentKey("Document No.", "Item No.", Colour);
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgInboundQty_LT.SetRange("Item No.", "Item No.");
        BETFNItemRestgInboundQty_LT.SetRange(Colour, Colour);
        if not BETFNItemRestgInboundQty_LT.IsEmpty then
            BETFNItemRestgInboundQty_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
        BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
    begin
        BETFNItemRestgItemColour_LT.Reset();
        BETFNItemRestgItemColour_LT := Rec;
        BETFNItemRestgItemColour_LT.SetRecFilter();

        BETFNItemRestgToLoc_LT.Reset();
        BETFNItemRestgToLoc_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgMgt_LC.UpdateColourToLocation(BETFNItemRestgToLoc_LT, BETFNItemRestgItemColour_LT, 0);
    end;
}

