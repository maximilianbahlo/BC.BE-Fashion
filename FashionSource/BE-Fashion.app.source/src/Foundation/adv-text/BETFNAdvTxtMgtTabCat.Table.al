/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232604 "BET FN Adv Txt Mgt Tab Cat"
{
    Caption = 'Text Management Table Categories assigned';
    DrillDownPageId = "BET FN Adv Txt Mgt Tabs Assgd";
    LookupPageId = "BET FN Adv Txt Mgt Tabs Assgd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Advanced Text Mgt Cat" = r;

    fields
    {
        field(1; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            TableRelation = "BET FN Advanced Text Mgt Tab";

            trigger OnValidate()
            begin
                if "Source Table" = Database::Resource then begin
                    "Purchase Quote" := false;
                    "Purchase Invoice" := false;
                    "Purchase Order" := false;
                    "Purchase Credit Memo" := false;
                    "Purchase Blanket Order" := false;
                    "Purchase Return Order" := false;
                    "Prepmt. Purchase Invoice" := false;
                    "Prepmt. Purchase Credit Memo" := false;
                end;
            end;
        }
        field(2; "Category Code"; Code[10])
        {
            Caption = 'Category Code';
            TableRelation = "BET FN Advanced Text Mgt Cat";
            ToolTip = 'Specifies the Category Code.';
            trigger OnValidate()
            var
                AdvancedTextMgtCategory_LT: Record "BET FN Advanced Text Mgt Cat";
            begin
                if AdvancedTextMgtCategory_LT.Get("Category Code") then
                    Description := AdvancedTextMgtCategory_LT.Description;
            end;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Section Type"; Option)
        {
            Caption = 'Section Type';
            OptionCaption = 'Header,Line,Footer';
            OptionMembers = Header,Line,Footer;
            ToolTip = 'Specifies the Section Type.';
        }
        field(5; "Category Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Advanced Text Mgt Cat".Description where(Code = field("Category Code")));
            Caption = 'Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Sales Quote"; Boolean)
        {
            Caption = 'Sales Quote';
            ToolTip = 'Specifies if text will be printed on a Sales Quote.';
        }
        field(102; "Sales Invoice"; Boolean)
        {
            Caption = 'Sales Invoice';
            ToolTip = 'Specifies if text will be printed on a Sales Invoice.';
        }
        field(103; "Sales Order"; Boolean)
        {
            Caption = 'Sales Order';
            ToolTip = 'Specifies if text will be printed on a Sales Order.';
        }
        field(104; "Sales Credit Memo"; Boolean)
        {
            Caption = 'Sales Credit Memo';
            ToolTip = 'Specifies if text will be printed on a Sales Credit Memo.';
        }
        field(105; "Sales Blanket Order"; Boolean)
        {
            Caption = 'Sales Blanket Order';
            ToolTip = 'Specifies if text will be printed on a Sales Blanket Order.';
        }
        field(106; "Sales Return Order"; Boolean)
        {
            Caption = 'Sales Return Order';
            ToolTip = 'Specifies if text will be printed on a Sales Return Order.';
        }
        field(107; "Prepmt. Sales Invoice"; Boolean)
        {
            Caption = 'Prepmt. Sales Invoice';
            ToolTip = 'Specifies if text will be printed on a Prepayment Sales Invoice.';
        }
        field(108; "Prepmt. Sales Credit Memo"; Boolean)
        {
            Caption = 'Prepmt. Sales Credit Memo';
            ToolTip = 'Specifies if text will be printed on a Prepayment Sales Credit Memo.';
        }
        field(201; "Purchase Quote"; Boolean)
        {
            Caption = 'Purchase Quote';
            ToolTip = 'Specifies if text will be printed on a Purchase Quote.';
            trigger OnValidate()
            begin
                if "Purchase Quote" then
                    NoResourcePurch();
            end;
        }
        field(202; "Purchase Invoice"; Boolean)
        {
            Caption = 'Purchase Invoice';
            ToolTip = 'Specifies if text will be printed on a Purchase Invoice.';
            trigger OnValidate()
            begin
                if "Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(203; "Purchase Order"; Boolean)
        {
            Caption = 'Purchase Order';
            ToolTip = 'Specifies if text will be printed on a Purchase Order.';
            trigger OnValidate()
            begin
                if "Purchase Order" then
                    NoResourcePurch();
            end;
        }
        field(204; "Purchase Credit Memo"; Boolean)
        {
            Caption = 'Purchase Credit Memo';
            ToolTip = 'Specifies if text will be printed on a Purchase Credit Memo.';
            trigger OnValidate()
            begin
                if "Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(205; "Purchase Blanket Order"; Boolean)
        {
            Caption = 'Purchase Blanket Order';
            ToolTip = 'Specifies if text will be printed on a Purchase Blanket Order.';
            trigger OnValidate()
            begin
                if "Purchase Blanket Order" then
                    NoResourcePurch();
            end;
        }
        field(206; "Purchase Return Order"; Boolean)
        {
            Caption = 'Purchase Return Order';
            ToolTip = 'Specifies if text will be printed on a Purchase Return Order.';
            trigger OnValidate()
            begin
                if "Purchase Return Order" then
                    NoResourcePurch();
            end;
        }
        field(207; "Prepmt. Purchase Invoice"; Boolean)
        {
            Caption = 'Prepmt. Purchase Invoice';
            ToolTip = 'Specifies if text will be printed on a Prepayment Purchase Invoice.';
            trigger OnValidate()
            begin
                if "Prepmt. Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(208; "Prepmt. Purchase Credit Memo"; Boolean)
        {
            Caption = 'Prepmt. Purchase Credit Memo';
            ToolTip = 'Specifies if text will be printed on a Prepayment Purchase Credit Memo.';
            trigger OnValidate()
            begin
                if "Prepmt. Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(301; Reminder; Boolean)
        {
            Caption = 'Reminder';
            ToolTip = 'Specifies if text will be printed on a Reminder.';
        }
        field(302; "Delivery Reminder"; Boolean)
        {
            Caption = 'Delivery Reminder';
            ToolTip = 'Specifies if text will be printed on a Delivery Reminder.';
        }
        field(303; "Finance Charge Memo"; Boolean)
        {
            Caption = 'Finance Charge Memo';
            ToolTip = 'Specifies if text will be printed on a Finance Charge Memo.';
        }
        field(304; "Service Order"; Boolean)
        {
            Caption = 'Service Order';
            ToolTip = 'Specifies if text will be printed on a Service Order.';
        }
        field(305; "Service Quote"; Boolean)
        {
            Caption = 'Service Quote';
            ToolTip = 'Specifies if text will be printed on a Service Quote.';
        }
        field(306; "Service Invoice"; Boolean)
        {
            Caption = 'Service Invoice';
            ToolTip = 'Specifies if text will be printed on a Service Invoice.';
        }
        field(307; "Service Credit Memo"; Boolean)
        {
            Caption = 'Service Credit Memo';
            ToolTip = 'Specifies if text will be printed on a Service Credit Memo.';
        }
    }

    keys
    {
        key(Key1; "Source Table", "Category Code", "Section Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure NoResourcePurch()
    var
        YouCannotPurchaseResourcesErr: Label 'You cannot purchase resources.';
    begin
        if "Source Table" = Database::Resource then
            Error(YouCannotPurchaseResourcesErr);
    end;
}

