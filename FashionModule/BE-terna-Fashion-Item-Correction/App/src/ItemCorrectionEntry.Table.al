namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using System.Security.AccessControl;

table 5594266 "Item Correction Entry"
{

    Caption = 'Item Correction Entry';
    DataClassification = CustomerContent;
    LookupPageId = "Item Correction Entry";
    DrillDownPageId = "Item Correction Entry";
    Access = Public;
    Extensible = true;
    DataPerCompany = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number of this item correction entry.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item that this correction entry applies to.';
        }
        field(3; "Change Field"; Integer)
        {
            Caption = 'Change Field';
            ToolTip = 'Specifies the field number that should be corrected on the item or item variant.';
        }
        field(4; "Old Value"; Code[100])
        {
            Caption = 'Old Value';
            ToolTip = 'Specifies the value that existed before this correction entry was created.';
        }
        field(5; "New Value"; Code[100])
        {
            Caption = 'New Value';
            ToolTip = 'Specifies the value that should replace the old value when the correction is processed.';
        }
        #region [item-desc-sync]
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the item variant that this correction applies to. If blank, the correction applies to the item only.';
        }
        #endregion [item-desc-sync]
        field(50; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Shows the current description of the related item.';
        }
        field(103; "Correction Done"; Boolean)
        {
            Caption = 'Correction Done';
            ToolTip = 'Specifies whether this correction entry has been processed.';
        }
        field(104; "Correction Done From User"; Code[50])
        {
            Caption = 'Correction Done From User';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the user who processed this correction entry.';
        }
        field(105; "Correction Done Date"; Date)
        {
            Caption = 'Correction Done Date';
            ToolTip = 'Specifies the date when this correction entry was marked as processed.';
        }
        field(106; "Correction Done Time"; Time)
        {
            Caption = 'Correction Done Time';
            ToolTip = 'Specifies the time when this correction entry was marked as processed.';
        }
        field(200; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies additional details about this correction entry.';
        }
        field(300; "Correction Type"; Enum "Item Correction")
        {
            Caption = 'Correction Type';
            ToolTip = 'Specifies the type of correction that this entry represents. This determines which document or process will be used to apply the correction.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemNoCorrectionDone; "Item No.", "Correction Done")
        {
        }
    }

    fieldgroups
    {
    }
}


