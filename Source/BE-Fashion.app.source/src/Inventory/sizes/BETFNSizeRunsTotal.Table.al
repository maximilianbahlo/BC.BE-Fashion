/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079205 "BET FN Size Runs Total"
{

    Caption = 'Size Runs Total';
    DataCaptionFields = "Code";
    LookupPageId = "BET FN Size Run List";
    DrillDownPageId = "BET FN Size Run List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Size Run Group" = r,
                      tabledata "BET FN Sizes Assigned" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "No. of Sizes"; Integer)
        {

            CalcFormula = count("BET FN Sizes Assigned" where("Size Run" = field(Code)));
            Caption = 'No. of Sizes';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Sizes.';
        }
        field(5; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            TableRelation = "BET FN Size Run Group";
            ToolTip = 'Specifies the Size Run Group.';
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
            Caption = 'Short Description';
            ToolTip = 'Specifies the Short Description.';
        }
        field(7; "Size Run Group Sequence"; Integer)
        {
            Caption = 'Size Run Group Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the Size Run Group Sequence.';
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

