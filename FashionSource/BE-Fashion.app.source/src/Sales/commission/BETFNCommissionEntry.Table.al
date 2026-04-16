/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079324 "BET FN Commission Entry"
{
    // [commission]
    // 

    Caption = 'Commission Entry';
    DrillDownPageId = "BET FN Commission Entries";
    LookupPageId = "BET FN Commission Entries";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Commission Entry" = r,
                      tabledata "User" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ',Sales Invoice,Sales Credit Memo,Purchase Invoice,Purchase Credit Memo';
            OptionMembers = ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo";
            ToolTip = 'Specifies the Document Type.';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = if ("Document Type" = const("Sales Invoice")) "Sales Invoice Header"
            else
            if ("Document Type" = const("Sales Credit Memo")) "Sales Cr.Memo Header";
            ToolTip = 'Specifies the Document No.';
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            ToolTip = 'Specifies the Document Line No.';
        }
        field(5; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(6; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(7; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(8; "Amount Including VAT (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount Including VAT (LCY)';
            ToolTip = 'Specifies the Amount Including VAT (LCY).';
        }
        field(9; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
        }
        field(10; "Discount Amount (LCY)"; Decimal)
        {
            Caption = 'Discount Amount (LCY)';
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
        }
        field(12; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(13; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(14; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission %.';
        }
        field(15; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(16; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
        }
        field(17; "Currency Code (Document)"; Code[10])
        {
            Caption = 'Currency Code (Document)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (Document).';
        }
        field(18; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(19; "Sell-To Customer No."; Code[20])
        {
            Caption = 'Sell-To Customer No.';
            ToolTip = 'Specifies the Sell-To Customer No.';
        }
        field(20; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(21; "Currency Factor (Document)"; Decimal)
        {
            Caption = 'Currency Factor (Document)';
            DecimalPlaces = 0 : 15;
        }
        field(23; "Sell-to Customer Name"; Text[100])
        {

            CalcFormula = lookup(Customer.Name where("No." = field("Sell-To Customer No.")));
            Caption = 'Sell-to Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sell-to Customer Name.';
        }
        field(25; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            ToolTip = 'Specifies the Source Document No.';
        }
        field(26; "Source Order Date"; Date)
        {
            Caption = 'Source Order Date';
            ToolTip = 'Specifies the Source Order Date.';
        }
        field(27; "Original Commission %"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission %.';
        }
        field(28; "Original Commission Code"; Code[10])
        {
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Original Commission Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35780 - Field Removed - Use Original Commission Code 20 instead';
            ObsoleteTag = '26.2';
        }
        field(29; "Sales Person"; Code[20])
        {
            Caption = 'Sales Person';
            Editable = false;
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(30; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(31; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(32; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(33; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(34; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(35; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(36; "Original Commission Code 20"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(100; "Created by"; Code[50])
        {
            Caption = 'Created by';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the creation user.';
        }
        field(101; "Creating Date"; DateTime)
        {
            Caption = 'Creating Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(102; "Commission captured"; Boolean)
        {
            Caption = 'Commission captured';
            ToolTip = 'Specifies the captured Commission.';
        }
        field(103; "Commission Calculation No."; Code[20])
        {
            Caption = 'Commission Calculation No.';
            TableRelation = "BET FN Commission Calcu Hdr";
            ToolTip = 'Specifies the Commission Calculation No.';
        }
        field(104; "Com. Calculation Line No."; Integer)
        {
            Caption = 'Commission Calculation Line No.';
            ToolTip = 'Specifies the Commission Calculation Line No.';
        }
        field(105; "Commission posted"; Boolean)
        {
            Caption = 'Commission posted';
        }
        field(106; "Document Comm. Blocked"; Boolean)
        {
            Caption = 'Document Commission Blocked';
        }
        field(111; "Discount Amount Including VAT"; Decimal)
        {
            Caption = 'Discount Amount Including VAT';
        }
        field(112; "Discount %"; Decimal)
        {
            Caption = 'Discount %';
        }
        field(113; "Disc. Amount Incl. VAT (LCY)"; Decimal)
        {
            Caption = 'Disc. Amount Incl. VAT (LCY)';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Commission captured")
        {
        }
        key(Key3; "Agent No.")
        {
        }
        key(Key4; "Document Type", "Document No.", "Document Line No.")
        {
            Enabled = false;
            SumIndexFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
            ObsoleteState = Removed;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "Key6" instead.';
            ObsoleteTag = '25.1';
        }
        key(Key5; "Agent No.", "Commission captured", "Document Type", "Document No.", "Document Line No.")
        {
            Enabled = false;
            SumIndexFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
            ObsoleteState = Removed;
            ObsoleteReason = '#32766 Pending removal - key will be removed in the future. Use key "Key7" instead.';
            ObsoleteTag = '25.1';
        }
        key(Key6; "Document No.", "Document Type", "Document Line No.")
        {
            IncludedFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
        }
        key(Key7; "Agent No.", "Commission captured", "Document No.", "Document Type", "Document Line No.")
        {
            IncludedFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Document No.", "Sell-To Customer No.")
        {
        }
    }

    trigger OnInsert()
    var
        CommissionEntry_LT: Record "BET FN Commission Entry";
        User: Record User;
    begin
        "Creating Date" := CurrentDateTime();
        User.Get(UserSecurityId());
        "Created by" := User."User Name";

        CommissionEntry_LT.Reset();
        if CommissionEntry_LT.FindLast() then;
        "Entry No." := CommissionEntry_LT."Entry No." + 1;
    end;
}

