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
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            TableRelation = "BET FN Model Procedure Tmplt";
            ToolTip = 'Specifies the Code.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
            TableRelation = "BET FN Model Procedure Tasks";
            ToolTip = 'Specifies the Task Code.';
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
            Caption = 'Task Description';
            ToolTip = 'Specifies the Task Description.';
        }
        field(5; "Task Description 2"; Text[30])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Task Description 2.';
        }
        field(7; "Affects Ending Date"; Boolean)
        {
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
            ToolTip = 'Specifies the affected ending date.';
        }
        field(8; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the Table ID.';
        }
        field(9; "Table Name"; Text[50])
        {

            CalcFormula = lookup(AllObj."Object Name" where("Object Type" = const(Table),
                                                             "Object ID" = field("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Table Name.';
        }
        field(11; Responsibility; Code[20])
        {
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Responsibility.';
        }
        field(12; "Field ID"; Integer)
        {
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." where(TableNo = field("Table ID"));
            ToolTip = 'Specifies the Field ID.';
        }
        field(13; "Field Name"; Text[50])
        {

            CalcFormula = lookup(Field.FieldName where(TableNo = field("Table ID"),
                                                        "No." = field("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Field Name.';
        }
        field(14; "Linked To var. Order Status"; Code[10])
        {
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
            ToolTip = 'Specifies the Linked To var. Order Status.';
        }
        field(16; "Linked To Order Status Text"; Text[50])
        {
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
            ToolTip = 'Specifies the Linked To Order Status Text.';
        }
        field(23; "Calculation Condition"; Option)
        {
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<>,>,<';
            OptionMembers = "0","1","2";
            ToolTip = 'Specifies the Calculation Condition.';
        }
        field(42; Duration; DateFormula)
        {
            Caption = 'Duration';
            ToolTip = 'Specifies the Duration.';
        }
        field(43; Dependency; Code[10])
        {
            Caption = 'Dependency';
            Description = 'Fashion PK';
            TableRelation = "BET FN Model Procedure Tasks";
            ToolTip = 'Specifies the Dependency.';
        }
        field(47; "Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            TableRelation = "BET FN Sample Type";
            ToolTip = 'Specifies the Sample Type.';
        }
        field(49; "Kind of Receiver"; Option)
        {
            Caption = 'Kind of Receiver';
            OptionCaption = ' ,Vendor,Customer';
            OptionMembers = " ",Vendor,Customer;
            ToolTip = 'Specifies the Kind of Receiver.';
        }
        field(100; "Picture 1"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 1 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 1';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(101; "Picture 2"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 2 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 2';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(102; "Picture 3"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 3 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 3';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(103; "Picture 4"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 4 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 4';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(104; "Picture 5"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 5 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 5';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(105; "Picture 6"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 6 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 6';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(106; "Picture 7"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 7 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 7';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(107; "Picture 8"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 8 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 8';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(108; "Picture 9"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 9 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 9';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(109; "Picture 10"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 10 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 10';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(110; "Picture 11"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 11 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 11';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(111; "Picture 12"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 12 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 12';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(112; "Picture 13"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 13 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 13';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(113; "Picture 14"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 14 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 14';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(114; "Picture 15"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 15 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 15';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(115; "Picture 16"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 16 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 16';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(116; "Picture 17"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 17 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 17';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(117; "Picture 18"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 18 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 18';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(118; "Picture 19"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 19 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 19';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(119; "Picture 20"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 20 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 20';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(120; "Picture 21"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 21 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 21';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(121; "Picture 22"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 22 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 22';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(122; "Picture 23"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 23 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 23';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(123; "Picture 24"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 24 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 24';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(124; "Picture 25"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 25 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 25';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(125; "Picture 26"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 26 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 26';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(126; "Picture 27"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 27 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 27';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(127; "Picture 28"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 28 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 28';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(128; "Picture 29"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 29 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 29';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(129; "Picture 30"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 30 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 30';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(130; "Picture 31"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 31 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 31';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }
        field(131; "Picture 32"; Blob)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#33100 Field will be replaced by Media Type Field. Will be replaced by: "Picture 32 Media"';
            ObsoleteTag = '24.4';
            Caption = 'Picture 32';
            Description = 'BEDAV USC 07.10.13';
            Subtype = Bitmap;
        }

        // New Media fields
        #region [New Media Fields]
        field(132; "Picture 1 Media"; Media)
        {
            ToolTip = 'Picture 1 Media';
            Caption = 'Picture 1 Media';
        }
        field(133; "Picture 2 Media"; Media)
        {
            ToolTip = 'Picture 2 Media';
            Caption = 'Picture 2 Media';
        }
        field(134; "Picture 3 Media"; Media)
        {
            ToolTip = 'Picture 3 Media';
            Caption = 'Picture 3 Media';
        }
        field(135; "Picture 4 Media"; Media)
        {
            ToolTip = 'Picture 4 Media';
            Caption = 'Picture 4 Media';
        }
        field(136; "Picture 5 Media"; Media)
        {
            ToolTip = 'Picture 5 Media';
            Caption = 'Picture 5 Media';
        }
        field(137; "Picture 6 Media"; Media)
        {
            ToolTip = 'Picture 6 Media';
            Caption = 'Picture 6 Media';
        }
        field(138; "Picture 7 Media"; Media)
        {
            ToolTip = 'Picture 7 Media';
            Caption = 'Picture 7 Media';
        }
        field(139; "Picture 8 Media"; Media)
        {
            ToolTip = 'Picture 8 Media';
            Caption = 'Picture 8 Media';
        }
        field(140; "Picture 9 Media"; Media)
        {
            ToolTip = 'Picture 9 Media';
            Caption = 'Picture 9 Media';
        }
        field(141; "Picture 10 Media"; Media)
        {
            ToolTip = 'Picture 10 Media';
            Caption = 'Picture 10 Media';
        }
        field(142; "Picture 11 Media"; Media)
        {
            ToolTip = 'Picture 11 Media';
            Caption = 'Picture 11 Media';
        }
        field(143; "Picture 12 Media"; Media)
        {
            ToolTip = 'Picture 12 Media';
            Caption = 'Picture 12 Media';
        }
        field(144; "Picture 13 Media"; Media)
        {
            ToolTip = 'Picture 13 Media';
            Caption = 'Picture 13 Media';
        }
        field(145; "Picture 14 Media"; Media)
        {
            ToolTip = 'Picture 14 Media';
            Caption = 'Picture 14 Media';
        }
        field(146; "Picture 15 Media"; Media)
        {
            ToolTip = 'Picture 15 Media';
            Caption = 'Picture 15 Media';
        }
        field(147; "Picture 16 Media"; Media)
        {
            ToolTip = 'Picture 16 Media';
            Caption = 'Picture 16 Media';
        }
        field(148; "Picture 17 Media"; Media)
        {
            ToolTip = 'Picture 17 Media';
            Caption = 'Picture 17 Media';
        }
        field(149; "Picture 18 Media"; Media)
        {
            ToolTip = 'Picture 18 Media';
            Caption = 'Picture 18 Media';
        }
        field(150; "Picture 19 Media"; Media)
        {
            ToolTip = 'Picture 19 Media';
            Caption = 'Picture 19 Media';
        }
        field(151; "Picture 20 Media"; Media)
        {
            ToolTip = 'Picture 20 Media';
            Caption = 'Picture 20 Media';
        }
        field(152; "Picture 21 Media"; Media)
        {
            ToolTip = 'Picture 21 Media';
            Caption = 'Picture 21 Media';
        }
        field(153; "Picture 22 Media"; Media)
        {
            ToolTip = 'Picture 22 Media';
            Caption = 'Picture 22 Media';
        }
        field(154; "Picture 23 Media"; Media)
        {
            ToolTip = 'Picture 23 Media';
            Caption = 'Picture 23 Media';
        }
        field(155; "Picture 24 Media"; Media)
        {
            ToolTip = 'Picture 24 Media';
            Caption = 'Picture 24 Media';
        }
        field(156; "Picture 25 Media"; Media)
        {
            ToolTip = 'Picture 25 Media';
            Caption = 'Picture 25 Media';
        }
        field(157; "Picture 26 Media"; Media)
        {
            ToolTip = 'Picture 26 Media';
            Caption = 'Picture 26 Media';
        }
        field(158; "Picture 27 Media"; Media)
        {
            ToolTip = 'Picture 27 Media';
            Caption = 'Picture 27 Media';
        }
        field(159; "Picture 28 Media"; Media)
        {
            ToolTip = 'Picture 28 Media';
            Caption = 'Picture 28 Media';
        }
        field(160; "Picture 29 Media"; Media)
        {
            ToolTip = 'Picture 29 Media';
            Caption = 'Picture 29 Media';
        }
        field(161; "Picture 30 Media"; Media)
        {
            ToolTip = 'Picture 30 Media';
            Caption = 'Picture 30 Media';
        }
        field(162; "Picture 31 Media"; Media)
        {
            ToolTip = 'Picture 31 Media';
            Caption = 'Picture 31 Media';
        }
        field(163; "Picture 32 Media"; Media)
        {
            ToolTip = 'Picture 32 Media';
            Caption = 'Picture 32 Media';
        }
        #endregion [New Media Fields]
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