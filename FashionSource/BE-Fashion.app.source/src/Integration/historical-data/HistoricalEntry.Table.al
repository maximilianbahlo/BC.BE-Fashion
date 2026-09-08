namespace BeTerna.Fashion.Integration.HistoricalData;

using Microsoft.Finance.Currency;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Costing;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Manufacturing.Capacity;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;

table 5232587 "Historical Entry"
{
    Access = Public;
    Extensible = true;
    Caption = 'Historical Entry';
    AllowInCustomizations = AsReadOnly;
    DataClassification = CustomerContent;
    DrillDownPageId = "Historical Entries";
    LookupPageId = "Historical Entries";

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the number of the item that this historical entry is linked to.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the posting date of this entry.';
        }
        field(4; "Item Ledger Entry Type"; Enum "Item Ledger Entry Type")
        {
            Caption = 'Item Ledger Entry Type';
            ToolTip = 'Specifies the type of item ledger entry that caused this historical entry.';
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the number of the source document that the entry originates from.';
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number of the entry.';
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the entry.';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the code for the location of the item that the entry is linked to.';
        }
        field(9; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
        }
        field(10; "Source Posting Group"; Code[20])
        {
            Caption = 'Source Posting Group';
            ToolTip = 'Specifies the posting group for the item, customer, or vendor for the item entry that this historical entry is linked to.';
        }
        field(11; "Item Ledger Entry No."; BigInteger)
        {
            Caption = 'Item Ledger Entry No.';
            ToolTip = 'Specifies the number of the item ledger entry that this historical entry is linked to.';
        }
        field(12; "Valued Quantity"; Decimal)
        {
            Caption = 'Valued Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity that the adjusted cost and the amount of the entry belongs to.';
        }
        field(13; "Item Ledger Entry Quantity"; Decimal)
        {
            Caption = 'Item Ledger Entry Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the average cost calculation.';
        }
        field(14; "Invoiced Quantity"; Decimal)
        {
            Caption = 'Invoiced Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how many units of the item are invoiced by the posting that the historical entry line represents.';
        }
        field(15; "Cost per Unit"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Cost per Unit';
            ToolTip = 'Specifies the cost for one base unit of the item in the entry.';
        }
        field(17; "Sales Amount (Actual)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Sales Amount (Actual)';
            ToolTip = 'Specifies the price of the item for a sales entry.';
        }
        field(20; "Item Register No."; Integer)
        {
            Caption = 'Item Register No.';
            Editable = false;
        }
        field(21; "SIFT Bucket No."; Integer)
        {
            Caption = 'SIFT Bucket No.';
            ToolTip = 'Specifies an automatically generated number that is used by the system to enable better concurrency.';
            Editable = false;
        }
        field(22; "Salespers./Purch. Code"; Code[20])
        {
            Caption = 'Salespers./Purch. Code';
            ToolTip = 'Specifies which salesperson or purchaser is linked to the entry.';
        }
        field(23; "Discount Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the total discount amount of this historical entry.';
        }
        field(24; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the ID of the user who posted the entry, to be used, for example, in the change log.';
        }
        field(25; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            ToolTip = 'Specifies the source code that specifies where the entry was created.';
        }
        field(28; "Applies-to Entry"; BigInteger)
        {
            Caption = 'Applies-to Entry';
        }
        field(33; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
        }
        field(34; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            ToolTip = 'Specifies the code for the global dimension that is linked to the record or entry for analysis purposes. Two global dimensions, typically for the company''s most important activities, are available on all cards, documents, reports, and lists.';
        }
        field(41; "Source Type"; Enum "Analysis Source Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the source type that applies to the source number that is shown in the Source No. field.';
        }
        field(43; "Cost Amount (Actual)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual)';
            ToolTip = 'Specifies the cost of invoiced items.';
        }
        field(45; "Cost Posted to G/L"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Posted to G/L';
            ToolTip = 'Specifies the amount that has been posted to the general ledger.';
        }
        field(46; "Reason Code"; Code[10])
        {
            AccessByPermission = tabledata "Drop Shpt. Post. Buffer" = r;
            Caption = 'Reason Code';
        }
        field(47; "Drop Shipment"; Boolean)
        {
            Caption = 'Drop Shipment';
        }
        field(48; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }
        field(57; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            ToolTip = 'Specifies the vendor''s or customer''s trade type to link transactions made for this business partner with the appropriate general ledger account according to the general posting setup.';
        }
        field(58; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
        }
        field(60; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the date when the related document was created.';
        }
        field(61; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
            ToolTip = 'Specifies a document number that refers to the customer''s or vendor''s numbering system.';
        }
        field(68; "Cost Amount (Actual) (ACY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Actual) (ACY)';
            ToolTip = 'Specifies the cost of the items that have been invoiced, if you post in an additional reporting currency.';
        }
        field(70; "Cost Posted to G/L (ACY)"; Decimal)
        {
            AccessByPermission = tabledata Currency = r;
            AutoFormatType = 1;
            Caption = 'Cost Posted to G/L (ACY)';
            ToolTip = 'Specifies the amount that has been posted to the general ledger if you post in an additional reporting currency.';
        }
        field(72; "Cost per Unit (ACY)"; Decimal)
        {
            AccessByPermission = tabledata Currency = r;
            AutoFormatType = 2;
            Caption = 'Cost per Unit (ACY)';
            ToolTip = 'Specifies the cost of one unit of the item in the entry.';
        }
        field(79; "Document Type"; Enum "Item Ledger Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies what type of document was posted to create the historical entry.';
        }
        field(80; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            ToolTip = 'Specifies the line number of the line on the posted document that corresponds to the historical entry.';
        }
        field(86; "VAT Reporting Date"; Date)
        {
            Caption = 'VAT Date';
        }
        field(90; "Order Type"; Enum "Inventory Order Type")
        {
            Caption = 'Order Type';
            Editable = false;
            ToolTip = 'Specifies which type of order that the entry was created in.';
        }
        field(91; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            Editable = false;
            ToolTip = 'Specifies the number of the order that created the entry.';
        }
        field(92; "Order Line No."; Integer)
        {
            Caption = 'Order Line No.';
            Editable = false;
        }
        field(98; "Expected Cost"; Boolean)
        {
            Caption = 'Expected Cost';
        }
        field(99; "Item Charge No."; Code[20])
        {
            Caption = 'Item Charge No.';
            ToolTip = 'Specifies the item charge number of the historical entry.';
        }
        field(100; "Valued By Average Cost"; Boolean)
        {
            Caption = 'Valued By Average Cost';
            ToolTip = 'Specifies if the adjusted cost for the inventory decrease is calculated by the average cost of the item at the valuation date.';
        }
        field(102; "Partial Revaluation"; Boolean)
        {
            Caption = 'Partial Revaluation';
        }
        field(103; Inventoriable; Boolean)
        {
            Caption = 'Inventoriable';
        }
        field(104; "Valuation Date"; Date)
        {
            Caption = 'Valuation Date';
            ToolTip = 'Specifies the valuation date from which the entry is included in the average cost calculation.';
        }
        field(105; "Entry Type"; Enum "Cost Entry Type")
        {
            Caption = 'Entry Type';
            Editable = false;
            ToolTip = 'Specifies the type of value described in this entry.';
        }
        field(106; "Variance Type"; Enum "Cost Variance Type")
        {
            Caption = 'Variance Type';
            Editable = false;
            ToolTip = 'Specifies the type of variance described in this entry.';
        }
        field(148; "Purchase Amount (Actual)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Purchase Amount (Actual)';
        }
        field(149; "Purchase Amount (Expected)"; Decimal)
        {
            AccessByPermission = tabledata "Purch. Rcpt. Header" = r;
            AutoFormatType = 1;
            Caption = 'Purchase Amount (Expected)';
        }
        field(150; "Sales Amount (Expected)"; Decimal)
        {
            AccessByPermission = tabledata "Sales Shipment Header" = r;
            AutoFormatType = 1;
            Caption = 'Sales Amount (Expected)';
            ToolTip = 'Specifies the expected price of the item for a sales entry, which means that it has not been invoiced yet.';
        }
        field(151; "Cost Amount (Expected)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Expected)';
            ToolTip = 'Specifies the expected cost of the items, which is calculated by multiplying the Cost per Unit by the Valued Quantity.';
        }
        field(152; "Cost Amount (Non-Invtbl.)"; Decimal)
        {
            AccessByPermission = tabledata "Item Charge" = r;
            AutoFormatType = 1;
            Caption = 'Cost Amount (Non-Invtbl.)';
            ToolTip = 'Specifies the non-inventoriable cost, that is an item charge assigned to an outbound entry.';
        }
        field(156; "Cost Amount (Expected) (ACY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost Amount (Expected) (ACY)';
            ToolTip = 'Specifies the expected cost of the items in the additional reporting currency.';
        }
        field(157; "Cost Amount (Non-Invtbl.)(ACY)"; Decimal)
        {
            AccessByPermission = tabledata "Item Charge" = r;
            AutoFormatType = 1;
            Caption = 'Cost Amount (Non-Invtbl.)(ACY)';
            ToolTip = 'Specifies the non-inventoriable cost, that is an item charge assigned to an outbound entry in the additional reporting currency.';
        }
        field(158; "Expected Cost Posted to G/L"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Expected Cost Posted to G/L';
            ToolTip = 'Specifies the expected cost amount that has been posted to the interim account in the general ledger.';
        }
        field(159; "Exp. Cost Posted to G/L (ACY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Exp. Cost Posted to G/L (ACY)';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            ToolTip = 'Specifies a reference to a combination of dimension values. The actual values are stored in the Dimension Set Entry table.';
        }
        field(1000; "Job No."; Code[20])
        {
            Caption = 'Project No.';
            ToolTip = 'Specifies the number of the project that the historical entry relates to.';
        }
        field(1001; "Job Task No."; Code[20])
        {
            Caption = 'Project Task No.';
            ToolTip = 'Specifies the number of the related project task.';
        }
        field(1002; "Job Ledger Entry No."; BigInteger)
        {
            BlankZero = true;
            Caption = 'Project Ledger Entry No.';
            ToolTip = 'Specifies the number of the project ledger entry that the historical entry relates to.';
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            ToolTip = 'Specifies the code of the item variant that the entry is linked to.';
        }
        field(5818; Adjustment; Boolean)
        {
            Caption = 'Adjustment';
            Editable = false;
            ToolTip = 'Specifies this field was inserted by the Adjust Cost - Item Entries batch job, if it contains a check mark.';
        }
        field(5819; "Average Cost Exception"; Boolean)
        {
            Caption = 'Average Cost Exception';
        }
        field(5831; "Capacity Ledger Entry No."; BigInteger)
        {
            Caption = 'Capacity Ledger Entry No.';
            ToolTip = 'Specifies the entry number of the item ledger entry that this historical entry is linked to.';
        }
        field(5832; Type; Enum "Capacity Type Journal")
        {
            Caption = 'Type';
            ToolTip = 'Specifies the type of historical entry when it relates to a capacity entry.';
        }
        field(5834; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
        }
        field(6602; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            ToolTip = 'Specifies the code explaining why the item was returned.';
        }
        field(5079201; "BET FN Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            Caption = 'Size Code';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            Caption = 'Colour Code';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            Caption = 'Season Code';
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            Caption = 'Order Season Code';
        }
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            Caption = 'Campaign No.';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            Caption = 'Label Price (LCY)';
        }
        field(5079311; "BET FN Physical Inventory"; Boolean)
        {
            Caption = 'Phys. Inventory';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            Caption = 'Gross Sales Price (L.';
        }
        field(5079365; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079366; "BET FN Realized Gs Sales Amt"; Decimal)
        {
            Caption = 'Realized Gross Sales Amount';
        }
        field(5079368; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(5079369; "BET FN Serial No"; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(5079370; "BET FN Lot No"; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(5079372; "BET FN Equation Location Code"; Code[10])
        {
            Caption = 'Equation Location Code';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            Caption = 'Purchase Type';
            OptionMembers = Default,"Consignment Goods";
        }
        field(5079385; "BET FN Cost Amount LCY"; Decimal)
        {
            Caption = 'Cost Amount (LCY)';
        }
        field(5079386; "BET FN Fashion Quantity"; Decimal)
        {
            Caption = 'Quantity';
        }
        field(5079387; "BET FN Real Net Sales Amt LCY"; Decimal)
        {
            Caption = 'To Real. Net Sales Am. (LCY)';
        }
        field(5079388; "BET FN Gross Sales Amount LCY"; Decimal)
        {
            Caption = 'Gross Sales Amount (LCY)';
        }
        field(5079389; "BET FN Cost Amount Change LCY"; Decimal)
        {
            Caption = 'Cost Amount Change (LCY)';
        }
        field(5079390; "BET FN Shipment Posted"; Boolean)
        {
            Caption = 'Shipment Posted';
        }
        field(5079440; "BET FN Sales Report Created"; Boolean)
        {
            Caption = 'Sales Report Created';
        }
        field(5079441; "BET FN Valuation Price"; Decimal)
        {
            Caption = 'Valuation Price';
        }
        field(5079442; "BET FN Contact No"; Code[20])
        {
            Caption = 'Contact No.';
        }
        field(5232640; "BET FN Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
        }
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            Caption = 'Is IC Sale';
        }
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            Caption = 'Retail Consignment Type';
        }
        field(5407701; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            Caption = 'VAT Bus. Posting Gr. (Price)';
        }
        field(5407702; "BET FN VAT Prod Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
        }
        field(5407703; "BET FN Is Innercompany Posting"; Boolean)
        {
            Caption = 'Is Innercompany Posting';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Ledger Entry No.", "Entry Type")
        {
            IncludedFields = "Invoiced Quantity", "Sales Amount (Expected)", "Sales Amount (Actual)", "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Non-Invtbl.)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)", "Cost Amount (Non-Invtbl.)(ACY)", "Purchase Amount (Actual)", "Purchase Amount (Expected)", "Discount Amount", "Item Charge No.", "Variance Type", "Applies-to Entry", Inventoriable;
        }
        key(Key3; "Item Ledger Entry No.", "Document No.", "Document Line No.")
        {
        }
        key(Key5; "Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Source Type", "Source No.", "SIFT Bucket No.")
        {
            SumIndexFields = "Invoiced Quantity", "Sales Amount (Expected)", "Sales Amount (Actual)", "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Non-Invtbl.)", "Purchase Amount (Actual)", "Expected Cost Posted to G/L", "Cost Posted to G/L", "Item Ledger Entry Quantity";
        }
        key(Key6; "Document No.")
        {
        }
        key(Key7; "Item No.", "Valuation Date", "Location Code", "Variant Code", "SIFT Bucket No.")
        {
            IncludedFields = "Item Ledger Entry Type";
            SumIndexFields = "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)", "Item Ledger Entry Quantity", "Invoiced Quantity";
        }
        key(Key8; "Source Type", "Source No.", "Item No.", "Posting Date", "Entry Type", Adjustment, "Item Ledger Entry Type")
        {
            IncludedFields = "Discount Amount", "Cost Amount (Non-Invtbl.)", "Cost Amount (Actual)", "Cost Amount (Expected)", "Sales Amount (Actual)", "Sales Amount (Expected)", "Invoiced Quantity";
        }
        key(Key9; "Item Charge No.", "Inventory Posting Group", "Item No.")
        {
        }
        key(Key10; "Capacity Ledger Entry No.", "Entry Type")
        {
            IncludedFields = "Cost Amount (Actual)", "Cost Amount (Actual) (ACY)";
        }
        key(Key11; "Order Type", "Order No.", "Order Line No.")
        {
            IncludedFields = "Item No.", "Valuation Date", "Item Ledger Entry Type", "Variant Code", "Location Code";
        }
        key(Key13; "Job No.", "Job Task No.", "Document No.")
        {
        }
        key(Key14; "Item Ledger Entry Type", "Posting Date", "Item No.", "Inventory Posting Group", "Dimension Set ID")
        {
            IncludedFields = "Invoiced Quantity", "Sales Amount (Actual)", "Purchase Amount (Actual)";
        }
        key(Key15; "Item Ledger Entry No.", "Valuation Date", "Posting Date")
        {
            IncludedFields = "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)", "Valued Quantity", "Expected Cost", "Entry Type";
        }
        key(Key16; "Location Code", "Inventory Posting Group")
        {
        }
        key(Key17; "Item Ledger Entry Type", "Order No.", "Valuation Date")
        {
        }
        key(Key18; "Item No.", "Item Ledger Entry Type", "Order Type", "Order No.", "Order Line No.")
        {
        }
        key(Key19; "Document No.", "Document Line No.", "Document Type")
        {
            IncludedFields = "Cost Amount (Actual)", "Entry Type";
        }
        key(BETFNKey21; "Item No.", "Location Code", "Item Ledger Entry Type", "Variant Code", "Posting Date")
        {
            SumIndexFields = "Item Ledger Entry Quantity", "BET FN Cost Amount LCY", "BET FN Realized Gs Sales Amt";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Item Ledger Entry Type", "Item Ledger Entry No.", "Item No.", "Posting Date", "Source No.", "Document No.")
        {
        }
    }
}

