/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232604 "BET FN Adv Txt Mgt Tab Cat"
{
    Caption = 'Text Management Table Categories assigned';
    DrillDownPageID = "BET FN Adv Txt Mgt Tabs Assgd";
    LookupPageID = "BET FN Adv Txt Mgt Tabs Assgd";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Caption = 'Category Code';
            TableRelation = "BET FN Advanced Text Mgt Cat";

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
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Section Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Section Type';
            OptionCaption = 'Header,Line,Footer';
            OptionMembers = Header,Line,Footer;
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
            DataClassification = CustomerContent;
            Caption = 'Sales Quote';
        }
        field(102; "Sales Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Invoice';
        }
        field(103; "Sales Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order';
        }
        field(104; "Sales Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Credit Memo';
        }
        field(105; "Sales Blanket Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Blanket Order';
        }
        field(106; "Sales Return Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Return Order';
        }
        field(107; "Prepmt. Sales Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Sales Invoice';
        }
        field(108; "Prepmt. Sales Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Sales Credit Memo';
        }
        field(201; "Purchase Quote"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Quote';

            trigger OnValidate()
            begin
                if "Purchase Quote" then
                    NoResourcePurch();
            end;
        }
        field(202; "Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Invoice';

            trigger OnValidate()
            begin
                if "Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(203; "Purchase Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order';

            trigger OnValidate()
            begin
                if "Purchase Order" then
                    NoResourcePurch();
            end;
        }
        field(204; "Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Credit Memo';

            trigger OnValidate()
            begin
                if "Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(205; "Purchase Blanket Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Blanket Order';

            trigger OnValidate()
            begin
                if "Purchase Blanket Order" then
                    NoResourcePurch();
            end;
        }
        field(206; "Purchase Return Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Return Order';

            trigger OnValidate()
            begin
                if "Purchase Return Order" then
                    NoResourcePurch();
            end;
        }
        field(207; "Prepmt. Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Purchase Invoice';

            trigger OnValidate()
            begin
                if "Prepmt. Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(208; "Prepmt. Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Purchase Credit Memo';

            trigger OnValidate()
            begin
                if "Prepmt. Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(301; Reminder; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reminder';
        }
        field(302; "Delivery Reminder"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Reminder';
        }
        field(303; "Finance Charge Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finance Charge Memo';
        }
        field(304; "Service Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Order';
        }
        field(305; "Service Quote"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Quote';
        }
        field(306; "Service Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Invoice';
        }
        field(307; "Service Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Credit Memo';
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

