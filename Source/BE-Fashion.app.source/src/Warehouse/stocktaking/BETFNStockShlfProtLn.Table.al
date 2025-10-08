/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079287 "BET FN Stock Shlf Prot Ln"
{
    Caption = 'Stockt. Shelf Protocol Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Stock Shlf Prot Ent" = rd,
                      tabledata "BET FN Stock Shlf Prot Hdr" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Stock Shlf Prot Hdr"."No.";
        }
        field(2; "Shelf/Bin No."; Code[10])
        {
            Caption = 'Shelf/Bin No.';
            ToolTip = 'Specifies the Shelf/Bin No.';
        }
        field(11; Quantity; Decimal)
        {

            CalcFormula = sum("BET FN Stock Shlf Prot Ent".Quantity where("Document No." = field("Document No."),
                                                                             "Shelf/Bin No." = field("Shelf/Bin No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(12; Entries; Integer)
        {

            CalcFormula = count("BET FN Stock Shlf Prot Ent" where("Document No." = field("Document No."),
                                                                      "Shelf/Bin No." = field("Shelf/Bin No.")));
            Caption = 'Entries';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Entries.';
        }
        field(13; "Entries (incorrect)"; Integer)
        {

            CalcFormula = count("BET FN Stock Shlf Prot Ent" where("Document No." = field("Document No."),
                                                                      "Shelf/Bin No." = field("Shelf/Bin No."),
                                                                      "Unknown Barcode" = filter(<> '')));
            Caption = 'Entries (incorrect)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Entries (incorrect).';
        }
        field(14; "Quantity (incorrect)"; Decimal)
        {

            CalcFormula = sum("BET FN Stock Shlf Prot Ent".Quantity where("Document No." = field("Document No."),
                                                                             "Shelf/Bin No." = field("Shelf/Bin No."),
                                                                             "Unknown Barcode" = filter(<> '')));
            Caption = 'Quantity (incorrect)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity (incorrect).';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Shelf/Bin No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        StocktakingAreaEntries_GT.Reset();
        StocktakingAreaEntries_GT.SetCurrentKey("Document No.", "Shelf/Bin No.");
        StocktakingAreaEntries_GT.SetRange("Document No.", "Document No.");
        StocktakingAreaEntries_GT.SetRange("Shelf/Bin No.", "Shelf/Bin No.");
        if StocktakingAreaEntries_GT.Find('-') then
            StocktakingAreaEntries_GT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        StocktakingAreaHeader_GT.Get("Document No.");
    end;

    var
        StocktakingAreaEntries_GT: Record "BET FN Stock Shlf Prot Ent";
        StocktakingAreaHeader_GT: Record "BET FN Stock Shlf Prot Hdr";
}

