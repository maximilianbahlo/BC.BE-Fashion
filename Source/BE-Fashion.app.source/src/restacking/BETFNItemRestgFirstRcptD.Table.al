/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581079 "BET FN Item Restg First Rcpt D"
{
    // HB TJ 08.03.16 Mitschreiben des ersten WE

    Caption = 'Item Restacking First Receipt Date';
    DrillDownPageID = "BET FN Item Restg Fst Rcpt Ds";
    LookupPageID = "BET FN Item Restg Fst Rcpt Ds";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(2; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Variant Code"));
            end;
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(4; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Colour Code"));
            end;
        }
        field(5; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run"));
            end;
        }
        field(6; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo(Size));
            end;
        }
        field(8; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
        }
        field(101; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Colour Text"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Text';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Variant Code", "Location Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Item No.", "Colour Code", "Location Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes(CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        case true of
            CalledByFieldNo_P = FieldNo("Variant Code"):
                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    "Colour Code" := ItemVariant_LT."BET FN Colour";
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                end else begin
                    "Colour Code" := '';
                    "Size Run" := '';
                    Size := '';
                end;
            (CalledByFieldNo_P = FieldNo("Size Run")) or
            (CalledByFieldNo_P = FieldNo(Size)) or
            (CalledByFieldNo_P = FieldNo("Colour Code")):
                if ("Colour Code" <> '') and
                    ("Size Run" <> '') and
                    (Size <> '') then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", Code);
                    ItemVariant_LT.SetRange("Item No.", "Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", "Colour Code");
                    ItemVariant_LT.SetRange("BET FN Size Run", "Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Size);
                    if ItemVariant_LT.FindFirst() then
                        "Variant Code" := ItemVariant_LT.Code;
                end else
                    "Variant Code" := '';
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateStatistic(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        Location_LT: Record Location;
        BETFNItemRestgFirstRcptD_LT: Record "BET FN Item Restg First Rcpt D";
    begin
        if Location_LT.Get(ItemLedgerEntry_PT."Location Code") and (not Location_LT."Use As In-Transit") then
            if ItemLedgerEntry_PT.Quantity > 0 then begin
                BETFNItemRestgFirstRcptD_LT.LockTable();
                if not BETFNItemRestgFirstRcptD_LT.Get(ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Variant Code", ItemLedgerEntry_PT."Location Code") then begin
                    BETFNItemRestgFirstRcptD_LT.Init();
                    BETFNItemRestgFirstRcptD_LT.Validate("Item No.", ItemLedgerEntry_PT."Item No.");
                    BETFNItemRestgFirstRcptD_LT.Validate("Variant Code", ItemLedgerEntry_PT."Variant Code");
                    BETFNItemRestgFirstRcptD_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
                    BETFNItemRestgFirstRcptD_LT."First Receipt Date" := ItemLedgerEntry_PT."Posting Date";
                    BETFNItemRestgFirstRcptD_LT.Insert();
                end else
                    if (BETFNItemRestgFirstRcptD_LT."First Receipt Date" > ItemLedgerEntry_PT."Posting Date") or (BETFNItemRestgFirstRcptD_LT."First Receipt Date" = 0D) then begin
                        BETFNItemRestgFirstRcptD_LT."First Receipt Date" := ItemLedgerEntry_PT."Posting Date";
                        BETFNItemRestgFirstRcptD_LT.Modify();
                    end;
            end;
    end;
}

