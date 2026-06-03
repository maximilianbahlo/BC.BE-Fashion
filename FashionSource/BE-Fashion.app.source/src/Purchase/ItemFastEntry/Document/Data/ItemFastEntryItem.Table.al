namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using BeTerna.Fashion.Inventory.ItemFastEntry;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Pricing;

table 5079386 "Item Fast Entry Item"
{
    DataClassification = CustomerContent;
    TableType = Temporary;
    Caption = 'Item Fast Entry Item';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataCaptionFields = "Vendor No.", "Brand Code", "Season Code";

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            Caption = 'Primary Key';
            Editable = false;
            ToolTip = 'Specifies the unique identifier for the fast entry item.';
        }

        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the vendor number associated with the item.';

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateVendorNo(Rec, xRec, CurrFieldNo);
            end;
        }

        field(11; "Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            Caption = 'Retail Consignment Type';
            ToolTip = 'Specifies the retail consignment type for the item.';

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateRetailConsignmentType(Rec, xRec, CurrFieldNo);
            end;
        }

        field(12; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation =
            if ("Use Master Data Directly" = const(false)) "BET FN Item Category Vendor"."Item Category Code" where("Vendor No." = field("Vendor No."))
            else
            "Item Category".Code;
            ToolTip = 'Specifies the item category code assigned to the item for the selected vendor.';
            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateItemCategoryCode(Rec, xRec, CurrFieldNo);
            end;
        }

        field(13; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
            TableRelation = "BET FN Division".Code;
            Editable = false;
            ToolTip = 'Specifies the division code related to the item.';
        }

        field(14; "Main Waregroup Code"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            TableRelation = "BET FN Main Waregroup".Code;
            Editable = false;
            ToolTip = 'Specifies the main waregroup code for the item.';
        }

        field(15; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the item.';
        }

        field(16; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies an additional description for the item.';
        }

        field(17; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season".Code;
            ToolTip = 'Specifies the season code for the item.';
        }

        field(18; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type".Code;
            ToolTip = 'Specifies the label type for the item.';
        }

        field(19; "Brand Code"; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = if ("Use Master Data Directly" = const(false)) "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No."))
            else
            "BET FN Brand".Code;
            ToolTip = 'Specifies the brand code assigned to the item for the selected vendor.';

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateBrandCode(Rec, xRec, CurrFieldNo);
            end;
        }

        field(20; "Ident Number Type"; Enum "Ident Numbers Type")
        {
            Caption = 'Ident Number Type';
            ToolTip = 'Specifies the type of identification number for the item.';
        }

        field(21; "Vendor Item No."; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the item number as defined by the vendor.';

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateVendorItemNo(Rec, xRec, CurrFieldNo);
            end;
        }

        field(22; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
            AutoFormatType = 2;
            AutoFormatExpression = '';
            ToolTip = 'Specifies the unit cost of the item in local currency.';
            MinValue = 0;
            BlankZero = true;

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateUnitCostLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(23; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Price (LCY)';
            AutoFormatType = 1;
            AutoFormatExpression = '';
            ToolTip = 'Specifies the gross sales price of the item in local currency.';
            MinValue = 0;
            BlankZero = true;

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateGrossSalesPriceLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(24; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
            AutoFormatType = 1;
            AutoFormatExpression = '';
            ToolTip = 'Specifies the label price of the item in local currency.';
            MinValue = 0;
            BlankZero = true;

            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateLabelPriceLCY(Rec, xRec, CurrFieldNo);
            end;
        }

        field(25; "Vendor Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            Caption = 'Vendor Retail Consignment Type';
            Editable = false;
            ToolTip = 'Specifies the retail consignment type as defined by the vendor.';
        }

        field(26; "Retail Consignment Margin %"; Decimal)
        {
            Caption = 'Retail Consignment Margin %';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the retail consignment margin in % for the vendor.';
            Editable = false;
            BlankZero = true;
        }

        field(27; "Retail Cust. Price Gr. Code"; Code[10])
        {
            Caption = 'Retail Customer Price Group Code';
            TableRelation = "Customer Price Group".Code;
            ToolTip = 'Specifies the retail customer price group code for the gross sales price.';
            Editable = false;
        }

        field(28; "VAT Business Posting Group"; Code[20])
        {
            Caption = 'VAT Business Posting Group';
            TableRelation = "VAT Business Posting Group".Code;
            ToolTip = 'Specifies the VAT business posting group for the gross sales price calculation.';
            Editable = false;
        }

        field(29; "VAT Product Posting Group"; Code[20])
        {
            Caption = 'VAT Product Posting Group';
            TableRelation = "VAT Product Posting Group".Code;
            ToolTip = 'Specifies the VAT product posting group for the gross sales price calculation.';
            Editable = false;
        }

        field(30; "Gross Sales Profit %"; Decimal)
        {
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 0 : 1;
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Profit in %.';
            BlankZero = true;
        }

        field(31; "Calculation %"; Decimal)
        {
            Caption = 'Calculation %';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Calculation in %.';
            BlankZero = true;
            MinValue = 0;
            trigger OnValidate()
            var
                ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
            begin
                ItemFastEntryFacade.ValidateCalculationPercent(Rec, xRec, CurrFieldNo);
            end;
        }

        field(32; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            ToolTip = 'Specifies the name of the vendor associated with the item.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
        }
        field(33; "Use Master Data Directly"; Boolean)
        {
            Caption = 'Use Master Data Directly';
            ToolTip = 'Specifies if Master Data should be used directly. If enabled, TableRelations are resolved against master data instead of vendor-assigned data.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemFastEntryFacade: Codeunit "Item Fast Entry Facade";
    begin
        ItemFastEntryFacade.OnInsert(Rec);
        BETFNFashionSetup.Get();
        Validate("Use Master Data Directly", BETFNFashionSetup."Use Master Data Directly");
    end;

    procedure CalculateProfit(FieldNo: Integer)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        // Calc Gross Sales Profit
        ItemFastEntryMgt.CalculateProfit(FieldNo <> Rec.FieldNo("Calculation %"), Rec."Unit Cost (LCY)", Rec."Gross Sales Price (LCY)", Rec."Gross Sales Profit %", Rec."Calculation %");
    end;
}