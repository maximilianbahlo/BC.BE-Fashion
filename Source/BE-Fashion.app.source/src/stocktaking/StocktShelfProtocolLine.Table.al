/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079287 "Stockt. Shelf Protocol Line"
{
    Caption = 'Stockt. Shelf Protocol Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Stockt. Shelf Protocol Header"."No.";
        }
        field(2; "Shelf/Bin No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shelf/Bin No.';
        }
        field(11; Quantity; Decimal)
        {

            CalcFormula = Sum ("Stockt. Shelf Protocol Entry".Quantity WHERE("Document No." = FIELD("Document No."),
                                                                             "Shelf/Bin No." = FIELD("Shelf/Bin No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Entries; Integer)
        {

            CalcFormula = Count ("Stockt. Shelf Protocol Entry" WHERE("Document No." = FIELD("Document No."),
                                                                      "Shelf/Bin No." = FIELD("Shelf/Bin No.")));
            Caption = 'Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Entries (incorrect)"; Integer)
        {

            CalcFormula = Count ("Stockt. Shelf Protocol Entry" WHERE("Document No." = FIELD("Document No."),
                                                                      "Shelf/Bin No." = FIELD("Shelf/Bin No."),
                                                                      "Unknown Barcode" = FILTER(<> '')));
            Caption = 'Entries (incorrect)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Quantity (incorrect)"; Decimal)
        {

            CalcFormula = Sum ("Stockt. Shelf Protocol Entry".Quantity WHERE("Document No." = FIELD("Document No."),
                                                                             "Shelf/Bin No." = FIELD("Shelf/Bin No."),
                                                                             "Unknown Barcode" = FILTER(<> '')));
            Caption = 'Quantity (incorrect)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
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
        StocktakingAreaHeader_GT: Record "Stockt. Shelf Protocol Header";
        StocktakingAreaEntries_GT: Record "Stockt. Shelf Protocol Entry";
}

