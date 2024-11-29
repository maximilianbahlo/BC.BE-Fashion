/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079399 "BET FN NOS Correction Factor"
{
    // Fashion NOS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell
    // beterna ASH 170828 : Lookup Page korrigiert (Page67223 --> 5079225)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'NOS Correction Factor';
    DrillDownPageId = "BET FN NOS Correction Factor";
    LookupPageId = "BET FN NOS Correction Factor";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Division; Code[10])
        {
            Caption = 'Division';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(2; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            TableRelation = "BET FN Main Waregroup".Code where(Division = field(Division));
            ToolTip = 'Specifies the Main Waregroup.';
        }
        field(3; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category".Code where("BET FN Main Waregroup" = field("Main Waregroup"));
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(5; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(6; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(7; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(50; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            NotBlank = true;
            ToolTip = 'Specifies the Ending Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(51; "Correction Factor"; Decimal)
        {
            Caption = 'Correction Factor';
            MinValue = 0;
            ToolTip = 'Specifies the Correction Factor.';
        }
        field(100; "Division Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Division Description.';
        }
        field(101; "Main Waregroup Decription"; Text[50])
        {

            CalcFormula = lookup("BET FN Main Waregroup".Description where(Code = field("Main Waregroup")));
            Caption = 'Main Waregroup Decription';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Main Waregroup Decription.';
        }
        field(102; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(103; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(104; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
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

