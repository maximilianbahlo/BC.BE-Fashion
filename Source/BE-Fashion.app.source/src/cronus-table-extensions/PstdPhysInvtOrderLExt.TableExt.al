/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079296 "Pstd. Phys. Invt. Order L. Ext" extends "Pstd. Phys. Invt. Order Line"
{
    // Fashion KONSI
    // 
    // BEDAV SF 29.03.15 Merge
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 24.05.19 Upgrade BC140RTM

    // Alte Fashion Keys:
    // key(Key1; "Document No.", "Line No.")
    // {
    //     Clustered = true;
    //     SumIndexFields = "Cost Amount";
    // }

    fields
    {
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079208; "Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount';
            Description = 'FN';
        }
        field(5079209; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';
            TableRelation = Item WHERE("No. 2" = FIELD("No. 2"));
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079217; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = IF ("Item No." = FILTER(<> '')) EAN.Code WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER(= '')) EAN.Code;
            ValidateTableRelation = false;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN';
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079310; "Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Label Price';
            Description = 'FN';
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }
}
