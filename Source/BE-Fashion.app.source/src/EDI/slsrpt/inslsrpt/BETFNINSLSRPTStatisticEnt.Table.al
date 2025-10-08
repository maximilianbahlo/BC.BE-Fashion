/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407724 "BET FN IN SLSRPT Statistic Ent"
{
    Caption = 'IN SLSRPT Statistic Entry';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN IN SLSRPT Stat Ent List";
    DrillDownPageId = "BET FN IN SLSRPT Stat Ent List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN IN SLSRPT Statistic Ent" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the value of the Entry No. field.';
        }
        field(2; "Statistic Only"; Boolean)
        {
            Caption = 'Statistic Only';
            ToolTip = 'Specifies the value of the Statistic Only field.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the value of the Posting Date field.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(5; "IN SLSRPT Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN SLSRPT Header"."No.";
            ToolTip = 'Specifies the value of the Document No. field.';
        }
        field(6; "IN SLSRPT Line No."; Integer)
        {
            Caption = 'Line No.';
            TableRelation = "BET FN IN SLSRPT Line"."Line No." where("Document No." = field("IN SLSRPT Document No."));
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(7; "IN SLSPRT Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the value of the Position No. field.';
        }
        field(9; "Destination Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the value of the Document Type field.';
        }
        field(10; "Destination Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." where("Document Type" = field("Destination Document Type"));
            ToolTip = 'Specifies the value of the Document No. field.';
        }
        field(11; "Destination Line No."; Integer)
        {
            Caption = 'Destination Line No.';
            ToolTip = 'Specifies the value of the Destination Line No. field.';
        }
        field(12; "Sales Period Beginning"; Date)
        {
            Caption = 'Sales Period Beginning (int.)';
            ToolTip = 'Specifies the value of the Sales Period Beginning (int.) field.';
        }
        field(13; "Sales Period End"; Date)
        {
            Caption = 'Sales Period End (internal)';
            ToolTip = 'Specifies the value of the Sales Period End (internal) field.';
        }
        field(14; "Sales Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity (internal)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the value of the Sales Quantity (internal) field.';
        }
        field(15; "Realized Sales Price (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Realized Sales Price (LCY)';
            ToolTip = 'Specifies the value of the Realized Sales Price (LCY) field.';
        }
        field(16; "Original Sales Price (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Original Sales Price (LCY)';
            ToolTip = 'Specifies the value of the Original Sales Price (LCY) field.';
        }
        field(17; "Discount Amount Gross (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Discount Amount Gross (LCY)';
            ToolTip = 'Specifies the value of the Discount Amount Gross (LCY) field.';
        }
        field(18; "Amount Gross (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Amount Gross (LCY)';
            ToolTip = 'Specifies the value of the Amount Gross (LCY) field.';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Variant Code field.';
        }
        field(22; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Size Run Code field.';
        }
        field(23; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(24; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Colour Code field.';
        }
        field(25; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code;
            ToolTip = 'Specifies the value of the EAN Code field.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by GTIN. Swtich to the new field Immediately.';
            ObsoleteTag = '26.3';
        }
        field(37; GTIN; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the value of the GTIN field.';
        }
        field(26; "Item Layout"; Code[10])
        {
            Caption = 'Item Layout';
            ToolTip = 'Specifies the value of the Item Layout field.';
        }
        field(27; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the value of the Sell-to Customer No. field.';
        }
        field(28; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the value of the Bill-to Customer No. field.';
        }
        field(29; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the value of the Currency Code field.';
        }
        field(30; "Realized Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Realized Sales Price';
            ToolTip = 'Specifies the value of the Realized Sales Price field.';
        }
        field(31; "Original Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Original Sales Price';
            ToolTip = 'Specifies the value of the Original Sales Price field.';
        }
        field(32; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            Editable = false;
            MinValue = 0;
            ToolTip = 'Specifies the value of the Currency Factor field.';
        }
        field(33; Canceled; Boolean)
        {
            Caption = 'Canceled for BI';
            ToolTip = 'Specifies the value of the Canceled for BI field.';
            trigger OnValidate()
            begin
                //HB SKe 22.02.16.. Ticket #1853
                if Canceled then begin
                    "Cancel User" := BETFNHelpersGeneral.ReturnUserId();
                    "Cancel Date" := Today();
                    "Cancel Time" := Time();
                end;
                //..HB SKe 22.02.16
            end;
        }
        field(34; "Cancel User"; Code[50])
        {
            Caption = 'Canceled (User)';
            Editable = false;
            ToolTip = 'Specifies the value of the Canceled (User) field.';
        }
        field(35; "Cancel Date"; Date)
        {
            Caption = 'Canceled (Date)';
            Editable = false;
            ToolTip = 'Specifies the value of the Canceled (Date) field.';
        }
        field(36; "Cancel Time"; Time)
        {
            Caption = 'Canceled (Time())';
            ToolTip = 'Specifies the value of the Canceled (Time) field.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Sell-to Customer No.", "Item No.", "Variant Code", "Sales Period Beginning")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure GetSLSRPTQty(var ReplenishmentLine_PTT: Record "BET FN Replenishment Line" temporary; LastInventoryReportDate_P: Date): Decimal
    var
        INSLSRPTStatisticEntry_LT: Record "BET FN IN SLSRPT Statistic Ent";
    begin
        //HB TJ 04.11.15
        if LastInventoryReportDate_P = 0D then
            exit;

        INSLSRPTStatisticEntry_LT.Reset();
        INSLSRPTStatisticEntry_LT.SetCurrentKey("Sell-to Customer No.", "Item No.", "Variant Code", "Sales Period Beginning");
        INSLSRPTStatisticEntry_LT.SetRange("Sell-to Customer No.", ReplenishmentLine_PTT."Location Code");
        INSLSRPTStatisticEntry_LT.SetRange("Item No.", ReplenishmentLine_PTT."Item No.");
        INSLSRPTStatisticEntry_LT.SetRange("Variant Code", ReplenishmentLine_PTT."Variant Code");
        INSLSRPTStatisticEntry_LT.SetFilter("Sales Period Beginning", '>=%1', LastInventoryReportDate_P);
        if not INSLSRPTStatisticEntry_LT.IsEmpty() then begin
            INSLSRPTStatisticEntry_LT.CalcSums("Sales Quantity");
            exit(INSLSRPTStatisticEntry_LT."Sales Quantity");
        end;

        exit(0);
    end;
}