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
    DrillDownPageID = "BET FN Model Procedure Tasks";
    LookupPageID = "BET FN Model Procedure Tasks";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; "Description 2"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(7; "Affects Ending Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
        }
        field(8; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(9; "Table Name"; Text[50])
        {

            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object Type" = CONST(Table),
                                                             "Object ID" = FIELD("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Responsibility; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(12; "Field ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Table ID"));
        }
        field(13; "Field Name"; Text[50])
        {

            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Table ID"),
                                                        "No." = FIELD("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Linked To var. Order Status"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
        }
        field(16; "Linked To Order Status Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
        }
        field(17; "Variable Shipping Time"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Variable Shipping Time';
            Description = 'Fashion PK';
        }
        field(18; "Inbound Update Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Inbound Update Only';
            Description = 'Fashion PK';
        }
        field(23; "Calculation Condition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<>,>,<';
            OptionMembers = "0","1","2";
        }
        field(42; Duration; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Duration';
        }
        field(47; "Sample Type"; Code[10])
        {
            DataClassification = CustomerContent;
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

