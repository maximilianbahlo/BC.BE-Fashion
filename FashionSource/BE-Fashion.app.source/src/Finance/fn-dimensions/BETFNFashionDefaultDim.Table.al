/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079368 "BET FN Fashion Default Dim"
{
    Caption = 'Default Dimension';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Fashion Default Dims";
    DrillDownPageId = "BET FN Fashion Default Dims";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Default Dim" = r,
                      tabledata "BET FN Fashion Dimension 1" = r,
                      tabledata "BET FN Fashion Dimension 10" = r,
                      tabledata "BET FN Fashion Dimension 2" = r,
                      tabledata "BET FN Fashion Dimension 3" = r,
                      tabledata "BET FN Fashion Dimension 4" = r,
                      tabledata "BET FN Fashion Dimension 5" = r,
                      tabledata "BET FN Fashion Dimension 6" = r,
                      tabledata "BET FN Fashion Dimension 7" = r,
                      tabledata "BET FN Fashion Dimension 8" = r,
                      tabledata "BET FN Fashion Dimension 9" = r,
                      tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Object Translation" = r;

    fields
    {
        field(1; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            NotBlank = true;
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the Table ID.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if ("Table ID" = const(13)) "Salesperson/Purchaser"
            else
            if ("Table ID" = const(15)) "G/L Account"
            else
            if ("Table ID" = const(18)) Customer
            else
            if ("Table ID" = const(23)) Vendor
            else
            if ("Table ID" = const(27)) Item
            else
            if ("Table ID" = const(152)) "Resource Group"
            else
            if ("Table ID" = const(156)) Resource
            else
            if ("Table ID" = const(167)) Job
            else
            if ("Table ID" = const(270)) "Bank Account"
            else
            if ("Table ID" = const(406)) "IC Partner"
            else
            if ("Table ID" = const(5071)) Campaign
            else
            if ("Table ID" = const(5200)) Employee
            else
            if ("Table ID" = const(5600)) "Fixed Asset"
            else
            if ("Table ID" = const(5628)) Insurance
            else
            if ("Table ID" = const(5903)) "Service Order Type"
            else
            if ("Table ID" = const(5904)) "Service Item Group"
            else
            if ("Table ID" = const(5940)) "Service Item"
            else
            if ("Table ID" = const(5722)) "Item Category";
            ToolTip = 'Specifies the No.';

        }
        field(3; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = "BET FN Fashion Dimensions";
            ToolTip = 'Specifies the Dimension Code.';
            trigger OnValidate()
            var
                BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
            begin
                BETFNFashionDimensionMgt.BETFNFashionDefaultDimModifyDimensionCode(Rec, "Dimension Code", xRec."Dimension Code");

                if "Dimension Code" = '' then
                    "Dimension Value Code" := '';
            end;
        }
        field(4; "Dimension Value Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            ToolTip = 'Specifies the Dimension Value Code.';
            trigger OnLookup()
            var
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
                FashionSetup_LT: Record "BET FN Fashion Setup";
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
                            if Page.RunModal(Page::"BET FN Fashion Dimension 4", FashDim4_LT) = Action::LookupOK then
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
                FashionSetup_LT: Record "BET FN Fashion Setup";
                BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
            begin
                BETFNFashionDimensionMgt.BETFNFashionDefaultDimModifyDimensionValueCode(Rec, "Dimension Value Code", xRec."Dimension Value Code");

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
            ObsoleteState = Pending;
            ObsoleteReason = '#35395 Pending removal - field will be removed in the future.';
            ObsoleteTag = '25.2';

            Caption = 'Value Posting';
            InitValue = "Code Mandatory";
            OptionCaption = ' ,Code Mandatory,Same Code,No Code';
            OptionMembers = " ","Code Mandatory","Same Code","No Code";
            ToolTip = 'Specifies the type of Value Posting.';
        }
        field(6; "Table Name"; Text[249])
        {

            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                           "Object ID" = field("Table ID")));
            Caption = 'Table Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Table Name.';
        }
        field(11; "Dimension Name"; Text[80])
        {

            CalcFormula = lookup("BET FN Fashion Dimensions".Name where(Code = field("Dimension Code")));
            Caption = 'Dimension Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Dimension Name.';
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

    trigger OnDelete()
    var
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
    begin
        BETFNFashionDimensionMgt.BETFNFashionDefaultDimDelete(Rec, '');
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can''t rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;


    procedure GetCaption(): Text[250]
    var
        ObjTransl_LT: Record "Object Translation";
        NewNo_L: Code[20];
        CurrTableID_L: Integer;
        NewTableID_L: Integer;
        SourceTableName_L: Text[100];
    begin
        CurrTableID_L := 0;
        if not Evaluate(NewTableID_L, GetFilter("Table ID")) then
            exit('');

        if NewTableID_L = 0 then
            if GetRangeMin("Table ID") = GetRangeMax("Table ID") then
                NewTableID_L := GetRangeMin("Table ID")
            else
                NewTableID_L := 0;

        if NewTableID_L <> CurrTableID_L then
            SourceTableName_L := CopyStr(ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, NewTableID_L), 1, MaxStrLen(SourceTableName_L));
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


    [Obsolete('Pending removal - #35395 - Repalced by CU BET FN Fashion Dimension Mgt.', '25.2.')]
    procedure FashDimNeedInput(TableNo_P: Integer; Code_P: Code[20]; var DimEdit_P: array[10] of Boolean)
    var
        FashDefDim_LT: Record "BET FN Fashion Default Dim";
        FashSetup_LT: Record "BET FN Fashion Setup";
        DimCode_L: Code[20];
        i: Integer;
    begin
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

    procedure FashDimCaptions(var DimCaption_P: array[10] of Text[100])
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

    procedure FashDimCapDescr(var DimCapDescr_P: array[10] of Text[100])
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

    local procedure BuildString(var DimCaption_P: array[10] of Text[100]; DimNo_P: Integer; DimCode_P: Code[20]; AddText_P: Text)
    var
        Dim_LT: Record "BET FN Fashion Dimensions";
    begin
        if AddText_P <> '' then
            if AddText_P[1] <> ' ' then
                AddText_P := ' ' + AddText_P;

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

