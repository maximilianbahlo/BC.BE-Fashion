namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Customer;
table 5232590 "Dispo NOS Line"
{
    DataClassification = CustomerContent;
    Caption = 'Dispo NOS Line';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Dispo NOS Header";
            ToolTip = 'Specifies the number of the related Dispo NOS planning document.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the unique line number within the document.';
        }
        field(3; "Line Type"; Enum "Dispo NOS Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies which type of planning line this is.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item number for which NOS planning is performed.';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the item variant code for the planning line.';
        }
        field(6; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the customer number for customer-level detail lines.';
        }
        field(7; "Period No."; Integer)
        {
            Caption = 'Period No.';
            ToolTip = 'Specifies the sequential period number within the planning horizon (1 = first period).';
        }
        field(8; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date of the period for which the planning line is relevant.';
        }
        field(9; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date of the period for which the planning line is relevant.';
        }
        field(10; "Qty. Per Whse. Rcpt. Box"; Decimal)
        {
            Caption = 'Qty. Per Whse. Rcpt. Box';
            ToolTip = 'Specifies the quantity per warehouse receipt box for this item variant.';
            DecimalPlaces = 0 : 5;
        }
        field(11; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour code for the NOS planning line.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."), NOS = const(true));
        }
        field(12; "Ref. Sales Quantity"; Decimal)
        {
            Caption = 'Ref. Sales Quantity';
            ToolTip = 'Specifies the reference sales quantity from historical data used as basis for planning.';

            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(13; "Ref. Depot Quantity"; Decimal)
        {
            Caption = 'Ref. Depot Quantity';
            ToolTip = 'Specifies the reference depot quantity included in the planning calculation.';
            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(14; "Correction Quantity"; Decimal)
        {
            Caption = 'Correction Quantity';
            ToolTip = 'Specifies a manual correction quantity to adjust the planned values.';
            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(15; "Plan Quantity Base"; Decimal)
        {
            Caption = 'Plan Quantity Base';
            ToolTip = 'Specifies the base planned quantity (reference sales + depot + correction) before applying the planning factor.';
        }
        field(16; "Actual Order Quantity"; Decimal)
        {
            Caption = 'Actual Order Quantity';
            ToolTip = 'Specifies the actual sales order quantity for this period.';
        }
        field(17; "Planning Factor"; Decimal)
        {
            Caption = 'Planning Factor';
            ToolTip = 'Specifies the planning factor multiplier applied to the base quantity to calculate planned sales.';

            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(18; "Plan Sales Quantity"; Decimal)
        {
            Caption = 'Plan Sales Quantity';
            ToolTip = 'Specifies the planned sales quantity for this period (base quantity multiplied by planning factor).';
        }
        field(19; "Init. Inventory"; Decimal)
        {
            Caption = 'Init. Inventory';
            ToolTip = 'Specifies the starting inventory at the beginning of this planning period.';
        }
        field(20; "Closing Inventory"; Decimal)
        {
            Caption = 'Closing Inventory';
            ToolTip = 'Specifies the projected closing inventory at the end of this planning period.';
        }
        field(21; "Plan Order Quantity"; Decimal)
        {
            Caption = 'Plan Order Quantity';
            ToolTip = 'Specifies the planned purchase order quantity to be ordered for this period.';

            trigger OnValidate()
            begin
                UpdateInventory();
            end;
        }
        field(22; "Plan Receipt Quantity"; Decimal)
        {
            Caption = 'Plan Receipt Quantity';
            ToolTip = 'Specifies the planned receipt quantity expected to arrive during this period.';
        }
        field(23; "Purch. Order Quantity"; Decimal)
        {
            Caption = 'Purch. Order Quantity';
            ToolTip = 'Specifies the quantity on existing purchase orders expected to be received in this period.';
        }
        field(24; "Hist. Factor"; Decimal)
        {
            Caption = 'Hist. Factor';
            ToolTip = 'Specifies the historical factor calculated from past sales data.';
        }
        field(25; "Cust. Corr. Qty. Total"; Decimal)
        {
            Caption = 'Cust. Corr. Qty. Total';
            FieldClass = FlowField;
            CalcFormula = sum("Dispo NOS Line"."Correction Quantity" where("Document No." = field("Document No."), "Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Colour Code" = field("Colour Code"), "Start Date" = field("Start Date"), "Line Type" = const(Customer)));
            ToolTip = 'Specifies the sum of correction quantities from all customer detail lines for this item/period.';
            Editable = false;
        }
        field(26; "Calc. Planning Factor"; Decimal)
        {
            Caption = 'Calc. Planning Factor';
            FieldClass = FlowField;
            CalcFormula = max("Dispo NOS Line"."Planning Factor" where("Document No." = field("Document No."), "Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Colour Code" = field("Colour Code"), "Line Type" = const(SKU)));
            ToolTip = 'Specifies the calculated planning factor derived from the SKU-level lines.';
            Editable = false;
        }
        field(27; "Ref. Cust. Sales Quantity"; Decimal)
        {
            Caption = 'Ref. Cust. Sales Quantity';
            FieldClass = FlowField;
            CalcFormula = sum("Dispo NOS Line"."Ref. Sales Quantity" where("Document No." = field("Document No."), "Item No." = field("Item No."), "Variant Code" = field("Variant Code"), "Colour Code" = field("Colour Code"), "Start Date" = field("Start Date"), "Line Type" = const(Customer)));
            ToolTip = 'Specifies the sum of reference sales quantities from all customer detail lines for this item/period.';
            Editable = false;
        }
        field(28; "Comparison Colour Code"; Code[35])
        {
            Caption = 'Comparison Colour Code';
            ToolTip = 'Specifies the comparison colour used as fallback for historical sales data.';
        }
        field(29; "Advice Quantity"; Decimal)
        {
            Caption = 'Advice Quantity';
            ToolTip = 'Specifies the advice (Avis) quantity from open purchase advices expected to be received in this period.';
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date")
        {
            SumIndexFields = "Plan Sales Quantity";
        }
        key(Key3; "Customer No.", "Start Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Item No.", "Colour Code", "Variant Code", "Line Type", "Start Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key5; "Document No.", "Item No.", "Variant Code", "Colour Code", "Start Date", "Line Type")
        {
            SumIndexFields = "Correction Quantity";
        }
    }

    procedure CalcPlanValue()
    begin
        CalcFields("Cust. Corr. Qty. Total", "Calc. Planning Factor");
        "Plan Quantity Base" := "Ref. Sales Quantity"
                                + "Ref. Depot Quantity"
                                + "Correction Quantity";
        "Plan Sales Quantity" := "Plan Quantity Base" * "Calc. Planning Factor";
        UpdateInventory();
    end;

    local procedure UpdateInventory()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(Rec);
    end;
}
