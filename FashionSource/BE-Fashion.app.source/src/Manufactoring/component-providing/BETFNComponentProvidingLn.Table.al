/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407833 "BET FN Component Providing Ln"
{

    Caption = 'Component Providing Line';
    DrillDownPageId = "BET FN Component Providing Lns";
    LookupPageId = "BET FN Component Providing Lns";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Component Prov Dtl Ln" = rd,
        tabledata "BET FN Component Providing Hdr" = r,
        tabledata "Item Tracking Code" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Reservation Entry" = rimd,
        tabledata "Tracking Specification" = rimd;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Component Providing Hdr"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
                UnitofMeasureManagement_LC: Codeunit "Unit of Measure Management";
            begin
                TestField("Providing Registered", false);

                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;
                    "Description 2" := Item_LT."Description 2";
                    "Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
                    Item_LT.TestField("BET FN Providing Unit Of Meas");
                    "Providing Unit of Measure" := Item_LT."BET FN Providing Unit Of Meas";
                    "Qty. per Unit of Measure" := UnitofMeasureManagement_LC.GetQtyPerUnitOfMeasure(Item_LT, "Providing Unit of Measure");
                end else begin
                    "Item No. 2" := '';
                    Description := '';
                    "Description 2" := '';
                    "Ident Numbers Type Enum" := "Ident Numbers Type Enum"::Default;
                    "Providing Unit of Measure" := '';
                    "Qty. per Unit of Measure" := 0;
                end;

                Validate("Variant Code", '');
            end;
        }
        field(11; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item."No. 2";
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.");
                end else
                    Validate("Item No.", '');
            end;
        }
        field(12; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(13; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(14; "Component Base Unit of Measure"; Code[10])
        {
            Caption = 'Component Base Unit of Measure';
            TableRelation = "Unit of Measure";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Component Base Unit of Measure.';
        }
        field(15; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079203; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(20; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                MaterialProvidingHeader_LT: Record "BET FN Component Providing Hdr";
                ItemVariant_LT: Record "Item Variant";
                ComponentProvidingMgt_LC: Codeunit "BET FN Component Providing Mgt";
            begin
                TestField("Providing Registered", false);

                if "Variant Code" <> xRec."Variant Code" then begin
                    Colour := '';
                    "Colour Description" := '';
                    "Size Run" := '';
                    Size := '';
                end;

                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    ColoursAssigned_LT.Get("Item No.", ItemVariant_LT."BET FN Colour");
                    Colour := ItemVariant_LT."BET FN Colour";
                    "Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen("Colour Description"));
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    if CurrFieldNo <> 0 then begin
                        MaterialProvidingHeader_LT.Get("Document No.");

                        Clear(ComponentProvidingMgt_LC);
                        ComponentProvidingMgt_LC.UpdateInventoryForOneLine(MaterialProvidingHeader_LT, Rec, false);
                    end;
                end;
            end;
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                if "Size Run" <> xRec."Size Run" then
                    VerfiyFashionAttributes();
            end;
        }
        field(22; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                if Size <> xRec.Size then
                    VerfiyFashionAttributes();
            end;
        }
        field(23; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if ColoursAssigned_LT.Get("Item No.", Colour) then
                    "Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen("Colour Description"));

                if Colour <> xRec.Colour then
                    VerfiyFashionAttributes();
            end;
        }
        field(24; "Colour Description"; Text[30])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(30; "Providing Unit of Measure"; Code[10])
        {
            Caption = 'Providing Unit of Measure';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Providing Unit of Measure.';
        }
        field(31; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
            ToolTip = 'Specifies the quantity per Unit of Measure.';
        }
        field(50; "Component Location Code"; Code[10])
        {

            Caption = 'Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Component Location Code.';
        }
        field(100; "Quantity Reqiured (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Reqiured (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Reqiured (Base).';
        }
        field(101; "Inv.Qty. Vend. Location (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Qty. Vendor Location (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inv.Qty. Vend. Location (Base).';
        }
        field(102; "Inv. Qty. Comp. Loc. (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Qty. Component Location (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Inv. Qty. Comp. Loc. (Base).';
        }
        field(103; "Quantity to Provide (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Provide (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Provide (Base).';
            trigger OnValidate()
            begin
                "Quantity to Provide" := CalcQty("Quantity to Provide (Base)");
            end;
        }
        field(104; "Quantity to Transfer (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Transfer (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Transfer (Base).';
            trigger OnValidate()
            begin
                "Quantity to Transfer" := CalcQty("Quantity to Transfer (Base)");
            end;
        }
        field(105; "Qty. in Transf (Vendor) (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity in Transfer (Vendor) (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity in Transf (Vendor) (Base).';
        }
        field(106; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided (Base).';
            trigger OnValidate()
            begin
                "Quantity Provided" := CalcQty("Quantity Provided (Base)");
            end;
        }
        field(107; "Avail. Qty. (Vendor) (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Available Quantity (Vendor) (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Avail. Qty. (Vendor) (Base).';
        }
        field(108; "Balance to Provide"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Provide';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Provide.';
        }
        field(109; "Balance to Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Transfer';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Transfer.';
        }
        field(110; "Quantity to Provide"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Provide';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Provide.';
            trigger OnValidate()
            begin
                "Quantity to Provide (Base)" := CalcBaseQty("Quantity to Provide");
                CheckValues();
            end;
        }
        field(111; "Quantity to Transfer"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity to Transfer';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity to Transfer.';
            trigger OnValidate()
            begin
                "Quantity to Transfer (Base)" := CalcBaseQty("Quantity to Transfer");
                CheckValues();
            end;
        }
        field(112; "Balance to Provide (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Provide (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Provide (Base).';
        }
        field(113; "Balance to Transfer (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance to Transfer (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Balance to Transfer (Base).';
        }
        field(114; "Quantity Provided"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Provided';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided.';
            trigger OnValidate()
            begin
                "Quantity Provided (Base)" := CalcBaseQty("Quantity Provided");
            end;
        }
        field(200; "Providing Registered"; Boolean)
        {
            Caption = 'Providing Registered';
            ToolTip = 'Specifies if Providing is Registered.';
        }
        field(201; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
            TableRelation = "Lot No. Information"."Lot No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"));

            trigger OnValidate()
            begin
                TestField("Providing Registered", false);
                SyncItemTrackingFromLotNo();
                RefreshAfterItemTrackingChange(true);
            end;
        }
        field(202; "Additional Prov. Qty."; Decimal)
        {
            Caption = 'Additional Providing Quantity';
            ToolTip = 'Specifies the Additional Providing Quantity.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
        }
        field(203; "Storage Quantity"; Decimal)
        {
            Caption = 'Storage Quantity';
            ToolTip = 'Specifies the Storage Quantity.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
            begin
                BETFNComponentProvidingMgt.UpdateSingleLine(Rec);
            end;
        }
        field(204; "Qty. To Provide"; Decimal)
        {
            Caption = 'Qty. To Provide';
            ToolTip = 'Specifies the Qty. To Provide.';
            DecimalPlaces = 0 : 5;
            BlankZero = true;

            trigger OnValidate()
            var
                BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
                MissingInvErr: Label 'Quantity to provide must be <= %1', Comment = '%1';
            begin
                // Fehler, wenn bereitzustellende Menge > kompletter Bestand:
                if Rec."Qty. To Provide" > (Rec."Inv. Qty. Comp. Loc. (Base)" + Rec."Avail. Qty. (Vendor) (Base)") then
                    Error(MissingInvErr, (Rec."Inv. Qty. Comp. Loc. (Base)" + Rec."Avail. Qty. (Vendor) (Base)"));

                // mehr Menge beistellen, als Bedarf --> Delta in separatem Feld merken
                if Rec."Qty. To Provide" > Rec."Quantity Reqiured (Base)" then begin
                    Rec."Additional Prov. Qty." := Rec."Qty. To Provide" - Rec."Quantity Reqiured (Base)";    // Delta
                    Rec.Validate("Quantity to Provide (Base)", Rec."Quantity Reqiured (Base)");                 // FN-Beistellmenge = Bedarf
                end else begin
                    Rec."Additional Prov. Qty." := 0;            // Delta
                    Rec.Validate("Quantity to Provide (Base)", Rec."Qty. To Provide");
                end;

                BETFNComponentProvidingMgt.UpdateSingleLine(Rec);
            end;
        }
        field(205; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if the line is canceled.';
        }
        field(206; "Vendor Component Location Code"; Code[10])
        {
            Caption = 'Vendor Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Vendor Component Location Code.';
        }
        field(207; "Item Tracking Status"; Text[100])
        {
            Caption = 'Item Tracking Status';
            Editable = false;
            ToolTip = 'Specifies whether item tracking is required and complete for the current line.';
        }
        field(208; "Item Tracking Status Style"; Text[30])
        {
            Caption = 'Item Tracking Status Style';
            Editable = false;
            ToolTip = 'Specifies the page style for the item tracking status.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
    begin
        TestField("Providing Registered", false);

        DeleteItemTrackingLines();

        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetRange("Document No.", "Document No.");
        CompProvidingDetailLine_LT.SetRange("Document Line No.", "Line No.");
        if not CompProvidingDetailLine_LT.IsEmpty() then
            CompProvidingDetailLine_LT.DeleteAll(true);
    end;

    procedure OpenItemTrackingLines()
    var
        TrackingSourceChoiceInstrLbl: Label 'Select the source location for item tracking.';
        TrackingSourceChoiceLbl: Label 'Component Location,Vendor Location';
        Selection: Integer;
    begin
        TestField("Providing Registered", false);

        if not HasLotItemTracking() then
            exit;

        if HasMixedItemTrackingSources() then begin
            Selection := StrMenu(TrackingSourceChoiceLbl, 1, TrackingSourceChoiceInstrLbl);
            case Selection of
                0:
                    exit;
                1:
                    OpenTransferItemTrackingLines();
                2:
                    OpenVendorItemTrackingLines();
            end;
            exit;
        end;

        if GetTransferItemTrackingQtyBase() <> 0 then begin
            OpenTransferItemTrackingLines();
            exit;
        end;

        OpenVendorItemTrackingLines();
    end;

    procedure OpenTransferItemTrackingLines()
    begin
        OpenItemTrackingLinesForLocation("Component Location Code", GetTransferItemTrackingQtyBase(), false);
    end;

    procedure OpenVendorItemTrackingLines()
    begin
        OpenItemTrackingLinesForLocation("Vendor Component Location Code", GetVendorItemTrackingQtyBase(), true);
    end;

    procedure TestItemTrackingAssignmentsForRegistration()
    var
        TrackingIncompleteForTransferErr: Label 'Item tracking for quantity to transfer is incomplete for item %1.', Comment = '%1';
        TrackingIncompleteForVendorErr: Label 'Item tracking for direct vendor providing is incomplete for item %1.', Comment = '%1';
    begin
        if not HasLotItemTracking() then
            exit;

        if (GetTransferItemTrackingQtyBase() <> 0) and not IsItemTrackingCompleteForLocation("Component Location Code", GetTransferItemTrackingQtyBase()) then
            Error(TrackingIncompleteForTransferErr, "Item No.");

        if (GetVendorItemTrackingQtyBase() <> 0) and not IsItemTrackingCompleteForLocation("Vendor Component Location Code", GetVendorItemTrackingQtyBase()) then
            Error(TrackingIncompleteForVendorErr, "Item No.");

        ValidateVendorLotAssignmentsAreFree();
    end;

    local procedure OpenItemTrackingLinesForLocation(SourceLocationCode: Code[10]; TrackingQuantityBase: Decimal; InboundScan: Boolean)
    var
        SourceTrackingSpecification: Record "Tracking Specification";
        ItemTrackingLines: Page "Item Tracking Lines";
    begin
        if TrackingQuantityBase = 0 then
            exit;

        InitSourceTrackingSpecificationForLocation(SourceTrackingSpecification, TrackingQuantityBase, SourceLocationCode);

        ItemTrackingLines.SetSignFactor(-1);
        ItemTrackingLines.SetInbound(InboundScan);
        ItemTrackingLines.SetSourceSpec(SourceTrackingSpecification, GetItemTrackingAvailabilityDate());
        ItemTrackingLines.RunModal();
        if SourceLocationCode = "Vendor Component Location Code" then
            ValidateVendorLotAssignmentsAreFree();
        SetItemTrackingNonAvailabilityRelevant();
        ClearLotNoHelper();
        UpdateItemTrackingStatus();
        RefreshAfterItemTrackingChange(true);
        if not Rec.IsTemporary() then
            Modify();
    end;

    local procedure ValidateVendorLotAssignmentsAreFree()
    var
        ReservationEntry: Record "Reservation Entry";
        LastLotNo: Code[50];
        HasLastLotNo: Boolean;
    begin
        if not IsExtendedComponentProvidingLogicEnabled() then
            exit;

        if "Vendor Component Location Code" = '' then
            exit;

        LastLotNo := '';

        SetItemTrackingSourceFilterForLocation(ReservationEntry, "Vendor Component Location Code");
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        ReservationEntry.SetCurrentKey("Lot No.");
        if not ReservationEntry.FindSet() then
            exit;

        repeat
            if not HasLastLotNo then begin
                ValidateFreeVendorLotQuantity(ReservationEntry."Lot No.");
                LastLotNo := ReservationEntry."Lot No.";
                HasLastLotNo := true;
            end else
                if LastLotNo <> ReservationEntry."Lot No." then begin
                    ValidateFreeVendorLotQuantity(ReservationEntry."Lot No.");
                    LastLotNo := ReservationEntry."Lot No.";
                end;
        until ReservationEntry.Next() = 0;
    end;

    local procedure ValidateFreeVendorLotQuantity(LotNo: Code[50])
    var
        AvailableQtyBase: Decimal;
        CurrentLineAssignedQtyBase: Decimal;
        OtherAssignedQtyBase: Decimal;
        PhysicalInventoryQtyBase: Decimal;
        VendorLotAlreadyAssignedErr: Label 'Lot %1 at vendor location %2 is not freely available. Free quantity: %3. Selected quantity: %4.', Comment = '%1 = Lot No.; %2 = Vendor Location; %3 = Free Qty; %4 = Selected Qty';
    begin
        if LotNo = '' then
            exit;

        CurrentLineAssignedQtyBase := GetVendorLotAssignedQtyBaseForCurrentLine(LotNo);
        if CurrentLineAssignedQtyBase = 0 then
            exit;

        PhysicalInventoryQtyBase := GetPhysicalInventoryQtyBaseForVendorLot(LotNo);
        OtherAssignedQtyBase := GetVendorLotAssignedQtyBaseOnPurchaseComponentLines(LotNo) +
            GetVendorLotAssignedQtyBaseOnComponentProvidingLines(LotNo) +
            GetVendorLotAssignedQtyBaseOnTransferLines(LotNo) -
            CurrentLineAssignedQtyBase;

        AvailableQtyBase := PhysicalInventoryQtyBase - OtherAssignedQtyBase;
        if AvailableQtyBase < 0 then
            AvailableQtyBase := 0;

        if CurrentLineAssignedQtyBase > (AvailableQtyBase + 0.00001) then
            Error(
                VendorLotAlreadyAssignedErr,
                LotNo,
                "Vendor Component Location Code",
                CalcQty(AvailableQtyBase),
                CalcQty(CurrentLineAssignedQtyBase));
    end;

    local procedure GetPhysicalInventoryQtyBaseForVendorLot(LotNo: Code[50]): Decimal
    var
        BETFNCompProvInventory: Query "BET FN Comp. Prov. Inventory";
        InventoryQtyBase: Decimal;
    begin
        if LotNo = '' then
            exit(0);

        Clear(BETFNCompProvInventory);
        BETFNCompProvInventory.SetRange(ItemNo, "Item No.");
        BETFNCompProvInventory.SetRange(VariantCode, "Variant Code");
        BETFNCompProvInventory.SetFilter(LotNoFilter, LotNo);
        BETFNCompProvInventory.SetFilter(LocationCode, "Vendor Component Location Code");
        BETFNCompProvInventory.Open();
        if BETFNCompProvInventory.Read() then
            InventoryQtyBase := BETFNCompProvInventory.Quantity;

        exit(InventoryQtyBase);
    end;

    local procedure GetVendorLotAssignedQtyBaseForCurrentLine(LotNo: Code[50]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilterForLocation(ReservationEntry, "Vendor Component Location Code");
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetRange("Lot No.", LotNo);
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    local procedure GetVendorLotAssignedQtyBaseOnComponentProvidingLines(LotNo: Code[50]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        ReservationEntry.SetRange("Source Type", Database::"BET FN Component Providing Ln");
        ReservationEntry.SetRange("Item No.", "Item No.");
        ReservationEntry.SetRange("Variant Code", "Variant Code");
        ReservationEntry.SetRange("Location Code", "Vendor Component Location Code");
        ReservationEntry.SetRange("Source Batch Name", GetItemTrackingSourceBatchName("Vendor Component Location Code"));
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetRange("Lot No.", LotNo);
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    local procedure GetVendorLotAssignedQtyBaseOnPurchaseComponentLines(LotNo: Code[50]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        ReservationEntry.SetRange("Source Type", Database::"BET FN Purchase Component Line");
        ReservationEntry.SetRange("Item No.", "Item No.");
        ReservationEntry.SetRange("Variant Code", "Variant Code");
        ReservationEntry.SetRange("Location Code", "Vendor Component Location Code");
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetRange("Lot No.", LotNo);
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    local procedure GetVendorLotAssignedQtyBaseOnTransferLines(LotNo: Code[50]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        ReservationEntry.SetRange("Source Type", Database::"Transfer Line");
        ReservationEntry.SetRange("Item No.", "Item No.");
        ReservationEntry.SetRange("Variant Code", "Variant Code");
        ReservationEntry.SetRange("Location Code", "Vendor Component Location Code");
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetRange("Lot No.", LotNo);
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    local procedure IsExtendedComponentProvidingLogicEnabled(): Boolean
    var
        ProvidingSetup: Record "BET FN Providing Setup";
    begin
        if not ProvidingSetup.Get() then
            exit(false);

        exit(ProvidingSetup."Enable Ext. Comp. Prov. Logic");
    end;

    procedure RowID1(): Text[250]
    var
        ItemTrackingManagement: Codeunit "Item Tracking Management";
    begin
        exit(ItemTrackingManagement.ComposeRowID(
            Database::"BET FN Component Providing Ln",
            GetItemTrackingSourceSubtype(),
            "Document No.",
            GetItemTrackingSourceBatchName(GetDefaultTrackingLocationCode()),
            0,
            "Line No."));
    end;

    procedure RowID1ForLocation(LocationCode: Code[10]): Text[250]
    var
        ItemTrackingManagement: Codeunit "Item Tracking Management";
    begin
        exit(ItemTrackingManagement.ComposeRowID(
            Database::"BET FN Component Providing Ln",
            GetItemTrackingSourceSubtype(),
            "Document No.",
            GetItemTrackingSourceBatchName(LocationCode),
            0,
            "Line No."));
    end;

    procedure ClearLotNoHelper()
    begin
        if "Lot No." = '' then
            exit;

        Clear("Lot No.");
        if not Rec.IsTemporary() then
            Modify();
    end;

    local procedure RefreshAfterItemTrackingChange(CalcQuantity: Boolean)
    var
        ComponentProvidingHeader: Record "BET FN Component Providing Hdr";
        ComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
    begin
        if "Document No." = '' then
            exit;

        if not ComponentProvidingHeader.Get("Document No.") then
            exit;

        if (Rec."Lot No." <> '') and HasItemTrackingAssignment() then begin
            ComponentProvidingMgt.UpdateInventoryForOneLine(ComponentProvidingHeader, Rec, CalcQuantity);
            if not Rec.IsTemporary() then
                Modify();
        end
    end;

    procedure GetItemTrackingRequiredQtyBase(): Decimal
    begin
        exit(GetTrackingQuantityBase());
    end;

    procedure GetItemTrackingAssignedQtyBase(): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    procedure GetItemTrackingAssignedQtyBaseForLocation(LocationCode: Code[10]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilterForLocation(ReservationEntry, LocationCode);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    procedure HasItemTrackingAssignment(): Boolean
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        exit(not ReservationEntry.IsEmpty());
    end;

    procedure HasTrackedLot(LotNo: Code[50]): Boolean
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        if LotNo = '' then
            exit(false);

        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetRange("Lot No.", LotNo);
        exit(not ReservationEntry.IsEmpty());
    end;

    procedure IsItemTrackingComplete(): Boolean
    var
        RequiredQtyBase: Decimal;
        AssignedQtyBase: Decimal;
    begin
        if not HasLotItemTracking() then
            exit(true);

        RequiredQtyBase := GetItemTrackingRequiredQtyBase();
        AssignedQtyBase := GetItemTrackingAssignedQtyBase();

        if RequiredQtyBase = 0 then
            exit(AssignedQtyBase = 0);

        exit(Round(AssignedQtyBase - RequiredQtyBase, 0.00001) = 0);
    end;

    procedure IsItemTrackingCompleteForLocation(LocationCode: Code[10]; RequiredQtyBase: Decimal): Boolean
    var
        AssignedQtyBase: Decimal;
    begin
        if not HasLotItemTracking() then
            exit(true);

        AssignedQtyBase := GetItemTrackingAssignedQtyBaseForLocation(LocationCode);
        if RequiredQtyBase = 0 then
            exit(AssignedQtyBase = 0);

        exit(Round(AssignedQtyBase - RequiredQtyBase, 0.00001) = 0);
    end;

    procedure GetItemTrackingStatusText(): Text[100]
    var
        TrackingAssignedTxt: Label 'Assigned';
        TrackingCompleteTxt: Label 'Complete';
        TrackingCompleteMultiTxt: Label 'Complete (Multiple Lots)';
        TrackingMissingTxt: Label 'Missing';
        TrackingNotRequiredTxt: Label 'Not Required';
        TrackingPartialTxt: Label 'Partial';
    begin
        if not HasLotItemTracking() then
            exit(CopyStr(Format(TrackingNotRequiredTxt), 1, 100));

        if GetItemTrackingRequiredQtyBase() = 0 then begin
            if HasItemTrackingAssignment() then
                exit(CopyStr(Format(TrackingAssignedTxt), 1, 100));

            exit(CopyStr(Format(TrackingNotRequiredTxt), 1, 100));
        end;

        if IsItemTrackingComplete() then begin
            if HasItemTrackingAssignment() and (GetSingleItemTrackingLotNo() = '') then
                exit(CopyStr(Format(TrackingCompleteMultiTxt), 1, 100));

            exit(CopyStr(Format(TrackingCompleteTxt), 1, 100));
        end;

        if GetItemTrackingAssignedQtyBase() = 0 then
            exit(CopyStr(Format(TrackingMissingTxt), 1, 100));

        exit(CopyStr(Format(TrackingPartialTxt), 1, 100));
    end;

    procedure GetItemTrackingStatusStyle(): Text[30]
    begin
        if not HasLotItemTracking() then
            exit('');

        if GetItemTrackingRequiredQtyBase() = 0 then
            exit(GetPageStyleText(PageStyle::Subordinate));

        if IsItemTrackingComplete() then
            exit(GetPageStyleText(PageStyle::Favorable));

        if GetItemTrackingAssignedQtyBase() = 0 then
            exit(GetPageStyleText(PageStyle::Unfavorable));

        exit(GetPageStyleText(PageStyle::Attention));
    end;

    procedure UpdateItemTrackingStatus()
    begin
        if "Providing Registered" and ("Item Tracking Status" <> '') then
            exit;

        "Item Tracking Status" := GetItemTrackingStatusText();
        "Item Tracking Status Style" := GetItemTrackingStatusStyle();
    end;

    local procedure GetPageStyleText(Style: PageStyle): Text[30]
    begin
        case Style of
            PageStyle::Favorable:
                exit(Format(PageStyle::Favorable));
            PageStyle::Unfavorable:
                exit(Format(PageStyle::Unfavorable));
            PageStyle::Subordinate:
                exit(Format(PageStyle::Subordinate));
            PageStyle::Attention:
                exit(Format(PageStyle::Attention));
        end;
    end;

    local procedure SyncItemTrackingFromLotNo()
    var
        SourceTrackingSpecification: Record "Tracking Specification";
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        ItemTrackingLines: Page "Item Tracking Lines";
        TrackingQuantityBase: Decimal;
    begin
        if not HasLotItemTracking() then
            exit;

        TrackingQuantityBase := GetTrackingQuantityBase();
        DeleteItemTrackingLines();
        if ("Lot No." = '') or (TrackingQuantityBase = 0) then
            exit;

        InitSourceTrackingSpecification(SourceTrackingSpecification);

        TempTrackingSpecification := SourceTrackingSpecification;
        TempTrackingSpecification."Entry No." := 1;
        TempTrackingSpecification."Lot No." := "Lot No.";
        TempTrackingSpecification."Quantity (Base)" := TrackingQuantityBase;
        TempTrackingSpecification."Qty. to Handle (Base)" := TrackingQuantityBase;
        TempTrackingSpecification."Qty. to Invoice (Base)" := TrackingQuantityBase;
        TempTrackingSpecification."Qty. to Handle" := CalcQty(TrackingQuantityBase);
        TempTrackingSpecification."Qty. to Invoice" := CalcQty(TrackingQuantityBase);
        TempTrackingSpecification.Insert();

        ItemTrackingLines.SetSignFactor(-1);
        ItemTrackingLines.RegisterItemTrackingLines(SourceTrackingSpecification, GetItemTrackingAvailabilityDate(), TempTrackingSpecification);
        ValidateVendorLotAssignmentsAreFree();
        SetItemTrackingNonAvailabilityRelevant();
        UpdateItemTrackingStatus();
        ClearLotNoHelper();
    end;

    procedure SetItemTrackingNonAvailabilityRelevant()
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        if ReservationEntry.FindSet(true) then
            repeat
                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                ReservationEntry.Modify();
            until ReservationEntry.Next() = 0;
    end;

    local procedure InitSourceTrackingSpecification(var SourceTrackingSpecification: Record "Tracking Specification")
    begin
        InitSourceTrackingSpecificationForLocation(SourceTrackingSpecification, GetTrackingQuantityBase(), GetItemTrackingSourceLocationCode());
    end;

    local procedure InitSourceTrackingSpecificationForLocation(var SourceTrackingSpecification: Record "Tracking Specification"; TrackingQuantityBase: Decimal; SourceLocationCode: Code[10])
    begin
        Clear(SourceTrackingSpecification);
        SourceTrackingSpecification.InitTrackingSpecification(
            Database::"BET FN Component Providing Ln",
            GetItemTrackingSourceSubtype(),
            "Document No.",
            GetItemTrackingSourceBatchName(SourceLocationCode),
            0,
            "Line No.",
            "Variant Code",
            SourceLocationCode,
            "Qty. per Unit of Measure");
        SourceTrackingSpecification."Item No." := "Item No.";
        SourceTrackingSpecification.Description := Description;
        SourceTrackingSpecification.Positive := false;
        SourceTrackingSpecification."Quantity (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Handle (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Invoice (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Handle" := CalcQty(TrackingQuantityBase);
        SourceTrackingSpecification."Qty. to Invoice" := CalcQty(TrackingQuantityBase);
    end;

    local procedure GetTrackingQuantityBase(): Decimal
    var
        TotalProvideQtyBase: Decimal;
    begin
        TotalProvideQtyBase := Abs("Quantity to Provide (Base)") +
            Abs("Additional Prov. Qty.") +
            Abs(CalcBaseQty("Storage Quantity"));

        if "Quantity to Transfer (Base)" <> 0 then
            if Abs("Quantity to Transfer (Base)") > TotalProvideQtyBase then
                exit(Abs("Quantity to Transfer (Base)"))
            else
                exit(TotalProvideQtyBase);

        if TotalProvideQtyBase <> 0 then
            exit(TotalProvideQtyBase);

        exit(Abs("Quantity Reqiured (Base)"));
    end;

    local procedure GetTransferItemTrackingQtyBase(): Decimal
    begin
        exit(Abs("Quantity to Transfer (Base)"));
    end;

    local procedure GetVendorItemTrackingQtyBase(): Decimal
    var
        VendorQtyBase: Decimal;
    begin
        VendorQtyBase := GetTotalProvideItemTrackingQtyBase() + Abs(CalcBaseQty("Storage Quantity")) - GetTransferItemTrackingQtyBase();
        if VendorQtyBase < 0 then
            exit(0);

        exit(VendorQtyBase);
    end;

    local procedure GetTotalProvideItemTrackingQtyBase(): Decimal
    begin
        exit(Abs("Quantity to Provide (Base)") + Abs("Additional Prov. Qty."));
    end;

    local procedure GetDefaultTrackingLocationCode(): Code[10]
    begin
        if GetTransferItemTrackingQtyBase() <> 0 then
            exit("Component Location Code");

        exit("Vendor Component Location Code");
    end;

    local procedure GetItemTrackingSourceBatchName(LocationCode: Code[10]): Code[10]
    begin
        exit(CopyStr(LocationCode, 1, 10));
    end;

    local procedure HasMixedItemTrackingSources(): Boolean
    begin
        exit((GetTransferItemTrackingQtyBase() <> 0) and (GetVendorItemTrackingQtyBase() <> 0));
    end;

    local procedure GetItemTrackingSourceLocationCode(): Code[10]
    var
        ExistingTrackingLocationCode: Code[10];
    begin
        ExistingTrackingLocationCode := GetExistingItemTrackingLocationCode();
        if ExistingTrackingLocationCode <> '' then
            exit(ExistingTrackingLocationCode);

        if "Quantity to Transfer (Base)" <> 0 then
            exit("Component Location Code");

        exit("Vendor Component Location Code");
    end;

    local procedure GetExistingItemTrackingLocationCode(): Code[10]
    var
        ReservationEntry: Record "Reservation Entry";
        ExistingLocationCode: Code[10];
    begin
        Clear(ExistingLocationCode);
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if not ReservationEntry.FindSet() then
            exit('');

        repeat
            if ReservationEntry."Location Code" = '' then
                continue;

            if ExistingLocationCode = '' then begin
                ExistingLocationCode := ReservationEntry."Location Code";
                continue;
            end;

            if ExistingLocationCode <> ReservationEntry."Location Code" then
                exit('');
        until ReservationEntry.Next() = 0;

        exit(ExistingLocationCode);
    end;

    local procedure GetItemTrackingAvailabilityDate(): Date
    var
        ComponentProvidingHeader: Record "BET FN Component Providing Hdr";
    begin
        if ComponentProvidingHeader.Get("Document No.") then
            exit(ComponentProvidingHeader."Shipment Date");

        exit(0D);
    end;

    local procedure GetSingleItemTrackingLotNo(): Code[50]
    var
        ReservationEntry: Record "Reservation Entry";
        HasSingleLotNo: Boolean;
        SingleLotNo: Code[50];
    begin
        if not HasLotItemTracking() then
            exit('');

        SetItemTrackingSourceFilter(ReservationEntry);
        if ReservationEntry.FindSet() then
            repeat
                if ReservationEntry."Lot No." = '' then
                    continue;

                if not HasSingleLotNo then begin
                    SingleLotNo := ReservationEntry."Lot No.";
                    HasSingleLotNo := true;
                    continue;
                end;

                if SingleLotNo <> ReservationEntry."Lot No." then
                    exit('');
            until ReservationEntry.Next() = 0;

        exit(SingleLotNo);
    end;

    local procedure DeleteItemTrackingLines()
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        if ReservationEntry.IsEmpty() then
            exit;

        ReservationEntry.DeleteAll(true);
    end;

    procedure ResetItemTrackingForRecalculation()
    begin
        if not HasLotItemTracking() then begin
            UpdateItemTrackingStatus();
            exit;
        end;

        DeleteItemTrackingLines();
        ClearLotNoHelper();
        UpdateItemTrackingStatus();
    end;

    procedure SetItemTrackingSourceFilter(var ReservationEntry: Record "Reservation Entry")
    begin
        ReservationEntry.SetSourceFilter(Database::"BET FN Component Providing Ln", GetItemTrackingSourceSubtype(), "Document No.", "Line No.", true);
        ReservationEntry.SetRange("Source Prod. Order Line", 0);
        ApplyItemTrackingSourceBatchFilter(ReservationEntry);
    end;

    local procedure SetItemTrackingSourceFilterForLocation(var ReservationEntry: Record "Reservation Entry"; LocationCode: Code[10])
    begin
        ReservationEntry.SetSourceFilter(Database::"BET FN Component Providing Ln", GetItemTrackingSourceSubtype(), "Document No.", "Line No.", true);
        ReservationEntry.SetRange("Source Prod. Order Line", 0);
        ReservationEntry.SetRange("Source Batch Name", GetItemTrackingSourceBatchName(LocationCode));
    end;

    local procedure ApplyItemTrackingSourceBatchFilter(var ReservationEntry: Record "Reservation Entry")
    begin
        if HasMixedItemTrackingSources() and ("Component Location Code" <> "Vendor Component Location Code") then begin
            ReservationEntry.SetFilter(
                "Source Batch Name",
                '%1|%2',
                GetItemTrackingSourceBatchName("Component Location Code"),
                GetItemTrackingSourceBatchName("Vendor Component Location Code"));
            exit;
        end;

        ReservationEntry.SetFilter(
            "Source Batch Name",
            '%1|%2',
            GetItemTrackingSourceBatchName(GetDefaultTrackingLocationCode()),
            '');
    end;

    procedure HasLotItemTracking(): Boolean
    var
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        TempItemTrackingSetup: Record "Item Tracking Setup" temporary;
        ItemTrackingManagement: Codeunit "Item Tracking Management";
    begin
        if not IsExtendedComponentProvidingLogicEnabled() then
            exit(false);

        if "Item No." = '' then
            exit(false);

        if not Item.Get("Item No.") then
            exit(false);

        if (Item."Item Tracking Code" = '') or (not ItemTrackingCode.Get(Item."Item Tracking Code")) then
            exit(false);

        ItemTrackingManagement.GetItemTrackingSetup(
            ItemTrackingCode,
            Enum::"Item Ledger Entry Type"::Transfer,
            false,
            TempItemTrackingSetup);

        exit(TempItemTrackingSetup."Lot No. Required" or TempItemTrackingSetup."Lot No. Info Required");
    end;

    local procedure GetItemTrackingSourceSubtype(): Integer
    begin
        exit(0);
    end;

    local procedure CalcQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty / "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure VerfiyFashionAttributes()
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if CheckItemVariantExists(ItemVariant_LT, "Item No.", CopyStr(Colour, 1, 10), "Size Run", Size, true) then
            Validate("Variant Code", ItemVariant_LT.Code)
        else
            if "Variant Code" <> '' then begin
                TestField("Providing Registered", false);
                "Variant Code" := '';
            end;
    end;

    /// <summary>
    /// CheckItemVariantExists.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckItemVariantExists(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure CheckValues()
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CorrectionQty_L: Decimal;
        InvalidQuantityErr: Label '%1 is invalid. Change Quantities?', Comment = '%1';
        QuantityLessThanZeroErr: Label 'Quantity less than 0 is not allowed.';
        QuantityProvideMustNotBeGreaterThanAvailableQuantityErr: Label 'Quantity to provide must not be greater than available quantity.';
        QuantityProvideMustNotBeGreaterThanRequiredQuantityErr: Label 'Quantity to provide must not be greater than required quantity.';
        QuantityToTransferMustNotBeGreaterThanInventoryQuantityErr: Label 'Quantity to transfer must not be greater than inventory quantity (material location).';
    begin
        TestField("Providing Registered", false);

        //### alle Eingaben müssen >= 0 sein:
        if ("Quantity to Provide (Base)" < 0) or ("Quantity to Transfer (Base)" < 0) then
            Error(QuantityLessThanZeroErr);

        //### Menge Bereitstellung darf nicht größer als Bedarf sein:
        if ("Quantity to Provide (Base)" > "Quantity Reqiured (Base)") and ("Quantity to Provide (Base)" <> 0) then
            Error(QuantityProvideMustNotBeGreaterThanRequiredQuantityErr);

        //### Menge Bereitstellung + Zuschlag darf nicht größer sein als verfügbare Menge + umzulagernde Menge:
        if ("Quantity to Provide (Base)" > ("Avail. Qty. (Vendor) (Base)" + "Quantity to Transfer (Base)"))
            and ("Quantity to Provide (Base)" <> 0)
        then
            if ConfirmManagement.GetResponse(StrSubstNo(InvalidQuantityErr, FieldCaption("Quantity to Provide (Base)")), true) then begin
                CorrectionQty_L := "Quantity to Provide (Base)" - "Avail. Qty. (Vendor) (Base)" + "Quantity to Transfer (Base)";
                if CorrectionQty_L <> 0 then
                    if CorrectionQty_L > "Quantity to Provide (Base)" then begin
                        CorrectionQty_L := CorrectionQty_L - "Quantity to Provide (Base)";
                        "Quantity to Provide (Base)" := CorrectionQty_L;
                    end else begin
                        "Quantity to Provide (Base)" := "Quantity to Provide (Base)" - CorrectionQty_L;
                        CorrectionQty_L := 0;
                    end;
                Validate("Quantity to Provide (Base)");
            end else
                Error(QuantityProvideMustNotBeGreaterThanAvailableQuantityErr);

        //### Menge umzulagern darf nicht kleiner Bestand RWL sein - nicht bei Vorab-Bereitstellung prüfen
        if ("Quantity to Transfer (Base)" > "Inv. Qty. Comp. Loc. (Base)") and ("Quantity to Transfer (Base)" <> 0) then
            Error(QuantityToTransferMustNotBeGreaterThanInventoryQuantityErr);
    end;
}

