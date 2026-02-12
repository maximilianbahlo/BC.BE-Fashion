/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
table 5079367 "BET FN Fashion Dimensions"
{

    Caption = 'Fashion Dimensions';
    DrillDownPageId = "BET FN Fashion Dimensions";
    LookupPageId = "BET FN Fashion Dimensions";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Business Unit" = r,
                      tabledata "G/L Account" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r;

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
                CannotBeXOrPeriodErr: Label '%1 can not be %2, %3, %4, %5 or Period. These Names are used internally by the system.', Comment = '%1, %2, %3, %4, %5';
                PeriodLbl: Label 'Period';
            begin
                if (UpperCase(Code) = UpperCase(GLAcc.TableCaption())) or
                  (UpperCase(Code) = UpperCase(BusUnit.TableCaption())) or
                  (UpperCase(Code) = UpperCase(Item.TableCaption())) or
                  (UpperCase(Code) = UpperCase(Location.TableCaption())) or
                  (UpperCase(Code) = UpperCase(PeriodLbl))
                then
                    Error(CannotBeXOrPeriodErr, FieldCaption(Code), GLAcc.TableCaption(), BusUnit.TableCaption(), Item.TableCaption(), Location.TableCaption());

                UpdateFields(Rec);
            end;
        }
        field(2; Name; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Name.';
            trigger OnValidate()
            var
            begin

                UpdateFields(Rec);
            end;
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
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
    begin

        BETFNFashionDimensionMgt.CheckFashionDimensionsDelete(Rec);
    end;


    [Obsolete('#35395 Moved to fuction "UpdateFields"', '25.2')]
    procedure UpdateText(Code_P: Code[20]; AddText_P: Text[30]; var Text_P: Text[30])
    begin
        if Text_P = '' then begin
            Text_P := LowerCase(Code_P);
            Text_P[1] := Code_P[1];
            if AddText_P <> '' then
                Text_P := CopyStr(StrSubstNo('%1 %2', Text_P, AddText_P), 1, MaxStrLen(Text_P));
        end;
    end;

    procedure UpdateFields(var BETFNFashionDimensions: Record "BET FN Fashion Dimensions")
    var
        CodeLbl: Label 'Code';
        FilterLbl: Label 'Filter';
    begin
        case true of
            BETFNFashionDimensions.Name <> '':
                begin
                    BETFNFashionDimensions."Code Caption" := CopyStr(BETFNFashionDimensions.Name, 1, MaxStrLen(BETFNFashionDimensions."Code Caption") - 1 - StrLen(CodeLbl)) + ' ' + CodeLbl;
                    BETFNFashionDimensions."Filter Caption" := CopyStr(BETFNFashionDimensions.Name, 1, MaxStrLen(BETFNFashionDimensions."Filter Caption") - 1 - StrLen(FilterLbl)) + ' ' + FilterLbl;
                end;
            BETFNFashionDimensions.Code <> '':
                begin
                    BETFNFashionDimensions."Code Caption" := CopyStr(BETFNFashionDimensions.Code, 1, 1) + LowerCase(CopyStr(BETFNFashionDimensions.Code, 2)) + ' ' + CodeLbl;
                    BETFNFashionDimensions."Filter Caption" := CopyStr(BETFNFashionDimensions.Code, 1, 1) + LowerCase(CopyStr(BETFNFashionDimensions.Code, 2)) + ' ' + FilterLbl;
                end;
        end;
    end;


    [Obsolete('#35395 Not used', '25.2')]
    procedure GetFashDimCaption(DimNo: Integer): Text
    var
        BETFNFashionDimensions: Record "BET FN Fashion Dimensions";
        BETFashionSetup: Record "BET FN Fashion Setup";
        RecRefFNSetup: RecordRef;
        DimensionLbl: Label 'Dimension';
    begin
        BETFashionSetup.Get();
        RecRefFNSetup.GetTable(BETFashionSetup);

        if Format(RecRefFNSetup.Field(BETFashionSetup.FieldNo(FDim1) + DimNo - 1)) <> '' then begin
            BETFNFashionDimensions.Get(Format(RecRefFNSetup.Field(BETFashionSetup.FieldNo(FDim1) + DimNo - 1)));
            if BETFNFashionDimensions.Name <> '' then
                exit(BETFNFashionDimensions.Name)
            else
                exit(Format(RecRefFNSetup.Field(BETFashionSetup.FieldNo(FDim1) + DimNo - 1)));
        end else
            exit(DimensionLbl + ' ' + Format(DimNo));
    end;
}

