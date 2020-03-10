table 5138677 "Model Procedure Tasks"
{
    // BEDAV FL 22.01.2009 Felder 61700..61704
    // ML FD 20.04.12 Fields 65201..65206
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Model Procedur Taks';
    DrillDownPageID = "Model Procedure Tasks";
    LookupPageID = "Model Procedure Tasks";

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
        field(11; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(42; Duration; DateFormula)
        {
            Caption = 'Duration';
        }
        field(47; "Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            TableRelation = "Sample Type";
        }
        field(65201; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(65202; "Field ID"; Integer)
        {
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Table ID"));
        }
        field(65203; "Calculation Condition"; Option)
        {
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<>,>,<';
            OptionMembers = "0","1","2";
        }
        field(65204; "Affects Ending Date"; Boolean)
        {
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
        }
        field(65205; "Table Name"; Text[50])
        {
            CalcFormula = Lookup (AllObj."Object Name" WHERE("Object Type" = CONST(Table),
                                                             "Object ID" = FIELD("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65206; "Field Name"; Text[50])
        {
            CalcFormula = Lookup (Field.FieldName WHERE(TableNo = FIELD("Table ID"),
                                                        "No." = FIELD("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65209; "Linked To var. Order Status"; Code[10])
        {
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
        }
        field(65210; "Linked To Order Status Text"; Text[50])
        {
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
        }
        field(65211; "Variable Shipping Time"; Boolean)
        {
            Caption = 'Variable Shipping Time';
            Description = 'Fashion PK';
        }
        field(65212; "Inbound Update Only"; Boolean)
        {
            Caption = 'Inbound Update Only';
            Description = 'Fashion PK';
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

