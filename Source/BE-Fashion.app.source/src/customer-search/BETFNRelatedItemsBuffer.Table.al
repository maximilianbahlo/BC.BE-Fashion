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
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    if Item_LT.Get("Item No.") then begin
                        "Item No. 2" := Item_LT."No. 2";
                        "Vendor Item No." := Item_LT."Vendor Item No.";
                        Brand := Item_LT."BET FN Brand";
                        "Item Category Code" := Item_LT."Item Category Code";
                        "Vendor No." := Item_LT."Vendor No.";
                    end;
            end;
        }
        field(3; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(4; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(6; Brand; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(7; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(8; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(9; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "No. of Orders"; Integer)
        {

            CalcFormula = Count("Sales Line" WHERE("Sell-to Customer No." = FIELD("Customer No."),
                                                    Type = CONST(Item),
                                                    "No." = FIELD("Item No."),
                                                    "Outstanding Quantity" = FILTER(<> 0)));
            Caption = 'No. of Order Lines';
            Editable = false;
            FieldClass = FlowField;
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

