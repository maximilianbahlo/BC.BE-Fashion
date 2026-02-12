/// <summary>
/// [pullback]
/// </summary>
table 5594103 "BET FN Pull Back SKU per Loc."
{
    Caption = 'Pull Back SKU per Location';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Pull Back Header" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No..';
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
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            var
                SizesAssigned_LT: Record "BET FN Sizes Assigned";
                ItemVariant: Record "Item Variant";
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
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run Code.';
            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(13; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(14; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            begin
                GetVariant_FN(Rec);
            end;
        }
        field(15; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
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
            TableRelation = Location;
            ToolTip = 'Specifies the From Location Code.';
        }
        field(17; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the To Location Code.';
        }
        field(18; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Inventory Quantity.';
        }
        field(19; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            ToolTip = 'Specifies the Size Sequence.';
        }
        field(20; "From Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the From Location Name.';
        }
        field(21; "To Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To Location Name.';
        }
        field(22; "Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(23; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(110; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(111; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(120; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No..';
        }
        field(121; "Ignore Size"; Boolean)
        {
            Caption = 'Ignore Size';
            ToolTip = 'Specifies if you want to ignore the size for the pull back process.';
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
            IncludedFields = "Inventory Quantity";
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
    begin
        PullBackHeader_LT.Get(PullBackSKUPerLocation_PT."Document No.");
        CheckHeaderStatus(PullBackHeader_LT);
    end;

    procedure CheckHeaderStatus(PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        Vendor: Record Vendor;
        InsertFields_Err: Label 'Please insert one of the fields: %1, %2!', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"); %2 =PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        VendorBlocked_Err: Label 'Vendor %1 is blocked for all actions.', Comment = '%1 = Vendor No.';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared, PullBackHeader_PT.Status::"SKU per Location calculated"]) then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackHeader_PT.TestField(Startdate);
        PullBackHeader_PT.TestField(Enddate);

        case PullBackHeader_PT."Document Type" of
            PullBackHeader_PT."Document Type"::"Pull back-to Location":
                if (PullBackHeader_PT."Pull Back to Location" = '') and not PullBackHeader_PT."Pull Back to all. Block. Loc." then
                    Error(InsertFields_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                            PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
            PullBackHeader_PT."Document Type"::"Pull back-to Vendor":
                begin
                    PullBackHeader_PT.TestField("Pullback to Vendor No.");
                    Vendor.Get(PullBackHeader_PT."Pullback to Vendor No.");
                    if Vendor.Blocked = Vendor.Blocked::All then
                        Error(VendorBlocked_Err, Vendor."No.");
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
                if Variant_LT.FindFirst() then
                    PullBackSKUPerLocation_PT."Variant Code" := Variant_LT.Code
                else
                    Error(UnknownVariant_Err);
            end;
    end;
}

