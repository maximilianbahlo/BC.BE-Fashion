/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079346 "BET FN Stock Depr Age Group"
{
    Caption = 'Stockt. Depr. Age Group';
    DrillDownPageId = "BET FN Stocktaking Age Group";
    LookupPageId = "BET FN Stocktaking Age Group";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Stock Depr Age Group" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
            trigger OnValidate()
            begin
                CheckDate(Rec);
            end;
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
            trigger OnValidate()
            var
                EndingDateMustBeBiggerThanStartingDateErr: Label 'Ending date has to be bigger than Starting Date.';
            begin
                if "End Date" <> 0D then begin
                    TestField("Start Date");
                    if "End Date" < "Start Date" then
                        Error(EndingDateMustBeBiggerThanStartingDateErr);
                end;
            end;
        }
        field(5; "Depreciation %"; Decimal)
        {
            Caption = 'Depreciation %';
            ToolTip = 'Specifies the Depreciation %.';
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

    procedure CheckDate(AgeGroup_PT: Record "BET FN Stock Depr Age Group")
    var
        AgeGroup_LT: Record "BET FN Stock Depr Age Group";
        DateIsAlreadyInPeriodErr: Label 'Date is already in period %1.', Comment = '%1';
    begin
        if AgeGroup_PT."Start Date" <> 0D then begin
            AgeGroup_LT.Reset();
            AgeGroup_LT.SetFilter("Start Date", '..%1', AgeGroup_PT."Start Date");
            AgeGroup_LT.SetFilter("End Date", '%1..', AgeGroup_PT."Start Date");
            if AgeGroup_LT.FindFirst() then
                Error(DateIsAlreadyInPeriodErr, AgeGroup_LT.Code);
        end;
    end;
}

