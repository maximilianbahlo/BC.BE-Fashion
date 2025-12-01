/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079298 "BET FN Posted Whse Shpt Ln Ext" extends "Posted Whse. Shipment Line"
{
    // 

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
        }
        field(5079202; "BET FN Sales Order Outstd Qty"; Decimal)
        {

            CalcFormula = sum("Sales Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Caption = 'Sales Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"),
                                            "Item No." = field("Item No."),
                                            "BET FN Colour" = field("BET FN Colour"),
                                            "BET FN Size Run" = field("BET FN Size Run"),
                                            "BET FN Size" = field("BET FN Size"));
        }
        field(5079224; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5079226; "BET FN Header Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Header Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(5079227; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079228; "BET FN Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Editable = false;
        }
        field(5079230; "BET FN Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            Editable = false;
            ToolTip = 'Specifies the Unit Price.';
        }
        field(5079231; "BET FN Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Line Discount %.';
        }
        field(5079232; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
            ToolTip = 'Specifies the Amount.';
        }
        field(5079233; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079234; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079235; "BET FN Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(5407507; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Item_LT.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;
        }
        #region FN Scan
        field(5407508; "BET FN Quantity For Manual Pkg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity for manual Package';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }
        #endregion FN Scan
        field(5079201; "BET FN Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
    }

    keys
    {
        key("BET FN Key1"; "Source No.","Source Type", "Source Subtype", "Source Line No.")
        {
            IncludedFields = Quantity;
        }
        key("BET FN Key4"; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#43240 Pending removal - use key BET FN1 instead (will be removed on version 30)';
            ObsoleteTag = '27.1';
            IncludedFields = Quantity; // "BET FN Amount", "BET FN Amount LCY"; gehen nicht Schlüsselfelder müsste geklont werden
        }
        key("BET FN Key5"; "Item No.")
        {
        }
    }
}
