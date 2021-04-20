/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079368 "BET FN Fashion Default Dim"
{
    // BEDAV BSF 12.03.2015 - Funktion "FashDimCaptions" geändert; neue Funktionen "FashDimCapDescr" und "BuildString"

    Caption = 'Default Dimension';

    fields
    {
        field(1; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
            NotBlank = true;
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = IF ("Table ID" = CONST(13)) "Salesperson/Purchaser"
            ELSE
            IF ("Table ID" = CONST(15)) "G/L Account"
            ELSE
            IF ("Table ID" = CONST(18)) Customer
            ELSE
            IF ("Table ID" = CONST(23)) Vendor
            ELSE
            IF ("Table ID" = CONST(27)) Item
            ELSE
            IF ("Table ID" = CONST(152)) "Resource Group"
            ELSE
            IF ("Table ID" = CONST(156)) Resource
            ELSE
            IF ("Table ID" = CONST(167)) Job
            ELSE
            IF ("Table ID" = CONST(270)) "Bank Account"
            ELSE
            IF ("Table ID" = CONST(406)) "IC Partner"
            ELSE
            IF ("Table ID" = CONST(5071)) Campaign
            ELSE
            IF ("Table ID" = CONST(5200)) Employee
            ELSE
            IF ("Table ID" = CONST(5600)) "Fixed Asset"
            ELSE
            IF ("Table ID" = CONST(5628)) Insurance
            ELSE
            IF ("Table ID" = CONST(5903)) "Service Order Type"
            ELSE
            IF ("Table ID" = CONST(5904)) "Service Item Group"
            ELSE
            IF ("Table ID" = CONST(5940)) "Service Item";
        }
        field(3; "Dimension Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                if "Dimension Code" = '' then
                    "Dimension Value Code" := '';
            end;
        }
        field(4; "Dimension Value Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Value Code';

            trigger OnLookup()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                FashDim1_LT: Record "BET FN Fashion Dimension 1";
                FashDim2_LT: Record "BET FN Fashion Dimension 2";
                FashDim3_LT: Record "BET FN Fashion Dimension 3";
                FashDim4_LT: Record "BET FN Fashion Dimension 4";
                FashDim5_LT: Record "BET FN Fashion Dimension 5";
                FashDim6_LT: Record "BET FN Fashion Dimension 6";
                FashDim7_LT: Record "BET FN Fashion Dimension 7";
                FashDim8_LT: Record "BET FN Fashion Dimension 8";
                FashDim9_LT: Record "BET FN Fashion Dimension 9";
                FashDim10_LT: Record "BET FN Fashion Dimension 10";
            begin
                FashionSetup_LT.Get();

                case "Dimension Code" of
                    FashionSetup_LT.FDim1:
                        begin
                            FashDim1_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 1", FashDim1_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim1_LT.Code);
                        end;
                    FashionSetup_LT.FDim2:
                        begin
                            FashDim2_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 2", FashDim2_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim2_LT.Code);
                        end;
                    FashionSetup_LT.FDim3:
                        begin
                            FashDim3_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 3", FashDim3_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim3_LT.Code);
                        end;
                    FashionSetup_LT.FDim4:
                        begin
                            FashDim4_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 4", FashDim1_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim4_LT.Code);
                        end;
                    FashionSetup_LT.FDim5:
                        begin
                            FashDim5_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 5", FashDim5_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim5_LT.Code);
                        end;
                    FashionSetup_LT.FDim6:
                        begin
                            FashDim6_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 6", FashDim6_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim6_LT.Code);
                        end;
                    FashionSetup_LT.FDim7:
                        begin
                            FashDim7_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 7", FashDim7_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim7_LT.Code);
                        end;
                    FashionSetup_LT.FDim8:
                        begin
                            FashDim8_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 8", FashDim8_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim8_LT.Code);
                        end;
                    FashionSetup_LT.FDim9:
                        begin
                            FashDim9_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 9", FashDim9_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim9_LT.Code);
                        end;
                    FashionSetup_LT.FDim10:
                        begin
                            FashDim10_LT.Reset();
                            if Page.RunModal(Page::"BET FN Fashion Dimension 10", FashDim10_LT) = Action::LookupOK then
                                Validate("Dimension Value Code", FashDim10_LT.Code);
                        end;
                end;
            end;

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                FashDim1_LT: Record "BET FN Fashion Dimension 1";
                FashDim2_LT: Record "BET FN Fashion Dimension 2";
                FashDim3_LT: Record "BET FN Fashion Dimension 3";
                FashDim4_LT: Record "BET FN Fashion Dimension 4";
                FashDim5_LT: Record "BET FN Fashion Dimension 5";
                FashDim6_LT: Record "BET FN Fashion Dimension 6";
                FashDim7_LT: Record "BET FN Fashion Dimension 7";
                FashDim8_LT: Record "BET FN Fashion Dimension 8";
                FashDim9_LT: Record "BET FN Fashion Dimension 9";
                FashDim10_LT: Record "BET FN Fashion Dimension 10";
            begin
                FashionSetup_LT.Get();
                if "Dimension Value Code" = '' then
                    exit;

                case "Dimension Code" of
                    FashionSetup_LT.FDim1:
                        FashDim1_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim2:
                        FashDim2_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim3:
                        FashDim3_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim4:
                        FashDim4_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim5:
                        FashDim5_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim6:
                        FashDim6_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim7:
                        FashDim7_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim8:
                        FashDim8_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim9:
                        FashDim9_LT.Get("Dimension Value Code");
                    FashionSetup_LT.FDim10:
                        FashDim10_LT.Get("Dimension Value Code");
                end;
            end;
        }
        field(5; "Value Posting"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Value Posting';
            InitValue = "Code Mandatory";
            OptionCaption = ' ,Code Mandatory,Same Code,No Code';
            OptionMembers = " ","Code Mandatory","Same Code","No Code";
        }
        field(6; "Table Name"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Table ID")));
            Caption = 'Table Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Dimension Name"; Text[80])
        {

            CalcFormula = Lookup("BET FN Fashion Dimensions".Name WHERE(Code = FIELD("Dimension Code")));
            Caption = 'Dimension Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Table ID", "No.", "Dimension Code")
        {
            Clustered = true;
        }
        key(Key2; "Dimension Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can''t rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;


    [Scope('OnPrem')]
    procedure GetCaption(): Text[250]
    var
        ObjTransl_LT: Record "Object Translation";
        CurrTableID_L: Integer;
        NewTableID_L: Integer;
        NewNo_L: Code[20];
        SourceTableName_L: Text[100];
    begin
        if not Evaluate(NewTableID_L, GetFilter("Table ID")) then
            exit('');

        if NewTableID_L = 0 then
            if GetRangeMin("Table ID") = GetRangeMax("Table ID") then
                NewTableID_L := GetRangeMin("Table ID")
            else
                NewTableID_L := 0;

        if NewTableID_L <> CurrTableID_L then
            SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, NewTableID_L);
        CurrTableID_L := NewTableID_L;

        if GetFilter("No.") <> '' then
            if GetRangeMin("No.") = GetRangeMax("No.") then
                NewNo_L := GetRangeMin("No.")
            else
                NewNo_L := '';

        if NewTableID_L <> 0 then
            exit(StrSubstNo('%1 %2', SourceTableName_L, NewNo_L));

        exit('');
    end;

    [Scope('OnPrem')]
    procedure FashDimNeedInput(TableNo_P: Integer; Code_P: Code[20]; var DimEdit_P: array[10] of Boolean)
    var
        FashDefDim_LT: Record "BET FN Fashion Default Dim";
        FashSetup_LT: Record "BET FN Fashion Setup";
        DimCode_L: Code[20];
        i: Integer;
    begin
        //BEDAV AD 05.04.09...
        FashSetup_LT.Get();
        for i := 1 to 10 do begin
            case i of
                1:
                    DimCode_L := FashSetup_LT.FDim1;
                2:
                    DimCode_L := FashSetup_LT.FDim2;
                3:
                    DimCode_L := FashSetup_LT.FDim3;
                4:
                    DimCode_L := FashSetup_LT.FDim4;
                5:
                    DimCode_L := FashSetup_LT.FDim5;
                6:
                    DimCode_L := FashSetup_LT.FDim6;
                7:
                    DimCode_L := FashSetup_LT.FDim7;
                8:
                    DimCode_L := FashSetup_LT.FDim8;
                9:
                    DimCode_L := FashSetup_LT.FDim9;
                10:
                    DimCode_L := FashSetup_LT.FDim10;
            end;
            DimEdit_P[i] := false;
            if DimCode_L <> '' then begin
                FashDefDim_LT.Reset();
                FashDefDim_LT.SetRange("Table ID", TableNo_P);
                FashDefDim_LT.SetRange("No.", Code_P);
                FashDefDim_LT.SetRange("Dimension Code", DimCode_L);
                FashDefDim_LT.SetRange("Value Posting", FashDefDim_LT."Value Posting"::"Code Mandatory");
                if not FashDefDim_LT.IsEmpty() then
                    DimEdit_P[i] := true;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure FashDimCaptions(var DimCaption_P: array[10] of Text[30])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();

        BuildString(DimCaption_P, 1, FashionSetup_LT.FDim1, '');
        BuildString(DimCaption_P, 2, FashionSetup_LT.FDim2, '');
        BuildString(DimCaption_P, 3, FashionSetup_LT.FDim3, '');
        BuildString(DimCaption_P, 4, FashionSetup_LT.FDim4, '');
        BuildString(DimCaption_P, 5, FashionSetup_LT.FDim5, '');
        BuildString(DimCaption_P, 6, FashionSetup_LT.FDim6, '');
        BuildString(DimCaption_P, 7, FashionSetup_LT.FDim7, '');
        BuildString(DimCaption_P, 8, FashionSetup_LT.FDim8, '');
        BuildString(DimCaption_P, 9, FashionSetup_LT.FDim9, '');
        BuildString(DimCaption_P, 10, FashionSetup_LT.FDim10, '');
    end;

    [Scope('OnPrem')]
    procedure FashDimCapDescr(var DimCapDescr_P: array[10] of Text[30])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        DescriptionTxt: Label 'Description';
    begin
        FashionSetup_LT.Get();
        BuildString(DimCapDescr_P, 1, FashionSetup_LT.FDim1, DescriptionTxt);
        BuildString(DimCapDescr_P, 2, FashionSetup_LT.FDim2, DescriptionTxt);
        BuildString(DimCapDescr_P, 3, FashionSetup_LT.FDim3, DescriptionTxt);
        BuildString(DimCapDescr_P, 4, FashionSetup_LT.FDim4, DescriptionTxt);
        BuildString(DimCapDescr_P, 5, FashionSetup_LT.FDim5, DescriptionTxt);
        BuildString(DimCapDescr_P, 6, FashionSetup_LT.FDim6, DescriptionTxt);
        BuildString(DimCapDescr_P, 7, FashionSetup_LT.FDim7, DescriptionTxt);
        BuildString(DimCapDescr_P, 8, FashionSetup_LT.FDim8, DescriptionTxt);
        BuildString(DimCapDescr_P, 9, FashionSetup_LT.FDim9, DescriptionTxt);
        BuildString(DimCapDescr_P, 10, FashionSetup_LT.FDim10, DescriptionTxt);
    end;

    local procedure BuildString(var DimCaption_P: array[10] of Text[30]; DimNo_P: Integer; DimCode_P: Code[20]; AddText_P: Text)
    var
        Dim_LT: Record "BET FN Fashion Dimensions";
    begin
        if AddText_P <> '' then begin
            if AddText_P[1] <> ' ' then
                AddText_P := ' ' + AddText_P;
        end;

        if DimCode_P <> '' then begin
            Dim_LT.Get(DimCode_P);
            if Dim_LT.Name <> '' then
                DimCaption_P[DimNo_P] := '12,' + Dim_LT.Name + AddText_P + ',1'
            else
                DimCaption_P[DimNo_P] := '12,' + DimCode_P + AddText_P + ',1'
        end else
            DimCaption_P[DimNo_P] := '12,' + 'Dimension ' + Format(DimNo_P) + AddText_P + ',1';
    end;
}

