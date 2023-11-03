/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079205 "BET FN Size Runs Total"
{
    // BEDAV USC 11.06.13 Felder 6..7 angelegt

    Caption = 'Size Runs Total';
    DataCaptionFields = "Code";
    LookupPageID = "BET FN Size Run List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "No. of Sizes"; Integer)
        {

            CalcFormula = count("BET FN Sizes Assigned" where("Size Run" = field(Code)));
            Caption = 'No. of Sizes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Size Run Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";

            trigger OnValidate()
            var
                SizeRunGroup_LT: Record "BET FN Size Run Group";
                TempSizesAssigned_LTT: Record "BET FN Sizes Assigned" temporary;
            begin
                if "Size Run Group" <> '' then begin
                    SizeRunGroup_LT.Get("Size Run Group");
                    SizeRunGroup_LT.CreateSizesAssignedComp(TempSizesAssigned_LTT, Code);
                    SizeRunGroup_LT.CheckSizeRunGroup(SizeRunGroup_LT, TempSizesAssigned_LTT);
                end;
            end;
        }
        field(6; "Short Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Short Description';
            Description = 'BEDAV USC 11.06.13';
        }
        field(7; "Size Run Group Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Group Sequence';
            Description = 'BEDAV USC 11.06.13';
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Size Run Group", "Size Run Group Sequence")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run", Code);
        SizesAssigned_LT.DeleteAll(true);
    end;
}

