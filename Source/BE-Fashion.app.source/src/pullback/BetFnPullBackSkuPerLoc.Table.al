/// <summary>
/// [pullback]
/// </summary>
table 5594103 "BET FN Pull Back SKU per Loc."
{
    Caption = 'Pull Back SKU per Location';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    "Item Description" := Item_LT.Description;
                    "Vendor No." := Item_LT."Vendor No.";
                    "Vendor Item No." := Item_LT."Vendor Item No.";
                end else begin
                    "Item No. 2" := '';
                    "Item Description" := '';
                    "Vendor No." := '';
                    "Vendor Item No." := '';
                end;
            end;
        }
        field(11; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
                SizesAssigned_LT: Record "BET FN Sizes Assigned";
            begin
                if ItemVariant.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant."BET FN Colour";
                    "Size Run" := ItemVariant."BET FN Size Run";
                    Size := ItemVariant."BET FN Size";
                    SizesAssigned_LT.Get("Size Run", Size);
                    "Size Sequence" := SizesAssigned_LT.Sequence;
                end else begin
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                end;
            end;
        }
        field(12; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(13; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));

            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(14; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(15; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoNotUnique_Err: Label 'No. 2 is not unique!';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoNotUnique_Err);
                end;
            end;
        }
        field(16; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(17; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(18; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(19; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            DataClassification = CustomerContent;
        }
        field(20; "From Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "To Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
            ValidateTableRelation = true;
        }
        field(111; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            DataClassification = CustomerContent;
        }
        field(121; "Ignore Size"; Boolean)
        {
            Caption = 'Ignore Size';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.", Colour, "Size Run", "Size Sequence", "From Location Code", "To Location Code")
        {
        }
        key(Key3; "Document No.", "From Location Code")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Inventory Quantity";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        CheckStatus(Rec);
    end;

    trigger OnInsert()
    begin
        CheckStatus(Rec);
    end;

    trigger OnModify()
    begin
        CheckStatus(Rec);
    end;

    procedure CheckStatus(PullBackSKUPerLocation_PT: Record "BET FN Pull Back SKU per Loc.")
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        PullBackHeader_LT.Get(PullBackSKUPerLocation_PT."Document No.");
        CheckHeaderStatus(PullBackHeader_LT);
    end;

    procedure CheckHeaderStatus(PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        Vendor: Record Vendor;
        VendorBlocked_Err: Label 'Vendor %1 is blocked for all actions.', Comment = '%1 = Vendor No.';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        InsertFields_Err: Label 'Please insert one of the fields: %1, %2!', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"); %2 =PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared, PullBackHeader_PT.Status::"SKU per Location calculated"]) then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackHeader_PT.TestField(Startdate);
        PullBackHeader_PT.TestField(Enddate);

        case PullBackHeader_PT."Document Type" of
            PullBackHeader_PT."Document Type"::"Pull back-to Location":
                begin
                    if (PullBackHeader_PT."Pull Back to Location" = '') and not PullBackHeader_PT."Pull Back to all. Block. Loc." then
                        Error(InsertFields_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                                PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
                end;
            PullBackHeader_PT."Document Type"::"Pull back-to Vendor":
                begin
                    PullBackHeader_PT.TestField("Pullback to Vendor No.");
                    Vendor.GET(PullBackHeader_PT."Pullback to Vendor No.");
                    if Vendor.Blocked = Vendor.Blocked::All then
                        error(VendorBlocked_Err, Vendor."No.");
                end;
        end;
    end;

    procedure GetVariant_FN(var PullBackSKUPerLocation_PT: Record "BET FN Pull Back SKU per Loc.")
    var
        Variant_LT: Record "Item Variant";
        UnknownVariant_Err: Label 'Unknown variant.';
    begin
        Variant_LT.Reset();
        if (PullBackSKUPerLocation_PT.Colour = '') or (PullBackSKUPerLocation_PT."Size Run" = '') or
              (PullBackSKUPerLocation_PT.Size = '')
        then begin
            if PullBackSKUPerLocation_PT."Variant Code" <> '' then
                PullBackSKUPerLocation_PT."Variant Code" := '';
        end else
            if PullBackSKUPerLocation_PT."Variant Code" <> '' then begin
                Variant_LT.Get("Item No.", PullBackSKUPerLocation_PT."Variant Code");
                PullBackSKUPerLocation_PT.TestField(Colour, Variant_LT."BET FN Colour");
                PullBackSKUPerLocation_PT.TestField("Size Run", Variant_LT."BET FN Size Run");
                PullBackSKUPerLocation_PT.TestField(Size, Variant_LT."BET FN Size");
            end else begin
                Variant_LT.SetRange("Item No.", PullBackSKUPerLocation_PT."Item No.");
                Variant_LT.SetRange("BET FN Colour", PullBackSKUPerLocation_PT.Colour);
                Variant_LT.SetRange("BET FN Size Run", PullBackSKUPerLocation_PT."Size Run");
                Variant_LT.SetRange("BET FN Size", PullBackSKUPerLocation_PT.Size);
                if Variant_LT.Findfirst() then
                    PullBackSKUPerLocation_PT."Variant Code" := Variant_LT.Code
                else
                    Error(UnknownVariant_Err);
            end;
    end;
}

