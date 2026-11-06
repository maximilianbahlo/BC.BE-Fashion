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
            Caption = 'Actuals Previous Year';
            ToolTip = 'Specifies the actual sales quantity from the matching previous-year period.';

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
            ToolTip = 'Specifies a positive or negative correction added only to planned sales after comparing the forecast with outstanding sales orders.';
            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(15; "Plan Quantity Base"; Decimal)
        {
            Caption = 'Forecast Quantity';
            ToolTip = 'Specifies the forecast basis (sales basis + depot) without correction. The matrix forecast multiplies this basis by the planning factor. The previous-year mode determines whether the sales basis averages recent sales with matching previous-year actuals.';
        }
        field(16; "Actual Order Quantity"; Decimal)
        {
            Caption = 'Actual Order Quantity';
            ToolTip = 'Specifies outstanding sales demand used for planning. The current period includes overdue orders, while sales-order matrix cells show only the shipment period.';
        }
        field(17; "Planning Factor"; Decimal)
        {
            Caption = 'Planning Factor';
            ToolTip = 'Specifies the multiplier applied only to the forecast quantity before comparing it with outstanding sales orders and adding the correction.';

            trigger OnValidate()
            begin
                CalcPlanValue();
            end;
        }
        field(18; "Plan Sales Quantity"; Decimal)
        {
            Caption = 'Plan Sales Quantity';
            ToolTip = 'Specifies the full-period maximum of the rounded factored forecast and outstanding sales orders, plus correction, rounded to whole pieces. The current period includes overdue orders once. Only inventory projection deducts current actual sales from the forecast.';
        }
        field(19; "Init. Inventory"; Decimal)
        {
            Caption = 'Init. Inventory';
            ToolTip = 'Specifies posted inventory before a past period, actual inventory through the work date for the current period, or the previous projected closing inventory for a future period.';
        }
        field(20; "Closing Inventory"; Decimal)
        {
            Caption = 'Closing Inventory';
            ToolTip = 'Specifies posted inventory through the end of a past period, or projected inventory after remaining demand and expected receipts. Linked purchase orders and advices contribute the same receipt only once.';
        }
        field(21; "Plan Order Quantity"; Decimal)
        {
            Caption = 'Plan Order Quantity';
            ToolTip = 'Specifies the planned purchase order quantity for this period, rounded to whole pieces. Entry asks before clearing covered unprocessed plan orders in later periods, including manual quantities.';

            trigger OnValidate()
            var
                DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
            begin
                "Automatic Plan Order" := false;
                UpdateInventory(false);
                DispoPlanNOSMgt.CalcInventoryProjectionVariant(Rec, true);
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
        field(30; "Automatic Plan Order"; Boolean)
        {
            Caption = 'Automatic Plan Order';
            ToolTip = 'Identifies an unconfirmed legacy automatic quantity. It is not counted as a planned receipt; purchase quantities must be entered or explicitly calculated by the user.';
            Editable = false;
        }
        field(31; "Plan Order Processed"; Boolean)
        {
            Caption = 'Plan Order Processed';
            ToolTip = 'Specifies whether this planning line has already been used to create purchase order lines and must not resume automatic proposals.';
            Editable = false;
        }
        field(32; "Average Sales Quantity"; Decimal)
        {
            Caption = 'Average Sales Quantity';
            ToolTip = 'Specifies the unrounded average net sales over the selected calculation periods, including the optional current period through the work date.';
            Editable = false;
        }
        field(33; "Has Ref. Sales Entries"; Boolean)
        {
            Caption = 'Has Previous-Year Sales Data';
            ToolTip = 'Specifies whether the matching previous-year period has sales data, including entries whose net quantity is zero.';
            Editable = false;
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
        CalcPlanValue(true);
    end;

    internal procedure CalcPlanValue(UpdateInventoryProjection: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        CalcFields("Cust. Corr. Qty. Total");
        if "Line Type" = "Line Type"::SKU then begin
            "Plan Quantity Base" := "Average Sales Quantity";
            if "Has Ref. Sales Entries" then
                if DispoNOSHeader.Get("Document No.") then
                    if DispoNOSHeader."Previous Year Mode" = DispoNOSHeader."Previous Year Mode"::"Display and Calculate" then
                        "Plan Quantity Base" := ("Ref. Sales Quantity" + "Average Sales Quantity") / 2;
        end else
            "Plan Quantity Base" := "Ref. Sales Quantity";
        "Plan Quantity Base" := "Plan Quantity Base" + "Ref. Depot Quantity";
        "Plan Sales Quantity" := Round(GetForecastQuantity(), 1);
        if "Actual Order Quantity" > "Plan Sales Quantity" then
            "Plan Sales Quantity" := "Actual Order Quantity";
        "Plan Sales Quantity" += "Correction Quantity";
        UpdateInventory(UpdateInventoryProjection);
    end;

    internal procedure GetForecastQuantity() ForecastQuantity: Decimal
    begin
        CalcFields("Calc. Planning Factor");
        ForecastQuantity := "Plan Quantity Base" * "Calc. Planning Factor";
        OnAfterGetForecastQuantity(Rec, ForecastQuantity);
    end;

    local procedure UpdateInventory(UpdateInventoryProjection: Boolean)
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        "Plan Sales Quantity" := Round("Plan Sales Quantity", 1);
        if "Automatic Plan Order" and not "Plan Order Processed" then
            if ("End Date" <> 0D) and ("End Date" < WorkDate()) then
                "Plan Order Quantity" := 0;
        "Plan Order Quantity" := Round("Plan Order Quantity", 1);
        if UpdateInventoryProjection then
            DispoPlanNOSMgt.CalcInventoryProjectionVariant(Rec);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetForecastQuantity(DispoNOSLine: Record "Dispo NOS Line"; var ForecastQuantity: Decimal)
    begin
    end;
}
