/// <summary>
/// [restacking]
/// </summary>
table 5594114 "BET FN Restacking Outbound"
{
    Caption = 'Restacking outbound Quantity';
    DrillDownPageId = "BET FN Restacking Outbound";
    LookupPageId = "BET FN Restacking Outbound";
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
        field(16; "From-Location Code"; Code[10])
        {
            Caption = 'From-Location Code';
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
        field(18; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
            Editable = false;
            BlankZero = true;
        }
        field(19; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(20; "Outbound Qty. (calc.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. to distribute (calc.)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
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
        field(52; "From-Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From-Location Code")));
            Caption = 'From-Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "From-Location Address"; Text[100])
        {
            CalcFormula = lookup(Location.Address where(Code = field("From-Location Code")));
            Caption = 'From-Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; "From-Location City"; Text[100])
        {
            CalcFormula = lookup(Location.City where(Code = field("From-Location Code")));
            Caption = 'From-Location City';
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
        field(102; "Sales Rate Colour From-Loc."; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate Colour From-Loc.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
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
        field(105; "No. of Weeks First Reeipt"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Weeks First Reeipt';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(108; "Qty. in Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. in Transfer (out)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(109; "Modified manually"; Boolean)
        {
            Caption = 'Modified manually';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(110; "To Ignore"; Boolean)
        {
            Caption = 'To Ignore';
            DataClassification = CustomerContent;
        }
        field(201; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(202; "Direct Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Direct Unit Cost';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(203; "Sales Margin"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        field(209; "Cust. Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            DataClassification = CustomerContent;
            TableRelation = "Customer Price Group".Code;
            Editable = false;
        }
        field(300; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
            Editable = false;
        }
        field(301; "From-Company"; Text[30])
        {
            Caption = 'From-Company';
            DataClassification = CustomerContent;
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
        }
        field(304; "Sorting of Sequence"; Integer)
        {
            BlankZero = true;
            Caption = 'Sorting of Sequence';
            DataClassification = CustomerContent;
        }
        field(305; "Qty. to distribute"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. to distribute';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;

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
            DataClassification = CustomerContent;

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
        }
        field(309; "Sales Margin %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin Percentage';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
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
            SumIndexFields = "Qty. to distribute", "Outbound Qty. (calc.)", Inventory;
        }
        key(Key5; "Document No.", "Sales Rate Colour From-Loc.")
        {
            MaintainSIFTIndex = false;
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
        DistrQty_L: Decimal;
        QtyMustNotBeGreater_Err: Label 'The qty. must not be greater than %1.\Max. qty. for loacation %4 is %2.\%3 are already distributed.', Comment = '%1 = MaxForThisLine_L; %2 = FromLocation_LT."Max. outbound Qty."; %3 = FromLocation_LT."Outbound Qty."; %4 = "From-Location Code"';
        Difference_L: Decimal;
        MaxForThisLine_L: Decimal;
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
                BETFNRestackingOutboundColour.LockTable();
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
        BETFNRestackingOutboundColour.LockTable();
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

