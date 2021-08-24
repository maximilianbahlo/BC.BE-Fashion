/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232695 "BET FN Reservation Entry Ext" extends "Reservation Entry"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Price (LCY)';
        }
        field(5079340; "BET FN Printed"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Printed';
        }
    }

    keys
    {
        // Fashion Keys:  Source Type,Source Subtype,Source ID,Source Batch Name,Source Prod. Order Line,Source Ref. No.,Reservation Status,Expected Receipt Date  => CU 5079304
        //                Item No.,Variant Code,Location Code,Source Type,Source Subtype,Reservation Status,Expected Receipt Date  => CU 5079303
        //                Lot No.,Serial No.
        //                Reservation Status,Item No.,Variant Code,Location Code
        // 
        // Fashion Keys:
        // key(Key10; "Source Type", "Source Subtype", "Source ID", "Source Batch Name", "Source Prod. Order Line", "Source Ref. No.", "Reservation Status", "Expected Receipt Date")
        // {
        // }
        // key(Key11; "Item No.", "Variant Code", "Location Code", "Source Type", "Source Subtype", "Reservation Status", "Expected Receipt Date")
        // {
        // }
        // key(Key12; "Lot No.", "Serial No.")
        // {
        // }
        // key(Key13; "Reservation Status", "Item No.", "Variant Code", "Location Code")
        // {
        // } 
    }
}
