/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138655 "BET FN Dependency Matrix Tmplt"
{
    Caption = 'Dependency Matrix Template';
    DrillDownPageID = "BET FN Dependency Mtx Tmplts";
    LookupPageID = "BET FN Dependency Mtx Tmplts";
    PasteIsValid = true;
    DataClassification = CustomerContent;

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - table will be removed in future updates';

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(100; "Sales Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value';
            OptionCaption = 'Quantity,Sales Price';
            OptionMembers = Quantity,"Sales Price";
        }
        field(101; "Cost Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Value';
            OptionCaption = 'Quantity,Unit Price';
            OptionMembers = Quantity,"Unit Price";
        }
        field(102; Quantity; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            OptionCaption = 'Prices,Values';
            OptionMembers = Prices,Values;
        }
        field(103; "Sales Price"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Price';
            OptionCaption = 'Sales Value,Quantity';
            OptionMembers = "Sales Value",Quantity;
        }
        field(104; "Unit Price"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price';
            OptionCaption = 'Cost Value,Quantity';
            OptionMembers = "Cost Value",Quantity;
        }
        field(105; Margin; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Margin';
            OptionCaption = 'Sales Value,Cost Value';
            OptionMembers = "Sales Value","Cost Value";
        }
        field(200; "CiP Sales Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value';
            OptionCaption = 'Change in Prices,Sales Value incl. CiP';
            OptionMembers = "Change in Prices","Sales Value incl. CiP";
        }
        field(201; "CiP Change in Prices"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'CiP Change in Prices Value';
            OptionCaption = 'Sales Value,Sales Value incl. CiP';
            OptionMembers = "Sales Value","Sales Value incl. CiP";
        }
        field(202; "CiP Sales Value incl. CiP"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value incl. CiP';
            OptionCaption = 'Sales Value,Change in Prices';
            OptionMembers = "Sales Value","Change in Prices";
        }
        field(300; "Sales Value (Margin)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value (Margin)';
            OptionCaption = 'Cost Value,Margin';
            OptionMembers = "Cost Value",Margin;
        }
        field(301; "Cost Value (Margin)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Value (Margin)';
            OptionCaption = 'Sales Value,Margin';
            OptionMembers = "Sales Value",Margin;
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

    trigger OnModify()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        PlanDoc_LT.Reset();
        PlanDoc_LT.SetRange("Default Dependency Template", Code);
        if PlanDoc_LT.Find('-') then
            repeat
                PlanDoc_LT.Validate("Default Dependency Template", Code);
                PlanDoc_LT.Modify();
            until PlanDoc_LT.Next() = 0;
    end;
}

