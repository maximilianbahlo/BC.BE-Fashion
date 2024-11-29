/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079367 "BET FN Fashion Dimensions"
{
    // BEDAV USC 24.06.14 Fkt. GetFashDimCaption

    Caption = 'Fashion Dimensions';
    DrillDownPageId = "BET FN Fashion Dimensions";
    LookupPageId = "BET FN Fashion Dimensions";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
            trigger OnValidate()
            var
                BusUnit: Record "Business Unit";
                GLAcc: Record "G/L Account";
                Item: Record Item;
                Location: Record Location;
                CannotBeXOrPeriodErr: Label '%1 can not be %2, %3, %4, %5 or Period. These names are used internally by the system.', Comment = '%1, %2, %3, %4, %5';
                CodeLbl: Label 'Code';
                FilterLbl: Label 'Filter';
                PeriodLbl: Label 'Period';
            begin
                if (UpperCase(Code) = UpperCase(GLAcc.TableCaption())) or
                  (UpperCase(Code) = UpperCase(BusUnit.TableCaption())) or
                  (UpperCase(Code) = UpperCase(Item.TableCaption())) or
                  (UpperCase(Code) = UpperCase(Location.TableCaption())) or
                  (UpperCase(Code) = UpperCase(PeriodLbl))
                then
                    Error(CannotBeXOrPeriodErr, FieldCaption(Code), GLAcc.TableCaption(), BusUnit.TableCaption(), Item.TableCaption(), Location.TableCaption());

                UpdateText(Code, '', Name);
                UpdateText(Code, CodeLbl, "Code Caption");
                UpdateText(Code, FilterLbl, "Filter Caption");
            end;
        }
        field(2; Name; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Name.';
        }
        field(3; "Code Caption"; Text[30])
        {
            Caption = 'Code Caption';
            ToolTip = 'Specifies the Code Caption.';
        }
        field(4; "Filter Caption"; Text[30])
        {
            Caption = 'Filter Caption';
            ToolTip = 'Specifies the Filter Caption.';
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

    trigger OnDelete()
    var
        CodeIsUsedInFashionSetupErr: Label 'Code %1 is used in Fashion Setup.', Comment = '%1';
    begin
        FashionSetup_GT.Get();
        case Code of
            FashionSetup_GT.FDim1:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim2:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim3:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim4:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim5:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim6:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim7:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim8:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim9:
                Error(CodeIsUsedInFashionSetupErr, Code);
            FashionSetup_GT.FDim10:
                Error(CodeIsUsedInFashionSetupErr, Code);
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";

    procedure UpdateText(Code_P: Code[20]; AddText_P: Text[30]; var Text_P: Text[30])
    begin
        if Text_P = '' then begin
            Text_P := LowerCase(Code_P);
            Text_P[1] := Code_P[1];
            if AddText_P <> '' then
                Text_P := CopyStr(StrSubstNo('%1 %2', Text_P, AddText_P), 1, MaxStrLen(Text_P));
        end;
    end;

    procedure GetFashDimCaption(DimNo_P: Integer): Text
    var
        FashionDimensions_LT: Record "BET FN Fashion Dimensions";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRefFNSetup_LRR: RecordRef;
        DimensionLbl: Label 'Dimension';
    begin
        FashionSetup_LT.Get();
        RecRefFNSetup_LRR.GetTable(FashionSetup_LT);

        if Format(RecRefFNSetup_LRR.Field(FashionSetup_LT.FieldNo(FDim1) + DimNo_P - 1)) <> '' then begin
            FashionDimensions_LT.Get(Format(RecRefFNSetup_LRR.Field(FashionSetup_LT.FieldNo(FDim1) + DimNo_P - 1)));
            if FashionDimensions_LT.Name <> '' then
                exit(FashionDimensions_LT.Name)
            else
                exit(Format(RecRefFNSetup_LRR.Field(FashionSetup_LT.FieldNo(FDim1) + DimNo_P - 1)));
        end else
            exit(DimensionLbl + ' ' + Format(DimNo_P));
    end;
}

