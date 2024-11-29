/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138655 "BET FN Dependency Matrix Tmplt"
{
    Caption = 'Dependency Matrix Template';
    DrillDownPageId = "BET FN Dependency Mtx Tmplts";
    LookupPageId = "BET FN Dependency Mtx Tmplts";
    PasteIsValid = true;
    DataClassification = CustomerContent;

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - table will be removed in future updates';

    fields
    {
        field(1; "Code"; Code[20])
        {
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(100; "Sales Value"; Option)
        {
            Caption = 'Sales Value';
            OptionCaption = 'Quantity,Sales Price';
            OptionMembers = Quantity,"Sales Price";
            ToolTip = 'Specifies the Sales Value.';
        }
        field(101; "Cost Value"; Option)
        {
            Caption = 'Cost Value';
            OptionCaption = 'Quantity,Unit Price';
            OptionMembers = Quantity,"Unit Price";
            ToolTip = 'Specifies the Cost Value.';
        }
        field(102; Quantity; Option)
        {
            Caption = 'Quantity';
            OptionCaption = 'Prices,Values';
            OptionMembers = Prices,Values;
            ToolTip = 'Specifies the Quantity.';
        }
        field(103; "Sales Price"; Option)
        {
            Caption = 'Sales Price';
            OptionCaption = 'Sales Value,Quantity';
            OptionMembers = "Sales Value",Quantity;
            ToolTip = 'Specifies the Sales Price.';
        }
        field(104; "Unit Price"; Option)
        {
            Caption = 'Unit Price';
            OptionCaption = 'Cost Value,Quantity';
            OptionMembers = "Cost Value",Quantity;
            ToolTip = 'Specifies the Unit Price.';
        }
        field(105; Margin; Option)
        {
            Caption = 'Margin';
            OptionCaption = 'Sales Value,Cost Value';
            OptionMembers = "Sales Value","Cost Value";
            ToolTip = 'Specifies the Margin.';
        }
        field(200; "CiP Sales Value"; Option)
        {
            Caption = 'Sales Value';
            OptionCaption = 'Change in Prices,Sales Value incl. CiP';
            OptionMembers = "Change in Prices","Sales Value incl. CiP";
            ToolTip = 'Specifies the CiP Sales Value.';
        }
        field(201; "CiP Change in Prices"; Option)
        {
            Caption = 'CiP Change in Prices Value';
            OptionCaption = 'Sales Value,Sales Value incl. CiP';
            OptionMembers = "Sales Value","Sales Value incl. CiP";
            ToolTip = 'Specifies the CiP Change in Prices.';
        }
        field(202; "CiP Sales Value incl. CiP"; Option)
        {
            Caption = 'Sales Value incl. CiP';
            OptionCaption = 'Sales Value,Change in Prices';
            OptionMembers = "Sales Value","Change in Prices";
            ToolTip = 'Specifies the CiP Sales Value incl. CiP.';
        }
        field(300; "Sales Value (Margin)"; Option)
        {
            Caption = 'Sales Value (Margin)';
            OptionCaption = 'Cost Value,Margin';
            OptionMembers = "Cost Value",Margin;
            ToolTip = 'Specifies the Sales Value (Margin).';
        }
        field(301; "Cost Value (Margin)"; Option)
        {
            Caption = 'Cost Value (Margin)';
            OptionCaption = 'Sales Value,Margin';
            OptionMembers = "Sales Value",Margin;
            ToolTip = 'Specifies the Cost Value (Margin).';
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

