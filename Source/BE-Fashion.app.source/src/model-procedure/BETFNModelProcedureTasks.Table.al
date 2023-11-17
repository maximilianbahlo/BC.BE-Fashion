/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138677 "BET FN Model Procedure Tasks"
{
    // BEDAV FL 22.01.2009 Felder 61700..61704
    // ML FD 20.04.12 Fields 65201..65206
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Model Procedur Taks';
    DrillDownPageId = "BET FN Model Procedure Tasks";
    LookupPageId = "BET FN Model Procedure Tasks";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(7; "Affects Ending Date"; Boolean)
        {
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
        }
        field(8; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
        }
        field(9; "Table Name"; Text[50])
        {

            CalcFormula = lookup(AllObj."Object Name" where("Object Type" = const(Table),
                                                             "Object ID" = field("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(12; "Field ID"; Integer)
        {
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." where(TableNo = field("Table ID"));
        }
        field(13; "Field Name"; Text[50])
        {

            CalcFormula = lookup(Field.FieldName where(TableNo = field("Table ID"),
                                                        "No." = field("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Linked To var. Order Status"; Code[10])
        {
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
        }
        field(16; "Linked To Order Status Text"; Text[50])
        {
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
        }
        field(17; "Variable Shipping Time"; Boolean)
        {
            Caption = 'Variable Shipping Time';
            Description = 'Fashion PK';
        }
        field(18; "Inbound Update Only"; Boolean)
        {
            Caption = 'Inbound Update Only';
            Description = 'Fashion PK';
        }
        field(23; "Calculation Condition"; Option)
        {
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<>,>,<';
            OptionMembers = "0","1","2";
        }
        field(42; Duration; DateFormula)
        {
            Caption = 'Duration';
        }
        field(47; "Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            TableRelation = "BET FN Sample Type";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}

