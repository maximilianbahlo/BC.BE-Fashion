/// <summary>
/// [restacking]
/// </summary>
table 5594117 "BET FN Restacking Inbound"
{
    Caption = 'Restacking inbound Quantity';
    DrillDownPageId = "BET FN Restacking Inbound";
    LookupPageId = "BET FN Restacking Inbound";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Restacking Inbound" = rmd,
                      tabledata "BET FN Restacking Scan Request" = r,
                      tabledata "Item" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Restacking Header";
            ToolTip = 'Specifies the Document No..';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
        }
        field(10; "From-Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            NotBlank = true;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the From Location Code.';
        }
        field(15; "To-Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            NotBlank = true;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the To Location Code.';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            Editable = false;
            ToolTip = 'Specifies the Item No..';
        }
        field(21; "Item No. 2"; Code[20])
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
        field(22; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(31; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            Editable = false;
            ToolTip = 'Specifies the value of the Size Run Code field.';
        }
        field(32; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            Editable = false;
            ToolTip = 'Specifies the Colour Code.';
        }
        field(33; "Colour Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(34; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            Editable = false;
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(35; "Variant Code"; Code[10])
        {
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            Caption = 'Variant Code';
            Editable = false;
            ToolTip = 'Specifies the value of the Variant Code field.';
        }
        field(36; Indentation; Integer)
        {
            Caption = 'Indentation';
            Editable = false;
            BlankZero = true;
        }
        field(40; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                if CurrFieldNo <> 0 then
                    Rec.TestField("Variant Code");

                if Quantity > "Quantity (calc.)" then
                    Error(MustNotBeGreater_Err, FieldCaption(Quantity), "Quantity (calc.)");
            end;
        }
        field(41; "Quantity (calc.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity (calc.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Quantity (calc.).';
        }
        field(52; "From-Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From-Location Code")));
            Caption = 'From-Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the From-Location Name.';
        }
        field(53; "From-Location Address"; Text[100])
        {
            CalcFormula = lookup(Location.Address where(Code = field("From-Location Code")));
            Caption = 'From-Location Address';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the From-Location Address.';
        }
        field(54; "From-Location City"; Text[100])
        {
            CalcFormula = lookup(Location.City where(Code = field("From-Location Code")));
            Caption = 'From-Location City';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the From-Location City.';
        }
        field(62; "To-Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To-Location Code")));
            Caption = 'To-Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location Name.';
        }
        field(63; "To-Location Address"; Text[100])
        {
            CalcFormula = lookup(Location.Address where(Code = field("To-Location Code")));
            Caption = 'To-Location Address';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location Address.';
        }
        field(64; "To-Location City"; Text[100])
        {
            CalcFormula = lookup(Location.City where(Code = field("To-Location Code")));
            Caption = 'To-Location City';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the To-Location City.';
        }
        field(100; Comment; Text[250])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the Comment.';
        }
        field(101; "Add. To-Location Code"; Code[10])
        {
            Caption = 'Additional To-Location Code';
            TableRelation = "BET FN Restacking To-Loc."."To-Location Code" where("Document No." = field("Document No."));
            ToolTip = 'Specifies the Additional To-Location Code.';
            trigger OnValidate()
            var
                RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
            begin
                TestField("Document No.");
                TestField("Item No.");
                TestField(Colour);

                // split location only on colour level
                if CurrFieldNo <> 0 then
                    Rec.TestField("Variant Code", '');

                if "Add. To-Location Code" = "To-Location Code" then
                    "Add. To-Location Code" := '';
                if "Add. To-Location Code" <> '' then begin
                    TestField("To Ignore", false);
                    if "Add. To-Location Code" = "From-Location Code" then
                        Error(InboundLocation_Err);
                    RestackingInboundQuantity_LT.SetCurrentKey("From-Location Code", "Item No.", Colour);
                    RestackingInboundQuantity_LT.SetRange("Document No.", "Document No.");
                    RestackingInboundQuantity_LT.SetRange("From-Location Code", "From-Location Code");
                    RestackingInboundQuantity_LT.SetRange("To-Location Code", "Add. To-Location Code");
                    RestackingInboundQuantity_LT.SetRange("Item No.", "Item No.");
                    RestackingInboundQuantity_LT.SetRange(Colour, Colour);
                    if not RestackingInboundQuantity_LT.IsEmpty() then
                        Error(InboundLocationExists_Err, "Add. To-Location Code", "Item No.", Colour, "From-Location Code");
                end;
            end;
        }
        field(102; "Split Line No."; Integer)
        {
            Caption = 'Splitted from Line No.';
        }
        field(103; "Split Qty. for No. of Location"; Integer)
        {
            CalcFormula = count("BET FN Restacking Inbound" where("Document No." = field("Document No."),
                                                                   "Split Line No." = field("Split Line No."),
                                                                   "To Ignore" = const(false)));
            Caption = 'Split Qty. for No. of Location';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Split Qty. for No. of Location.';
        }
        field(109; "Modified manually"; Boolean)
        {
            Caption = 'Modified manually';
            Editable = false;
        }
        field(110; "To Ignore"; Boolean)
        {
            Caption = 'To Ignore';
            ToolTip = 'Specifies the To Ignore.';
            trigger OnValidate()
            var
                DiffSplitCount_L: Integer;
            begin
                if CurrFieldNo <> 0 then
                    Rec.TestField("Variant Code");

                if not "To Ignore" then begin
                    case true of
                        "To Ignore" = xRec."To Ignore":
                            DiffSplitCount_L := 0;
                        "To Ignore" and (xRec."To Ignore" = false):
                            DiffSplitCount_L := -1;
                        ("To Ignore" = false) and xRec."To Ignore":
                            DiffSplitCount_L := 1;
                    end;
                    Validate(Quantity, GetSplitQty(DiffSplitCount_L));
                end else begin
                    Validate(Quantity, 0);
                    "Add. To-Location Code" := '';
                end;
                UpdateRelatedLines();
                CalcFields("Split Qty. for No. of Location");
            end;
        }
        field(111; "Item Category"; Code[20])
        {
            CalcFormula = lookup(Item."Item Category Code" where("No." = field("Item No.")));
            Caption = 'Item Category';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category.';
        }
        field(112; "Sales Rate Colour To-Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour To-Loc.';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Sales Rate Colour To-Loc..';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "From-Location Code", "Item No.", Colour)
        {
            IncludedFields = Quantity;
        }
        key(Key3; "To-Location Code", "Item No.", Colour)
        {
            IncludedFields = Quantity;
        }
        key(Key4; "Split Line No.")
        {
        }
        key(Key6; "Document No.", "Item No.", Colour, "Variant Code", "From-Location Code", "To-Location Code")
        {
            IncludedFields = Quantity, "Quantity (calc.)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        DeleteNotAllowed_Err: Label 'You can not delete %1 %2 because %3 is present.', Comment = '%1 = Rec.TableCaption; %2 = Rec.GetPosition; %3 = RestackingScanRequest_LT.TableCaption';
    begin
        RestackingScanRequest_LT.SetRange("Document No.", "Document No.");
        RestackingScanRequest_LT.SetRange("From Location Code", "From-Location Code");
        RestackingScanRequest_LT.SetRange("To Location Code", "To-Location Code");
        if not RestackingScanRequest_LT.IsEmpty() then
            Error(DeleteNotAllowed_Err, TableCaption(), GetPosition(), RestackingScanRequest_LT.TableCaption());

        Validate("To Ignore", true); // für Update der Splitmengen

        UpdateColourRecord(true);
        DeleteSizesFromColour();
    end;

    trigger OnInsert()
    begin
        TestField("Document No.");
        TestField("Line No.");
    end;

    trigger OnModify()
    begin
        UpdateColourRecord(false);
    end;

    var
        SkipColourUpdate: Boolean;
        InboundLocation_Err: Label 'A inbound location must not simultaneously be a outbound location.';
        InboundLocationExists_Err: Label 'The inbound location %1 already exists for item %2 colour %3 and the outbound location %4.', Comment = '%1 = Rec."Add. To-Location Code"; %2 = Rec."Item No."; %3 = Rec.Colour; %4 = Rec."From-Location Code"';
        MustNotBeGreater_Err: Label '%1 must not be greater than %2.', Comment = '%1 = Rec.FieldCaption(Quantity); %2 = Rec."Quantity (calc.)"';

    procedure GetSplitQty(DiffSplitCount_P: Integer) Return: Decimal
    begin
        if "To Ignore" then
            exit(0);
        if "Split Line No." = 0 then
            "Split Line No." := "Line No.";
        CalcFields("Split Qty. for No. of Location");
        if ("Split Qty. for No. of Location" + DiffSplitCount_P) > 0 then begin
            Return := Round("Quantity (calc.)" / ("Split Qty. for No. of Location" + DiffSplitCount_P), 1, '=');
            if Return = 0 then
                Return := 1;
        end else
            Return := "Quantity (calc.)";
    end;

    procedure UpdateRelatedLines()
    var
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
        DiffSplitCount_L: Integer;
    begin
        RestackingInboundQuantity_LT.Reset();
        RestackingInboundQuantity_LT.SetRange("Document No.", "Document No.");
        RestackingInboundQuantity_LT.SetRange("Split Line No.", "Split Line No.");
        RestackingInboundQuantity_LT.SetRange("To Ignore", false);
        RestackingInboundQuantity_LT.SetFilter("Line No.", '<>%1', "Line No.");
        if RestackingInboundQuantity_LT.FindSet(true) then
            repeat
                case true of
                    "To Ignore" = xRec."To Ignore":
                        DiffSplitCount_L := 0;
                    "To Ignore" and (xRec."To Ignore" = false):
                        DiffSplitCount_L := -1;
                    ("To Ignore" = false) and xRec."To Ignore":
                        DiffSplitCount_L := 1;
                end;
                RestackingInboundQuantity_LT.Validate(Quantity, RestackingInboundQuantity_LT.GetSplitQty(DiffSplitCount_L));
                RestackingInboundQuantity_LT.Modify();
            until RestackingInboundQuantity_LT.Next() = 0;
    end;

    procedure SetSkipColourUpdate(SkipColourUpdate2: Boolean)
    begin
        SkipColourUpdate := SkipColourUpdate2;
    end;

    local procedure UpdateColourRecord(FromDelete: Boolean)
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
        BETFNRestackingInboundColour: Record "BET FN Restacking Inbound";
    begin
        if SkipColourUpdate or (Rec."Variant Code" = '') then
            exit;

        Rec.TestField("Document No.");
        Rec.TestField("Line No.");

        if FromDelete then begin
            // if the last size is delete, delete the whole colour
            BETFNRestackingInbound.Reset();
            BETFNRestackingInbound.SetRange("Document No.", Rec."Document No.");
            BETFNRestackingInbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
            BETFNRestackingInbound.SetRange("Item No.", Rec."Item No.");
            BETFNRestackingInbound.SetRange(Colour, Rec.Colour);
            BETFNRestackingInbound.SetRange("From-Location Code", Rec."From-Location Code");
            BETFNRestackingInbound.SetRange("To-Location Code", Rec."To-Location Code");
            BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');

            if BETFNRestackingInbound.IsEmpty() then begin
                BETFNRestackingInboundColour.Reset();
                BETFNRestackingInboundColour.SetRange("Document No.", Rec."Document No.");
                BETFNRestackingInboundColour.SetRange("Item No.", Rec."Item No.");
                BETFNRestackingInboundColour.SetRange(Colour, Rec.Colour);
                BETFNRestackingInboundColour.SetRange("From-Location Code", Rec."From-Location Code");
                BETFNRestackingInboundColour.SetRange("To-Location Code", Rec."To-Location Code");
                BETFNRestackingInboundColour.SetRange("Variant Code", '');
                BETFNRestackingInboundColour.ReadIsolation := BETFNRestackingInboundColour.ReadIsolation::UpdLock;
                BETFNRestackingInboundColour.FindFirst();    // must exist

                BETFNRestackingInboundColour.Delete(true);
                exit;
            end;
        end;

        // recalculate sums and checkmarks that can be manually set
        BETFNRestackingInbound.Reset();
        BETFNRestackingInbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingInbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingInbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingInbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingInbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingInbound.SetRange("To-Location Code", Rec."To-Location Code");
        BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');
        BETFNRestackingInbound.CalcSums(Quantity, "Quantity (calc.)");

        BETFNRestackingInboundColour.Reset();
        BETFNRestackingInboundColour.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingInboundColour.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingInboundColour.SetRange(Colour, Rec.Colour);
        BETFNRestackingInboundColour.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingInboundColour.SetRange("To-Location Code", Rec."To-Location Code");
        BETFNRestackingInboundColour.SetRange("Variant Code", '');
        BETFNRestackingInboundColour.ReadIsolation := BETFNRestackingInboundColour.ReadIsolation::UpdLock;
        BETFNRestackingInboundColour.FindFirst();    // must exist

        if not FromDelete then begin
            BETFNRestackingInbound.Quantity := BETFNRestackingInbound.Quantity + Rec.Quantity;
            BETFNRestackingInbound."Quantity (calc.)" := BETFNRestackingInbound."Quantity (calc.)" + Rec."Quantity (calc.)";
        end;

        BETFNRestackingInboundColour.Quantity := BETFNRestackingInbound.Quantity;
        BETFNRestackingInboundColour."Quantity (calc.)" := BETFNRestackingInbound."Quantity (calc.)";

        BETFNRestackingInbound.Reset();
        BETFNRestackingInbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingInbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingInbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingInbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingInbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingInbound.SetRange("To-Location Code", Rec."To-Location Code");
        BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');
        BETFNRestackingInbound.SetRange("To Ignore", false);

        if FromDelete then
            BETFNRestackingInboundColour."To Ignore" := BETFNRestackingInbound.IsEmpty()
        else
            BETFNRestackingInboundColour."To Ignore" := BETFNRestackingInbound.IsEmpty() and Rec."To Ignore";

        BETFNRestackingInboundColour.Modify(true);
    end;

    local procedure DeleteSizesFromColour()
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
    begin
        if SkipColourUpdate or (Rec."Variant Code" <> '') then
            exit;

        Rec.TestField("Document No.");
        Rec.TestField("Line No.");

        BETFNRestackingInbound.Reset();
        BETFNRestackingInbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingInbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingInbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingInbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingInbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingInbound.SetRange("To-Location Code", Rec."To-Location Code");
        BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');

        if not BETFNRestackingInbound.IsEmpty() then
            BETFNRestackingInbound.DeleteAll();    // no true here since we don't want to have any other automatic deletes
    end;
}

