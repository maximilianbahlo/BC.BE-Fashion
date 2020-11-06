/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079399 "NOS Correction Factor"
{
    // Fashion NOS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell
    // beterna ASH 170828 : Lookup Page korrigiert (Page67223 --> 5079225)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'NOS Correction Factor';
    DrillDownPageID = "NOS Correction Factor";
    LookupPageID = "NOS Correction Factor";

    fields
    {
        field(1; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division';
            TableRelation = Division;
        }
        field(2; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
            TableRelation = "Main Waregroup".Code WHERE(Division = FIELD(Division));
        }
        field(3; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category".Code WHERE("Main Waregroup" = FIELD("Main Waregroup"));
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(7; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';

            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(50; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
            NotBlank = true;

            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(51; "Correction Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Correction Factor';
            MinValue = 0;
        }
        field(100; "Division Description"; Text[50])
        {

            CalcFormula = Lookup (Division.Description WHERE(Code = FIELD(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Main Waregroup Decription"; Text[50])
        {

            CalcFormula = Lookup ("Main Waregroup".Description WHERE(Code = FIELD("Main Waregroup")));
            Caption = 'Main Waregroup Decription';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup ("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Item Description"; Text[100])
        {

            CalcFormula = Lookup (Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; Division, "Main Waregroup", "Item Category Code", "Item No.", "Colour Code", "Location Code", "Starting Date")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Starting Date");
    end;

    trigger OnModify()
    begin
        TestField("Correction Factor");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

