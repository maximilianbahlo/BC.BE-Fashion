namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.CRM.Team;
using Microsoft.Finance.Currency;
using Microsoft.Foundation.Navigate;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Customer;
using Microsoft.Sales.History;
using System.Security.AccessControl;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Posting;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595072 CommissionEntry
{
    // [commission]
    // 

    Caption = 'Commission Entry';
    DrillDownPageId = CommissionEntries;
    LookupPageId = CommissionEntries;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata CommissionEntry = r,
        tabledata "User" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Document Type"; Enum "Item Ledger Document Type")
        {
            Caption = 'Document Type';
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
            AutoFormatType = 0;
        }
        field(6; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code (Document)";
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(7; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            ToolTip = 'Specifies the Amount (LCY).';
            AutoFormatType = 0;
        }
        field(8; "Amount Including VAT (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            AutoFormatExpression = "Currency Code (Document)";
            Caption = 'Amount Including VAT (LCY)';
            ToolTip = 'Specifies the Amount Including VAT (LCY).';
        }
        field(9; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
            AutoFormatType = 0;
        }
        field(10; "Discount Amount (LCY)"; Decimal)
        {
            Caption = 'Discount Amount (LCY)';
            AutoFormatType = 0;
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
            AutoFormatType = 0;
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
        field(14; "Commission Rate"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission %.';
            AutoFormatType = 0;
        }
        field(15; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(16; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "Commission";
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
            AutoFormatType = 0;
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
        field(27; "Original Commission Rate"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission %.';
            AutoFormatType = 0;
        }
        field(28; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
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
            TableRelation = "Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(37; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the document date of the posted source document.';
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
            TableRelation = CommissionCalculationHeader;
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
            AutoFormatType = 0;
        }
        field(112; "Discount Rate"; Decimal)
        {
            Caption = 'Discount %';
            AutoFormatType = 0;
        }
        field(113; "Disc. Amount Incl. VAT (LCY)"; Decimal)
        {
            Caption = 'Disc. Amount Incl. VAT (LCY)';
            AutoFormatType = 0;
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
        }
        key(Key5; "Agent No.", "Commission captured", "Document Type", "Document No.", "Document Line No.")
        {
            Enabled = false;
            SumIndexFields = Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)", "Discount Amount", "Discount Amount (LCY)";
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
        CommissionEntry: Record CommissionEntry;
        User: Record User;
    begin
        "Creating Date" := CurrentDateTime();
        User.SetLoadFields("User Name");
        if User.Get(UserSecurityId()) then
            "Created by" := User."User Name";

        CommissionEntry.Reset();
        CommissionEntry.SetLoadFields("Entry No.");
        if CommissionEntry.FindLast() then
            "Entry No." := CommissionEntry."Entry No." + 1;
    end;
}

