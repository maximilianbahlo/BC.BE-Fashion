namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using BeTerna.Fashion.Inventory.ItemFastEntry;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;

table 5079432 "Item Fast Entry Variant"
{
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Caption = 'Item Fast Entry Variant';
    TableType = Temporary;

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            Caption = 'Primary Key';
            Editable = false;
            ToolTip = 'Specifies the unique identifier for the fast entry item.';
        }

        field(2; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the colour code for the fast entry item.';
            TableRelation = "BET FN Colour".Code;
            NotBlank = true;
            Editable = false;
        }

        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run for the fast entry item.';
            TableRelation = if ("Use Of Master Data" = const("Extended Master Data")) "BET FN Item Category Size Run"."Size Run" where("Item Category Code" = field("Item Category Code"))
            else
            if ("Use Of Master Data" = const("Master Data")) "BET FN Size Runs Total".Code;
            NotBlank = true;
            Editable = false;
        }

        field(4; Size; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the size for the fast entry item.';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            NotBlank = true;
            Editable = false;
        }

        field(10; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category code for the fast entry item.';
            TableRelation = if ("Use Of Master Data" = const("Extended Master Data")) "BET FN Item Category Vendor"."Item Category Code" where("Vendor No." = field("Vendor No."))
            else
            if ("Use Of Master Data" = const("Master Data")) "Item Category".Code;
            Editable = false;
        }

        field(11; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
            ToolTip = 'Specifies the sequence size for the fast entry item.';
            Editable = false;
        }

        field(12; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the unit cost (LCY) for the fast entry item.';
            AutoFormatType = 2;
            AutoFormatExpression = '';
            MinValue = 0;
            trigger OnValidate()
            var
                ItemFastEntryVariant: Codeunit "Item Fast Entry Variant Facade";
            begin
                ItemFastEntryVariant.ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(13; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Price (LCY)';
            AutoFormatType = 1;
            AutoFormatExpression = '';
            ToolTip = 'Specifies the gross sales price of the item in local currency.';
            MinValue = 0;
            trigger OnValidate()
            var
                ItemFastEntryVariant: Codeunit "Item Fast Entry Variant Facade";
            begin
                ItemFastEntryVariant.ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(14; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
            AutoFormatType = 1;
            AutoFormatExpression = '';
            ToolTip = 'Specifies the label price of the item in local currency.';
            MinValue = 0;
            trigger OnValidate()
            var
                ItemFastEntryVariant: Codeunit "Item Fast Entry Variant Facade";
            begin
                ItemFastEntryVariant.ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(15; "Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            Caption = 'Retail Consignment Type';
            ToolTip = 'Specifies the retail consignment type for the item.';
        }

        field(16; "Retail Consignment Margin %"; Decimal)
        {
            Caption = 'Retail Consignment Margin %';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the retail consignment margin in % for the vendor.';
            Editable = false;
            BlankZero = true;
        }

        field(17; GTIN; Code[50])
        {
            Caption = 'GTIN';
            ToolTip = 'Specifies the Global Trade Item Number (GTIN) for the fast entry item.';

            trigger OnValidate()
            var
                ItemFastEntryVariant: Codeunit "Item Fast Entry Variant Facade";
            begin
                ItemFastEntryVariant.ValidateGTIN(Rec, xRec, CurrFieldNo);
            end;
        }

        field(18; "Create Variant"; Boolean)
        {
            Caption = 'Create Variant';
            ToolTip = 'Specifies whether to create the variant for the fast entry item.';
        }

        field(19; "Gross Sales Profit %"; Decimal)
        {
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 0 : 1;
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Profit in %.';
            BlankZero = true;
        }

        field(20; "Calculation %"; Decimal)
        {
            Caption = 'Calculation %';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Calculation in %.';
            BlankZero = true;

            trigger OnValidate()
            var
                ItemFastEntryVariant: Codeunit "Item Fast Entry Variant Facade";
            begin
                ItemFastEntryVariant.ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
            end;
        }
        field(21; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the vendor number associated with the item.';
            Editable = false;

        }
        field(22; "VAT Business Posting Group"; Code[20])
        {
            Caption = 'VAT Business Posting Group';
            TableRelation = "VAT Business Posting Group".Code;
            ToolTip = 'Specifies the VAT business posting group for the gross sales price calculation.';
            Editable = false;
        }

        field(23; "VAT Product Posting Group"; Code[20])
        {
            Caption = 'VAT Product Posting Group';
            TableRelation = "VAT Product Posting Group".Code;
            ToolTip = 'Specifies the VAT product posting group for the gross sales price calculation.';
            Editable = false;
        }

        field(24; "Ident Number Type"; Enum "Ident Numbers Type")
        {
            Caption = 'Ident Number Type';
            ToolTip = 'Specifies the type of identification number for the item.';
            Editable = false;
        }

        field(25; "Internal GTIN Created"; Boolean)
        {
            Caption = 'Internal GTIN Created';
            ToolTip = 'Indicates whether an internal GTIN has been created for the item variant.';
            Editable = false;
        }
        field(26; "Use Of Master Data"; Enum "Use Of Master Data")
        {
            Caption = 'Use of Master Data';
            ToolTip = 'Specifies the master data mode used for this fast entry variant.';
        }
    }

    keys
    {
        key(Key1; "Primary Key", "Colour Code", "Size Run", Size)
        {
            Clustered = true;
        }

        key(Key2; "Primary Key", "Colour Code", "Size Run", "Sequence Size")
        {
        }
    }

    procedure CalculateProfit(FieldNo: Integer)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        // Calc Gross Sales Profit
        ItemFastEntryMgt.CalculateProfit(FieldNo <> Rec.FieldNo("Calculation %"), Rec."Unit Cost (LCY)", Rec."Gross Sales Price (LCY)", Rec."Gross Sales Profit %", Rec."Calculation %");
    end;
}