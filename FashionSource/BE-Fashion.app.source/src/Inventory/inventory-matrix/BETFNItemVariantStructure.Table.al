table 5079387 "BET FN Item Variant Structure"
{
    DataClassification = CustomerContent;
    Caption = 'Item Variant Structure', Locked = true;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; Type; Enum "BET FN Inv. Matrix Struc. Type")
        {
            Caption = 'Type', Locked = true;
        }

        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }

        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.', Locked = true;
            TableRelation = Item."No.";
        }

        field(11; "Size Run Code"; Code[10])
        {
            Caption = 'Size Run Code', Locked = true;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }

        field(12; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code', Locked = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }

        field(13; "Size Code"; Code[10])
        {
            Caption = 'Size Code', Locked = true;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run Code"));
        }

        field(14; "Variant Filter"; Code[2048])
        {
            Caption = 'Variant Filter', Locked = true;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#37147: Replaced by "Variant Filter Blob" field.';
            ObsoleteTag = '25.4';
        }

        field(15; "Variant Filter Blob"; Blob)
        {
            Caption = 'Variant Filter Blob', Locked = true;
            Subtype = Memo;
        }
    }

    keys
    {
        key(Key1; Type, "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure SetVariantFilter(VariantFilter: Text)
    var
        OutStream: OutStream;
    begin
        Rec."Variant Filter Blob".CreateOutStream(OutStream);
        OutStream.WriteText(VariantFilter);
    end;

    procedure GetVariantFilter(): Text
    var
        InStream: InStream;
        VariantFilter: Text;
    begin
        Rec.CalcFields("Variant Filter Blob");
        Rec."Variant Filter Blob".CreateInStream(InStream);
        InStream.ReadText(VariantFilter);
        exit(VariantFilter);
    end;

    procedure AddVariantFilter(VariantFilter: Text)
    begin
        Rec.SetVariantFilter(Rec.GetVariantFilter() + VariantFilter);
    end;
}