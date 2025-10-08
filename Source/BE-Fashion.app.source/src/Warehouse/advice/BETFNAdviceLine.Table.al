/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079407 "BET FN Advice Line"
{
    Caption = 'Advice Line';
    DrillDownPageId = "BET FN Advice Lines";
    LookupPageId = "BET FN Advice Lines";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Advice Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnLookup()
            begin
                LookUpModelCard(Rec);
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    Description := Item_LT.Description;
                    "Item No. 2" := Item_LT."No. 2";

                    if CurrFieldNo = FieldNo("Item No.") then
                        GetSingleFashionAttributes(Rec);

                end else begin
                    Description := '';
                    "Item No. 2" := '';
                    Validate("Variant Code", '');
                end;
            end;
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
            end;
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                "Quantity (Base)" := CalcBaseQty(Quantity);
                InitOutstandingQtys();
            end;
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'Barcode';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN GTIN Code", switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(56; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(8; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Posted Whse. Receipt No.';
            TableRelation = "Posted Whse. Receipt Header";
            ToolTip = 'Specifies the Posted Whse. Receipt No.';
        }
        field(9; "Posted Whse. Receipt Line No."; Integer)
        {
            Caption = 'Posted Whse. Receipt Line No.';
            ToolTip = 'Specifies the Posted Whse. Receipt Line No.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(11; "Qty. to Receive Total"; Decimal)
        {
            Caption = 'Qty. to Receive';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity to Receive Total.';
            trigger OnValidate()
            begin
                TestField("Item No.");
                TestField("Variant Code");

                "Qty. to Receive (Base)" := CalcBaseQty("Qty. to Receive Total");

                CheckQuantites(Rec);

                if "Qty. to Receive Total" > "Outstanding Quantity" then begin
                    "Outstanding Quantity" := Quantity - "Quantity Received Total";
                    "Quantity (Base)" := CalcBaseQty(Quantity);
                    "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
                end;
            end;
        }
        field(12; "Quantity Received Total"; Decimal)
        {
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Received Total.';
            trigger OnValidate()
            begin
                "Qty. Received (Base)" := CalcBaseQty("Quantity Received Total");

                "Outstanding Quantity" := Quantity - "Quantity Received Total";
                "Quantity (Base)" := CalcBaseQty(Quantity);
                "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
            end;
        }
        field(13; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Outstanding Quantity.';
            trigger OnValidate()
            begin
                "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
                Validate("Qty. to Receive Total", "Outstanding Quantity");
            end;
        }
        field(14; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(15; "Expected Receipt Date"; Date)
        {
            Caption = 'ETA';
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(20; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order),
                                                           "No." = field("Source No."));
            ToolTip = 'Specifies the Source No.';
        }
        field(21; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            ToolTip = 'Specifies the Source Line No.';
        }
        field(22; "Not orderd"; Boolean)
        {
            Caption = 'Not orderd';
            ToolTip = 'Specifies if the item was not ordered.';
        }
        field(23; "Purch. Order Outst. Quantity"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                            "Document No." = field("Source No."),
                                                                            "Line No." = field("Source Line No.")));
            Caption = 'Purch. Order Outst. Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Purch. Order Outst. Quantity.';
        }
        field(24; "Ignore in Availability"; Boolean)
        {
            Caption = 'Ignore in Availability';
        }
        field(25; "Planned Quality Quantity TMP"; Decimal)
        {
            Caption = 'Planned Quality Quantity TMP';
        }
        field(26; "Quantity (Order)"; Decimal)
        {

            CalcFormula = sum("Purchase Line".Quantity where("Document Type" = const(Order),
                                                              "Document No." = field("Source No."),
                                                              "Line No." = field("Source Line No.")));
            Caption = 'Quantity (Order)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity (Order).';
        }
        field(27; "Quantity Canceled (Order)"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."BET FN Canceled Quantity" where("Document Type" = const(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Caption = 'Quantity Canceled (Order)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Whse. Outstanding Qty. (Base)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Warehouse Receipt Line"."Qty. Outstanding (Base)" where("Source Type" = const(5079407),
                                                                                        "Source Subtype" = const("0"),
                                                                                        "Source No." = field("Document No."),
                                                                                        "Source Line No." = field("Line No.")));
            Caption = 'Whse. Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            begin
                LookUpModelCard(Rec);
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");

                        if CurrFieldNo = FieldNo("Item No. 2") then
                            GetSingleFashionAttributes(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(31; "Qty.to Receive Part QM"; Decimal)
        {
            Caption = 'Qty.to Receive Part QM';
            ToolTip = 'Specifies the Quantity to Receive Part QM.';
            trigger OnValidate()
            begin
                CheckQuantites(Rec);
                "Qty.to Receive Part QM (Base)" := CalcBaseQty("Qty.to Receive Part QM");
            end;
        }
        field(32; "Qty. Received Part QM"; Decimal)
        {
            Caption = 'Qty. Received Part QM';
            ToolTip = 'Specifies the "Quantity Received Part QM".';
            trigger OnValidate()
            begin
                "Qty. Received Part QM (Base)" := CalcBaseQty("Qty. Received Part QM");
            end;
        }
        field(33; Comment; Boolean)
        {

            CalcFormula = exist("Purch. Comment Line" where("Document Type" = filter(Order),
                                                             "No." = field("Source No."),
                                                             "Document Line No." = field("Source Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Comment.';
        }
        field(34; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(35; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(36; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(37; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(38; "Target Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(39; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if the line is canceled.';
        }
        field(40; "Canceled Qty."; Decimal)
        {
            Caption = 'Qty. Canceled';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the cancelled quantity.';
            trigger OnValidate()
            begin
                "Canceled Qty. (Base)" := CalcBaseQty("Canceled Qty.");
            end;
        }
        field(41; "Origin Order No."; Code[20])
        {
            Caption = 'Origin Order No.';
        }
        field(42; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
        }
        field(43; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(44; "Missing Qty. in Adv.Finished"; Decimal)
        {
            BlankZero = true;
            Caption = 'Missing Qty. in Advice Finished';
            DecimalPlaces = 0 : 2;
            trigger OnValidate()
            begin
                "Miss. Qty. in Adv. Fin. (Base)" := CalcBaseQty("Missing Qty. in Adv.Finished")
            end;
        }
        field(45; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(46; "Outstanding Quantity (Base)"; Decimal)
        {
            Caption = 'Outstanding Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(47; "Qty. to Receive (Base)"; Decimal)
        {
            Caption = 'Qty. to Receive (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                Validate("Qty. to Receive Total", "Qty. to Receive (Base)");
            end;
        }
        field(48; "Qty. Received (Base)"; Decimal)
        {
            Caption = 'Qty. Received (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                "Qty. Received (Base)" := CalcBaseQty("Quantity Received Total");
            end;
        }
        field(49; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(50; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(51; "Miss. Qty. in Adv. Fin. (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Miss. Qty. in Adv. Fin. (Base)';
            DecimalPlaces = 0 : 2;
            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                "Missing Qty. in Adv.Finished" := "Miss. Qty. in Adv. Fin. (Base)";
            end;
        }
        field(52; "Qty.to Receive Part QM (Base)"; Decimal)
        {
            Caption = 'Qty.to Receive Part QM (Base)';

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                "Qty.to Receive Part QM" := "Qty.to Receive Part QM (Base)";
            end;
        }
        field(53; "Qty. Received Part QM (Base)"; Decimal)
        {
            Caption = 'Qty. Received Part QM (Base)';
            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                "Qty. Received Part QM" := "Qty. Received Part QM (Base)";
            end;
        }
        field(54; "Canceled Qty. (Base)"; Decimal)
        {
            Caption = 'Canceled Qty. (Base)';
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                "Canceled Qty." := "Canceled Qty. (Base)";
            end;
        }
        field(55; "Order Quantity Canceled"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."BET FN Quantity Canceled" where("Document Type" = const(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Caption = 'Quantity Canceled (Order)';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size)
        {
            IncludedFields = "Quantity Received Total", "Outstanding Quantity", "Outstanding Quantity (Base)";
        }
        key(Key3; "Item No.", "Variant Code", "Location Code", "Expected Receipt Date", "Ignore in Availability")
        {
            IncludedFields = "Outstanding Quantity", "Outstanding Quantity (Base)";
        }
        key(Key4; "Document No.", "Source No.", "Item No.", Colour, "Size Run")
        {
            IncludedFields = Quantity;
        }
        key(Key5; "Source No.", "Source Line No.")
        {
            IncludedFields = "Quantity Received Total";
        }
        key(Key6; "Document No.")
        {
            IncludedFields = "Quantity Received Total";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
    begin
        BETFNAdviceHeader.Get("Document No.");

        if (CurrFieldNo = 0) and ("Posted Whse. Receipt No." <> '') then
            BETFNAdviceHeader.TestField("Automatically created", false);

        if (CurrFieldNo = 0) and ("Posted Whse. Receipt No." = '') then begin
            TestField("Qty. to Receive Total", 0);
            TestField("Quantity Received Total", 0);
        end;
    end;

    /// <summary>
    /// VerifyFashionAttributes.
    /// </summary>
    /// <param name="BETFNAdviceLine">VAR Record "BET FN Advice Line".</param>
    /// <param name="CalledByFieldNo">Integer.</param>
    procedure VerifyFashionAttributes(var BETFNAdviceLine: Record "BET FN Advice Line"; CalledByFieldNo: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
    begin
        OnBeforeVerifyFashionAttributes(BETFNAdviceLine, CalledByFieldNo, IsHandled);
        if IsHandled then
            exit;

        if BETFNAdviceLine."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo in [BETFNAdviceLine.FieldNo("Variant Code")]:

                if BETFNAdviceLine."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BETFNAdviceLine."Item No.", BETFNAdviceLine."Variant Code");
                    BETFNAdviceLine."Size Run" := ItemVariant_LT."BET FN Size Run";
                    BETFNAdviceLine.Size := ItemVariant_LT."BET FN Size";
                    BETFNAdviceLine.Colour := ItemVariant_LT."BET FN Colour";
                    BETFNAdviceLine.Validate("Size Run");
                    BETFNAdviceLine.Validate(Size);
                    BETFNAdviceLine.Validate(Colour);
                end else begin
                    BETFNAdviceLine.Validate("Size Run", '');
                    BETFNAdviceLine.Validate(Size, '');
                    BETFNAdviceLine.Validate(Colour, '');
                end;
            (CalledByFieldNo = BETFNAdviceLine.FieldNo("Size Run")) or
            (CalledByFieldNo = BETFNAdviceLine.FieldNo(Size)) or
            (CalledByFieldNo = BETFNAdviceLine.FieldNo(Colour)):

                if (BETFNAdviceLine."Size Run" <> '') and (BETFNAdviceLine.Size <> '') and (BETFNAdviceLine.Colour <> '') then begin
                    GetItemVariant(ItemVariant_LT, BETFNAdviceLine."Item No.", BETFNAdviceLine."Size Run",
                                BETFNAdviceLine.Size, BETFNAdviceLine.Colour, true);
                    if ItemVariant_LT.Code <> BETFNAdviceLine."Variant Code" then
                        BETFNAdviceLine.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if BETFNAdviceLine."Variant Code" <> '' then
                        BETFNAdviceLine.Validate("Variant Code", '');
        end;
    end;

    /// <summary>
    /// GetItemVariant.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="ThrowError">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; SizeRunCode: Code[10]; SizeCode: Code[10]; ColourCode: Code[35]; ThrowError: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Size Run", SizeRunCode);
        ItemVariant.SetRange("BET FN Size", SizeCode);
        ItemVariant.SetRange("BET FN Colour", ColourCode);
        if ThrowError then begin
            ItemVariant.FindFirst();
            if ItemVariant.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant.FieldCaption("Item No."), ItemVariant."Item No.",
                  ItemVariant.FieldCaption("BET FN Size Run"), ItemVariant."BET FN Size Run",
                  ItemVariant.FieldCaption("BET FN Size"), ItemVariant."BET FN Size",
                  ItemVariant.FieldCaption("BET FN Colour"), ItemVariant."BET FN Colour");
        end else
            if ItemVariant.FindFirst() and (ItemVariant.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    /// <summary>
    /// GetSingleFashionAttributes.
    /// </summary>
    /// <param name="BETFNAdviceLine">VAR Record "BET FN Advice Line".</param>
    procedure GetSingleFashionAttributes(var BETFNAdviceLine: Record "BET FN Advice Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
    begin
        if BETFNAdviceLine."Item No." = '' then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", BETFNAdviceLine."Item No.");
        if ItemVariant.Find('-') and (ItemVariant.Next() = 0) then
            BETFNAdviceLine.Validate("Variant Code", ItemVariant.Code)
        else begin
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", BETFNAdviceLine."Item No.");
            if BETFNColoursAssigned.Find('-') and (BETFNColoursAssigned.Next() = 0) then
                BETFNAdviceLine.Validate(Colour, BETFNColoursAssigned."Colour Code");

            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetRange("Item No.", BETFNAdviceLine."Item No.");
            if BETFNSizeRunsAssigned.Find('-') and (BETFNSizeRunsAssigned.Next() = 0) then begin
                BETFNAdviceLine.Validate("Size Run", BETFNSizeRunsAssigned."Size Run");

                BETFNSizesAssigned.Reset();
                BETFNSizesAssigned.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
                if BETFNSizesAssigned.Find('-') and (BETFNSizesAssigned.Next() = 0) then
                    BETFNAdviceLine.Validate(Size, BETFNSizesAssigned.Size);
            end;
        end;
    end;

    /// <summary>
    /// CheckQuantites.
    /// </summary>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    procedure CheckQuantites(BETFNAdviceLine: Record "BET FN Advice Line")
    var
        CannotBeLargerThanErr: Label '%1 cannot be larger than %2.', Comment = '%1, %2';
    begin
        if BETFNAdviceLine."Qty.to Receive Part QM" > BETFNAdviceLine."Qty. to Receive Total" then
            Error(CannotBeLargerThanErr, BETFNAdviceLine.FieldCaption("Qty.to Receive Part QM"),
                            BETFNAdviceLine.FieldCaption("Qty. to Receive Total"));
    end;

    /// <summary>
    /// LookUpModelCard.
    /// </summary>
    /// <param name="BETFNAdviceLine">Record "BET FN Advice Line".</param>
    procedure LookUpModelCard(BETFNAdviceLine: Record "BET FN Advice Line")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "BET FN Model Card";
    begin
        Clear(Item_LT);
        Item_LT.SetRange("No.", BETFNAdviceLine."Item No.");
        Clear(ModelCard_LP);
        ModelCard_LP.SetTableView(Item_LT);
        ModelCard_LP.RunModal();
    end;

    /// <summary>
    /// ValidateShortcutDimCode.
    /// </summary>
    /// <param name="FieldNumber">Integer.</param>
    /// <param name="ShortcutDimCode">VAR Code[20].</param>
    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
    end;

    /// <summary>
    /// LookupShortcutDimCode.
    /// </summary>
    /// <param name="FieldNumber">Integer.</param>
    /// <param name="ShortcutDimCode">VAR Code[20].</param>
    procedure LookupShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.LookupDimValueCode(FieldNumber, ShortcutDimCode);
        ValidateShortcutDimCode(FieldNumber, ShortcutDimCode);
    end;

    /// <summary>
    /// ShowShortcutDimCode.
    /// </summary>
    /// <param name="ShortcutDimCode">VAR array[8] of Code[20].</param>
    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.GetShortcutDimensions("Dimension Set ID", ShortcutDimCode);
    end;

    /// <summary>
    /// ShowDimensions.
    /// </summary>
    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
        AdviceLbl: Label 'Advice';
    begin
        "Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet("Dimension Set ID", StrSubstNo('%1 %2 %3', AdviceLbl, "Document No.", "Line No."));
        DimMgt_LC.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    /// <summary>
    /// InitOutstandingQtys.
    /// </summary>
    procedure InitOutstandingQtys()
    begin
        Validate("Outstanding Quantity", Quantity - "Quantity Received Total");
        "Outstanding Quantity (Base)" := "Quantity (Base)" - "Qty. Received (Base)";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyFashionAttributes(var BETFNAdviceLine: Record "BET FN Advice Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}

