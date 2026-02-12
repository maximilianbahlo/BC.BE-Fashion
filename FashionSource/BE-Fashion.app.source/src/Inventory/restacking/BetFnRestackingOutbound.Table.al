/// <summary>
/// [restacking]
/// </summary>
table 5594114 "BET FN Restacking Outbound"
{
    Caption = 'Restacking outbound Quantity';
    DrillDownPageId = "BET FN Restacking Outbound";
    LookupPageId = "BET FN Restacking Outbound";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Restacking From-Loc." = r,
                      tabledata "BET FN Restacking Outbound" = rmd,
                      tabledata "BET FN Size Runs Total" = r,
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
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
            NotBlank = true;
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
        field(16; "From-Location Code"; Code[10])
        {
            Caption = 'From-Location Code';
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the From-Location Code.';
        }
        field(17; Size; Code[10])
        {
            Caption = 'Size';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(18; Indentation; Integer)
        {
            Caption = 'Indentation';
            Editable = false;
            BlankZero = true;
        }
        field(19; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(20; "Outbound Qty. (calc.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. to distribute (calc.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Qty. to distribute (calc.).';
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
        field(100; Inventory; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Inventory.';
        }
        field(102; "Sales Rate Colour From-Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour From-Loc.';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Sales Rate Colour From-Loc..';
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
        field(105; "No. of Weeks First Reeipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Reeipt';
            Editable = false;
            ToolTip = 'Specifies the No. of Weeks First Reeipt.';
        }
        field(108; "Qty. in Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. in Transfer (out)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Qty. in Transfer (out).';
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
        }
        field(201; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Price.';
        }
        field(202; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Direct Unit Cost.';
        }
        field(203; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Sales Margin.';
        }
        field(209; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            Editable = false;
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(300; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            Editable = false;
        }
        field(301; "From-Company"; Text[30])
        {
            Caption = 'From-Company';
            TableRelation = Company.Name;
            Editable = false;
        }
        field(302; "Outbound Qty."; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Restacking Inbound".Quantity where("Document No." = field("Document No."),
                                                                          "From-Location Code" = field("From-Location Code"),
                                                                          "To Ignore" = const(false),
                                                                          "Item No." = field("Item No."),
                                                                          Colour = field(Colour)));
            Caption = 'Outbound Qty.';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Outbound Qty..';
        }
        field(304; "Sorting of Sequence"; Integer)
        {
            BlankZero = true;
            Caption = 'Sorting of Sequence';
        }
        field(305; "Qty. to distribute"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. to distribute';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Qty. to distribute.';
            trigger OnValidate()
            begin
                if CurrFieldNo <> 0 then
                    Rec.TestField("Variant Code");

                if "Qty. to distribute" > "Outbound Qty. (calc.)" then
                    Error(MustNotBeGreater_Err, FieldCaption("Qty. to distribute"), "Outbound Qty. (calc.)");
                "To distribute" := "Qty. to distribute" > 0;
            end;
        }
        field(306; "To distribute"; Boolean)
        {
            Caption = 'To distribute';
            ToolTip = 'Specifies the To distribute.';
            trigger OnValidate()
            var
                FromLocation_LT: Record "BET FN Restacking From-Loc.";
                RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
            begin
                Rec.TestField("Variant Code");

                if "To distribute" <> xRec."To distribute" then
                    if "To distribute" then begin
                        TestField("Document No.");
                        TestField("From-Location Code");
                        FromLocation_LT.Get("Document No.", "From-Location Code");
                        "Qty. to distribute" := RestackingMgt_LC.GetOutboundQty(FromLocation_LT, Rec);
                    end else
                        "Qty. to distribute" := 0;
            end;
        }
        field(307; "First To-Location"; Code[10])
        {
            CalcFormula = lookup("BET FN Restacking Inbound"."To-Location Code" where("Document No." = field("Document No."),
                                                                                       "From-Location Code" = field("From-Location Code"),
                                                                                       "Item No." = field("Item No."),
                                                                                       Colour = field(Colour)));
            Caption = 'First To-Location';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the First To-Location.';
        }
        field(308; "No. of To-Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = count("BET FN Restacking Inbound" where("Document No." = field("Document No."),
                                                                   "From-Location Code" = field("From-Location Code"),
                                                                   Colour = field(Colour),
                                                                   "Item No." = field("Item No.")));
            Caption = 'No. of To-Locations';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. of To-Locations.';
        }
        field(309; "Sales Margin %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin Percentage';
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the Sales Margin Percentage.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Sorting of Sequence")
        {
        }
        key(Key3; Inventory)
        {
        }
        key(Key4; "From-Location Code")
        {
            IncludedFields = "Qty. to distribute", "Outbound Qty. (calc.)", Inventory;
        }
        key(Key5; "Document No.", "Sales Rate Colour From-Loc.")
        {
        }
        key(Key6; "Document No.", "From-Location Code", "Item No.", Colour, "Variant Code")
        {
            IncludedFields = "Qty. to distribute", "Outbound Qty. (calc.)";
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

    trigger OnModify()
    begin
        UpdateColourRecord(false);
    end;

    trigger OnDelete()
    begin
        UpdateColourRecord(true);
        DeleteSizesFromColour();
    end;

    var
        SkipColourUpdate: Boolean;
        MustNotBeGreater_Err: Label '%1 must not be greater than %2.', Comment = '%1 = Rec.FieldCaption("Qty. to distribute"), %2 = Rec."Outbound Qty. (calc.)"';

    procedure ShowSizeRunCard()
    var
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
    begin
        SizeRunsTotal_LT.Get("Size Run");
        SizeRunsTotal_LT.SetRecFilter();
        Page.Run(Page::"BET FN Size Run Card", SizeRunsTotal_LT);
    end;

    procedure CheckMaxDistrQty(DistrQty_P: Decimal; xDistrQty_P: Decimal)
    var
        FromLocation_LT: Record "BET FN Restacking From-Loc.";
        Difference_L: Decimal;
        DistrQty_L: Decimal;
        MaxForThisLine_L: Decimal;
        QtyMustNotBeGreater_Err: Label 'The qty. must not be greater than %1.\Max. qty. for loacation %4 is %2.\%3 are already distributed.', Comment = '%1 = MaxForThisLine_L; %2 = FromLocation_LT."Max. outbound Qty."; %3 = FromLocation_LT."Outbound Qty."; %4 = "From-Location Code"';
    begin
        if DistrQty_P = 0 then
            exit;
        if DistrQty_P = xDistrQty_P then
            exit;
        TestField("Document No.");
        TestField("From-Location Code");
        FromLocation_LT.Get("Document No.", "From-Location Code");
        if FromLocation_LT."Max. outbound Qty." > 0 then begin
            FromLocation_LT.CalcFields("Outbound Qty.");
            DistrQty_L := DistrQty_P;
            Difference_L := DistrQty_P - xDistrQty_P;
            if (FromLocation_LT."Outbound Qty." + Difference_L) > FromLocation_LT."Max. outbound Qty." then
                DistrQty_L := FromLocation_LT."Max. outbound Qty." - FromLocation_LT."Outbound Qty." - xDistrQty_P;
            if DistrQty_L < DistrQty_P then begin
                MaxForThisLine_L := FromLocation_LT."Max. outbound Qty." - FromLocation_LT."Outbound Qty." + xDistrQty_P;
                if MaxForThisLine_L < 0 then
                    MaxForThisLine_L := 0;
                Error(QtyMustNotBeGreater_Err, MaxForThisLine_L, FromLocation_LT."Max. outbound Qty.", FromLocation_LT."Outbound Qty.", "From-Location Code");
            end;
        end;
    end;

    procedure SetSkipColourUpdate(SkipColourUpdate2: Boolean)
    begin
        SkipColourUpdate := SkipColourUpdate2;
    end;

    local procedure UpdateColourRecord(FromDelete: Boolean)
    var
        BETFNRestackingOutbound: Record "BET FN Restacking Outbound";
        BETFNRestackingOutboundColour: Record "BET FN Restacking Outbound";
    begin
        if SkipColourUpdate or (Rec."Variant Code" = '') then
            exit;

        Rec.TestField("Document No.");
        Rec.TestField("Line No.");

        if FromDelete then begin
            // if the last size is delete, delete the whole colour
            BETFNRestackingOutbound.Reset();
            BETFNRestackingOutbound.SetRange("Document No.", Rec."Document No.");
            BETFNRestackingOutbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
            BETFNRestackingOutbound.SetRange("Item No.", Rec."Item No.");
            BETFNRestackingOutbound.SetRange(Colour, Rec.Colour);
            BETFNRestackingOutbound.SetRange("From-Location Code", Rec."From-Location Code");
            BETFNRestackingOutbound.SetFilter("Variant Code", '<>%1', '');

            if BETFNRestackingOutbound.IsEmpty() then begin
                BETFNRestackingOutboundColour.Reset();
                BETFNRestackingOutboundColour.SetRange("Document No.", Rec."Document No.");
                BETFNRestackingOutboundColour.SetRange("Item No.", Rec."Item No.");
                BETFNRestackingOutboundColour.SetRange(Colour, Rec.Colour);
                BETFNRestackingOutboundColour.SetRange("From-Location Code", Rec."From-Location Code");
                BETFNRestackingOutboundColour.SetRange("Variant Code", '');
                BETFNRestackingOutboundColour.ReadIsolation := BETFNRestackingOutboundColour.ReadIsolation::UpdLock;
                BETFNRestackingOutboundColour.FindFirst();    // must exist

                BETFNRestackingOutboundColour.Delete(true);
                exit;
            end;
        end;

        // recalculate sums and checkmarks that can be manually set
        BETFNRestackingOutbound.Reset();
        BETFNRestackingOutbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingOutbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingOutbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingOutbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingOutbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingOutbound.SetFilter("Variant Code", '<>%1', '');
        BETFNRestackingOutbound.CalcSums("Outbound Qty. (calc.)", "Qty. to distribute");

        BETFNRestackingOutboundColour.Reset();
        BETFNRestackingOutboundColour.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingOutboundColour.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingOutboundColour.SetRange(Colour, Rec.Colour);
        BETFNRestackingOutboundColour.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingOutboundColour.SetRange("Variant Code", '');
        BETFNRestackingOutboundColour.ReadIsolation := BETFNRestackingOutboundColour.ReadIsolation::UpdLock;
        BETFNRestackingOutboundColour.FindFirst();    // must exist

        if not FromDelete then begin
            BETFNRestackingOutbound."Qty. to distribute" := BETFNRestackingOutbound."Qty. to distribute" + Rec."Qty. to distribute";
            BETFNRestackingOutbound."Outbound Qty. (calc.)" := BETFNRestackingOutbound."Outbound Qty. (calc.)" + Rec."Outbound Qty. (calc.)";
        end;

        BETFNRestackingOutboundColour."Qty. to distribute" := BETFNRestackingOutbound."Qty. to distribute";
        BETFNRestackingOutboundColour."Outbound Qty. (calc.)" := BETFNRestackingOutbound."Outbound Qty. (calc.)";

        BETFNRestackingOutbound.Reset();
        BETFNRestackingOutbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingOutbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingOutbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingOutbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingOutbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingOutbound.SetFilter("Variant Code", '<>%1', '');
        BETFNRestackingOutbound.SetRange("To Ignore", false);

        if FromDelete then
            BETFNRestackingOutboundColour."To Ignore" := BETFNRestackingOutbound.IsEmpty()
        else
            BETFNRestackingOutboundColour."To Ignore" := BETFNRestackingOutbound.IsEmpty() and Rec."To Ignore";

        BETFNRestackingOutbound.SetRange("To Ignore");
        BETFNRestackingOutbound.SetRange("To distribute", false);

        if FromDelete then
            BETFNRestackingOutboundColour."To distribute" := BETFNRestackingOutbound.IsEmpty()
        else
            BETFNRestackingOutboundColour."To distribute" := BETFNRestackingOutbound.IsEmpty() and Rec."To distribute";

        BETFNRestackingOutboundColour.Modify(true);
    end;

    local procedure DeleteSizesFromColour()
    var
        BETFNRestackingOutbound: Record "BET FN Restacking Outbound";
    begin
        if SkipColourUpdate or (Rec."Variant Code" <> '') then
            exit;

        Rec.TestField("Document No.");
        Rec.TestField("Line No.");

        BETFNRestackingOutbound.Reset();
        BETFNRestackingOutbound.SetRange("Document No.", Rec."Document No.");
        BETFNRestackingOutbound.SetFilter("Line No.", '<>%1', Rec."Line No.");
        BETFNRestackingOutbound.SetRange("Item No.", Rec."Item No.");
        BETFNRestackingOutbound.SetRange(Colour, Rec.Colour);
        BETFNRestackingOutbound.SetRange("From-Location Code", Rec."From-Location Code");
        BETFNRestackingOutbound.SetFilter("Variant Code", '<>%1', '');

        if not BETFNRestackingOutbound.IsEmpty() then
            BETFNRestackingOutbound.DeleteAll();    // no true here since we don't want to have any other automatic deletes
    end;
}

