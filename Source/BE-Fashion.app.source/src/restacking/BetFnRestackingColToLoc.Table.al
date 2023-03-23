/// <summary>
/// [restacking]
/// </summary>
table 5594119 "BET FN Restacking Col. To-Loc."
{
    Caption = 'Restacking Colour To-Location';
    DrillDownPageId = "BET FN Restacking Col. To-Loca";
    LookupPageId = "BET FN Restacking Col. To-Loca";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            Editable = false;
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
            Editable = false;
            NotBlank = true;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    "Vendor No." := Item_LT."Vendor No.";
                end else begin
                    "Item No. 2" := '';
                    "Vendor No." := '';
                end;
            end;
        }
        field(12; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(14; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(15; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoNotUnique_Err: Label 'No. 2 is not unique!';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoNotUnique_Err);
                end;
            end;
        }
        field(16; "To-Location Code"; Code[10])
        {
            Caption = 'To-Location Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Location;
        }
        field(17; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(18; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(19; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
            Editable = false;
            BlankZero = true;
        }
        field(50; "Colour Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "To-Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To-Location Code")));
            Caption = 'To-Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "To-Location Address"; Text[100])
        {
            CalcFormula = lookup(Location.Address where(Code = field("To-Location Code")));
            Caption = 'To-Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; "To-Location City"; Text[100])
        {
            CalcFormula = lookup(Location.City where(Code = field("To-Location Code")));
            Caption = 'To-Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(103; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(104; "Qty. Central Whse."; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Central Whse.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(105; "No. of Weeks First Receipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Receipt';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(109; "Modified manually"; Boolean)
        {
            Caption = 'Modified manually';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(201; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(202; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(203; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(209; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            DataClassification = CustomerContent;
            TableRelation = "Customer Price Group".Code;
        }
        field(300; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
            ValidateTableRelation = true;
        }
        field(301; "To-Company"; Text[30])
        {
            Caption = 'To-Company';
            DataClassification = CustomerContent;
            TableRelation = Company.Name;
        }
        field(302; "Sales Rate Colour To-Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour To-Loc.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(303; Sequence; Integer)
        {
            BlankZero = true;
            Caption = 'Sequence';
            DataClassification = CustomerContent;
        }
        field(304; "Qty. to distribute"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Restacking Inbound".Quantity where("Document No." = field("Document No."),
                                                                          "To-Location Code" = field("To-Location Code"),
                                                                          "Item No." = field("Item No."),
                                                                          Colour = field(Colour),
                                                                          "Variant Code" = field("Variant Code")));
            Caption = 'Qty. to distribute';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
        }
        field(305; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
            DataClassification = CustomerContent;
        }
        field(306; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, Sequence)
        {
        }
        key(Key3; "Sales Rate Colour To-Loc.")
        {
        }
        key(Key4; "To-Location Code")
        {
            SumIndexFields = Inventory;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Document No.");
        TestField("Line No.");
    end;

    procedure ShowSizeRunCard()
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
    begin
        SizeRunsTotal_LT.Get("Size Run");
        SizeRunsTotal_LT.SetRecFilter();
        Page.Run(Page::"BET FN Size Run Card", SizeRunsTotal_LT);
    end;
}

