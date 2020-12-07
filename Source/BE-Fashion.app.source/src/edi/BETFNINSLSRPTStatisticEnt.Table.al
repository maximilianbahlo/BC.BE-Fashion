/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407724 "BET FN IN SLSRPT Statistic Ent"
{
    Caption = 'IN SLSRPT Statistic Entry';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Statistic Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Only';
        }
        field(3; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5; "IN SLSRPT Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN SLSRPT Header"."No.";
        }
        field(6; "IN SLSRPT Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            TableRelation = "BET FN IN SLSRPT Line"."Line No." WHERE("Document No." = FIELD("IN SLSRPT Document No."));
        }
        field(7; "IN SLSPRT Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(9; "Destination Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = ' ,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = " ","Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(10; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Destination Document Type"));
        }
        field(11; "Destination Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Line No.';
        }
        field(12; "Sales Period Beginning"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning (int.)';
        }
        field(13; "Sales Period End"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End (internal)';
        }
        field(14; "Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Quantity (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(15; "Realized Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Sales Price (LCY)';
        }
        field(16; "Original Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Original Sales Price (LCY)';
        }
        field(17; "Discount Amount Gross (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(18; "Amount Gross (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Amount Gross (LCY)';
        }
        field(20; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(21; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(22; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(23; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(24; Colour; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(25; EAN; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN';
            TableRelation = "BET FN EAN".Code;
        }
        field(26; "Item Layout"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Layout';
        }
        field(27; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(28; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(29; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'HB AxS 17.10.14';
            TableRelation = Currency;
        }
        field(30; "Realized Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Sales Price';
            Description = 'HB AxS 17.10.14';
        }
        field(31; "Original Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Original Sales Price';
            Description = 'HB AxS 17.10.14';
        }
        field(32; "Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            Description = 'HB AxS 17.10.14';
            Editable = false;
            MinValue = 0;
        }
        field(33; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled for BI';
            Description = 'HB SKe 22.02.16 Ticket #1853';

            trigger OnValidate()
            begin
                //HB SKe 22.02.16.. Ticket #1853
                if Canceled then begin
                    "Cancel User" := UserId();
                    "Cancel Date" := Today();
                    "Cancel Time" := Time();
                end;
                //..HB SKe 22.02.16
            end;
        }
        field(34; "Cancel User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled (User)';
            Description = 'HB SKe 22.02.16 Ticket #1853';
            Editable = false;
        }
        field(35; "Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled (Date)';
            Description = 'HB SKe 22.02.16 Ticket #1853';
            Editable = false;
        }
        field(36; "Cancel Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled (Time())';
            Description = 'HB SKe 22.02.16 Ticket #1853';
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
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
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

