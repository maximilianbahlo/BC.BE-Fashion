/// <summary>
/// [restacking]
/// </summary>
table 5594119 "BET FN Restacking Col. To-Loc."
{
    Caption = 'Restacking Colour To-Location';
    DrillDownPageId = "BET FN Restacking Col. To-Loca";
    LookupPageId = "BET FN Restacking Col. To-Loca";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Size Runs Total" = r,
                      tabledata "Item" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Document No..';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
            NotBlank = true;
            ToolTip = 'Specifies the Line No..';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No..';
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
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run Code.';
        }
        field(14; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(15; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Editable = false;
            ToolTip = 'Specifies the Item No. 2.';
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
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the To-Location Code.';
        }
        field(17; Size; Code[10])
        {
            Caption = 'Size';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(18; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Variant Code field.';
        }
        field(19; Indentation; Integer)
        {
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
            ToolTip = 'Specifies the Colour Description.';
        }
        field(51; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(52; "To-Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To-Location Code")));
            Caption = 'To-Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location Name.';
        }
        field(53; "To-Location Address"; Text[100])
        {
            CalcFormula = lookup(Location.Address where(Code = field("To-Location Code")));
            Caption = 'To-Location Address';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location Address.';
        }
        field(54; "To-Location City"; Text[100])
        {
            CalcFormula = lookup(Location.City where(Code = field("To-Location Code")));
            Caption = 'To-Location City';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location City.';
        }
        field(100; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Inventory.';
        }
        field(103; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            Editable = false;
            ToolTip = 'Specifies the First Receipt Date.';
        }
        field(104; "Qty. Central Whse."; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Central Whse.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Qty. Central Whse..';
        }
        field(105; "No. of Weeks First Receipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Receipt';
            Editable = false;
            ToolTip = 'Specifies the No. of Weeks First Receipt.';
        }
        field(109; "Modified manually"; Boolean)
        {
            Caption = 'Modified manually';
            Editable = false;
            ToolTip = 'Specifies the Modified manually.';
        }
        field(201; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Gross Sales Price.';
        }
        field(202; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Direct Unit Cost.';
        }
        field(203; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Sales Margin.';
        }
        field(209; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(300; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No..';
        }
        field(301; "To-Company"; Text[30])
        {
            Caption = 'To-Company';
            TableRelation = Company.Name;
            ToolTip = 'Specifies the To-Company.';
        }
        field(302; "Sales Rate Colour To-Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour To-Loc.';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Sales Rate Colour To-Loc..';
        }
        field(303; Sequence; Integer)
        {
            BlankZero = true;
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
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
            ToolTip = 'Specifies the Qty. to distribute.';
        }
        field(305; "Starting Date Sales Rate"; Date)
        {
            Caption = 'Starting Date Sales Rate';
        }
        field(306; "Ending Date Sales Rate"; Date)
        {
            Caption = 'Ending Date Sales Rate';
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
            IncludedFields = Inventory;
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

