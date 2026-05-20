/// <summary>
/// [product-planning]
/// New extensible Product Delivery Planning table
/// Modules: 
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;

table 5232599 "Product Delivery Planning"
{
    Caption = 'Product Delivery Planning';
    DataClassification = CustomerContent;
    DrillDownPageId = "Product Delivery Planning List";
    LookupPageId = "Product Delivery Planning List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadWrite;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            Editable = false;
            ToolTip = 'Specifies the Entry No.';
            BlankZero = false;
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item: Record Item;
                ColoursAssigned: Record "BET FN Colours Assigned";
            begin
                if Item.Get(Rec."Item No.") then begin
                    Validate("Vendor No.", Item."Vendor No.");
                    Validate("Item Category Code", Item."Item Category Code");
                    Validate("Division Code", Item."BET FN Division");
                    ColoursAssigned.Reset();
                    ColoursAssigned.SetRange("Item No.", Rec."Item No.");
                    if ColoursAssigned.Find('-') and (ColoursAssigned.Next() = 0) then
                        Validate("Colour Code", ColoursAssigned."Colour Code")
                    else
                        Validate("Colour Code", '');
                end else begin
                    Validate("Vendor No.", '');
                    Validate("Colour Code", '');
                    Validate("Item Category Code", '');
                    Validate("Division Code", '');
                end;
            end;

        }
        field(21; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Editable = false;
            ToolTip = 'Specifies the Item Description.';
        }
        field(22; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(23; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Colour".Description where(Code = field("Colour Code")));
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(24; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(25; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Editable = false;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(26; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';

            trigger OnValidate()
            var
                ItemCategory: Record "Item Category";
            begin
                // Auto-fill Division from Item Category (always, independent of Item No.)
                if "Item Category Code" <> '' then begin
                    if ItemCategory.Get("Item Category Code") then
                        Validate("Division Code", ItemCategory."BET FN Division");
                end else
                    Validate("Division Code", '');
            end;
        }
        field(27; "Item Category Description"; Text[100])
        {
            Caption = 'Item Category Description';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Editable = false;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(28; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division Code.';
        }
        field(29; "Division Description"; Text[50])
        {
            Caption = 'Division Description';
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Division".Description where(Code = field("Division Code")));
            Editable = false;
            ToolTip = 'Specifies the Division Description.';
        }
        field(50; Status; Enum "Prod Deliv Planning Status")
        {
            Caption = 'Status';
            InitValue = Inactive;
            ToolTip = 'Specifies the Status.';
        }
        field(51; "Delivery Type"; Enum "Delivery Type")
        {
            Caption = 'Delivery Type';
            ToolTip = 'Specifies the Delivery Type.';

            trigger OnValidate()
            begin
                if "Delivery Type" = "Delivery Type"::Date then
                    Clear("Delivery Rhythm");
            end;
        }
        field(52; "First Delivery Date"; Date)
        {
            Caption = 'First Delivery Date';
            ToolTip = 'Specifies the First Delivery Date.';
        }
        field(53; "Delivery Rhythm"; DateFormula)
        {
            Caption = 'Delivery Rhythm';
            ToolTip = 'Specifies the recurring interval for periodic deliveries. Only used when Delivery Type is Periodically. Examples: <+1W> (weekly), <+2W> (every 2 weeks), <+1M> (monthly), <+3M> (quarterly). The system calculates the next delivery date based on First Delivery Date plus multiples of this rhythm.';
        }
        field(54; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date of the validity period. If empty, the plan is valid from the beginning (no start date restriction).';

            trigger OnValidate()
            var
                InvalidDateRangeErr: Label 'Start Date cannot be later than End Date.';
            begin
                if ("Start Date" <> 0D) and ("End Date" <> 0D) then
                    if "Start Date" > "End Date" then
                        Error(InvalidDateRangeErr);
            end;
        }
        field(55; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date of the validity period. If empty, the plan is valid indefinitely (no end date restriction).';

            trigger OnValidate()
            var
                InvalidDateRangeErr: Label 'End Date cannot be earlier than Start Date.';
            begin
                if ("Start Date" <> 0D) and ("End Date" <> 0D) then
                    if "End Date" < "Start Date" then
                        Error(InvalidDateRangeErr);
            end;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Search; "Item No.", "Colour Code", "Vendor No.", "Item Category Code", "Division Code", Status)
        {
        }
        key(Dates; "First Delivery Date", Status)
        {
        }
        key(Status; Status, "End Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Item No.", "Colour Code", "Vendor No.", Status)
        {
        }
    }
}
