/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138676 "BET FN Model Proc Tmplt Ln"
{
    // Fashion PK
    // BEDAV USC 07.10.13 Felder 100..131 eingebaut für Statusanzeige in Page Model Status Matrix
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Model Procedur Template Line';

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            TableRelation = "BET FN Model Procedure Tmplt";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Task Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Task Code';
            TableRelation = "BET FN Model Procedure Tasks";

            trigger OnValidate()
            var
                ModProcTask_LT: Record "BET FN Model Procedure Tasks";
                SampleTyp_LT: Record "BET FN Sample Type";
            begin
                if ModProcTask_LT.Get("Task Code") then begin
                    "Task Description" := ModProcTask_LT.Description;
                    "Task Description 2" := ModProcTask_LT."Description 2";
                    Duration := ModProcTask_LT.Duration;
                    Responsibility := ModProcTask_LT.Responsibility;
                    "Sample Type" := ModProcTask_LT."Sample Type";
                    if "Sample Type" <> '' then begin
                        SampleTyp_LT.Get("Sample Type");
                        if SampleTyp_LT."Order Type Code" <> '' then
                            if SampleTyp_LT."Sample Order Type" = SampleTyp_LT."Sample Order Type"::Purchase then
                                "Kind of Receiver" := "Kind of Receiver"::Vendor
                            else
                                "Kind of Receiver" := "Kind of Receiver"::Customer;
                    end;

                    "Linked To var. Order Status" := ModProcTask_LT."Linked To var. Order Status";
                    "Calculation Condition" := ModProcTask_LT."Calculation Condition";
                    "Affects Ending Date" := ModProcTask_LT."Affects Ending Date";
                end;
            end;
        }
        field(4; "Task Description"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Task Description';
        }
        field(5; "Task Description 2"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(11; Responsibility; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(42; Duration; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Duration';
        }
        field(43; Dependency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Dependency';
            Description = 'Fashion PK';
            TableRelation = "BET FN Model Procedure Tasks";
        }
        field(47; "Sample Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Type';
            TableRelation = "BET FN Sample Type";
        }
        field(49; "Kind of Receiver"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Kind of Receiver';
            OptionCaption = ' ,Vendor,Customer';
            OptionMembers = " ",Vendor,Customer;
        }
        field(100; "Picture 1"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 1';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(101; "Picture 2"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 2';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(102; "Picture 3"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 3';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(103; "Picture 4"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 4';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(104; "Picture 5"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 5';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(105; "Picture 6"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 6';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(106; "Picture 7"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 7';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(107; "Picture 8"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 8';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(108; "Picture 9"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 9';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(109; "Picture 10"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 10';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(110; "Picture 11"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 11';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(111; "Picture 12"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 12';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(112; "Picture 13"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 13';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(113; "Picture 14"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 14';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(114; "Picture 15"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 15';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(115; "Picture 16"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 16';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(116; "Picture 17"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 17';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(117; "Picture 18"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 18';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(118; "Picture 19"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 19';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(119; "Picture 20"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 20';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(120; "Picture 21"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 21';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(121; "Picture 22"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 22';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(122; "Picture 23"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 23';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(123; "Picture 24"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 24';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(124; "Picture 25"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 25';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(125; "Picture 26"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 26';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(126; "Picture 27"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 27';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(127; "Picture 28"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 28';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(128; "Picture 29"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 29';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(129; "Picture 30"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 30';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(130; "Picture 31"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 31';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(131; "Picture 32"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture 32';
            Description = 'BEDAV USC 07.10.13';
            SubType = Bitmap;
        }
        field(65201; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(65202; "Field ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Table ID"));
        }
        field(65203; "Calculation Condition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<>,>,<';
            OptionMembers = "0","1","2";
        }
        field(65204; "Affects Ending Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
        }
        field(65205; "Table Name"; Text[50])
        {

            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object Type" = CONST(Table),
                                                             "Object ID" = FIELD("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65206; "Field Name"; Text[50])
        {

            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Table ID"),
                                                        "No." = FIELD("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65209; "Linked To var. Order Status"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
        }
        field(65210; "Linked To Order Status Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Code", "Line No.")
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

    [Scope('OnPrem')]
    procedure SuccessorExists(ModProcTemplLine_PT: Record "BET FN Model Proc Tmplt Ln"): Boolean
    var
        ModProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
    begin
        ModProcTemplLine_LT.Reset();
        ModProcTemplLine_LT.SetRange(Code, ModProcTemplLine_PT.Code);
        ModProcTemplLine_LT.SetRange(Dependency, ModProcTemplLine_PT."Task Code");
        exit(not ModProcTemplLine_LT.IsEmpty());
    end;
}

