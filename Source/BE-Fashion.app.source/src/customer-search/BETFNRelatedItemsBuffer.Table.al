/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
table 5407527 "BET FN Related Items Buffer"
{
    // BEDAV USC 23.07.14
    // BEDAV USC 22.07.15 Item Description: Text30 => Text50
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Related Items';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    if Item_LT.Get("Item No.") then begin
                        "Item No. 2" := Item_LT."No. 2";
#pragma warning disable AL0432
                        "Vendor Item No." := CopyStr(Item_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                        "Vendor Item No. 50" := Item_LT."Vendor Item No.";
                        Brand := Item_LT."BET FN Brand";
                        "Item Category Code" := Item_LT."Item Category Code";
                        "Vendor No." := Item_LT."Vendor No.";
                    end;
            end;
        }
        field(3; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(4; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(5; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(6; Brand; Text[30])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(7; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(8; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(9; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(10; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(11; "No. of Orders"; Integer)
        {

            CalcFormula = count("Sales Line" where("Sell-to Customer No." = field("Customer No."),
                                                    Type = const(Item),
                                                    "No." = field("Item No."),
                                                    "Outstanding Quantity" = filter(<> 0)));
            Caption = 'No. of Order Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Orders.';
        }
        field(12; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
    }

    keys
    {
        key(Key1; "Customer No.", "Item No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

