/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
table 5079284 "BET FN Item Request Line"
{
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Rejected Items";
    DrillDownPageId = "BET FN Rejected Items";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Item Request Header" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
#pragma warning disable AL0432
                      tabledata "BET FN EAN" = r,
#pragma warning restore AL0432
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Transfer Header" = r,
                      tabledata "Transfer Line" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Item Request Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item No. of the line.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Item No."));
                GetItemRequestHeader();

                BETFNItemRequestHeader.TestField("Order Date");
                "Order Date" := BETFNItemRequestHeader."Order Date";
                "Location Code" := BETFNItemRequestHeader."Location Code";

                if xRec."Item No." <> Rec."Item No." then begin
                    Size := '';
                    "Size Run" := '';
                    Colour := '';
                    "Variant Code" := '';
                    "Transfer-from Code" := '';
                    "GTIN Code" := '';
                end;

                if Rec."Item No." <> '' then begin
                    GetItem();

                    Item.TestField(Blocked, false);
                    Item.TestField("Gen. Prod. Posting Group");

                    if Item.Type = Item.Type::Inventory then
                        Item.TestField("Inventory Posting Group");
                    Description := Item.Description;
                    Validate(Brand, Item."BET FN Brand");

                    GetGTIN(Rec);

                    if (CurrFieldNo = FieldNo("Item No.")) or (CurrFieldNo = FieldNo("Item No. 2")) then
                        GetSingleFashionAttributes(Rec);

                    "Item No. 2" := Item."No. 2";

                    UpdateUnitPrice(FieldNo("Item No."));
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Description));
            end;
        }
        field(5; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the second item No. of the line.';
            trigger OnLookup()
            var
                Item: Record Item;
            begin
                Item.Reset();
                if ("Item No." <> '') then
                    Item.Get("Item No.");
                if Page.RunModal(0, Item) = Action::LookupOK then
                    Validate("Item No. 2", Item."No. 2");
            end;

            trigger OnValidate()
            var
                Item: Record Item;
                DoesNotExistErr: Label '%1, %2 does not exist.', Comment = '%1 = Field Caption of Item No. 2, %2 = Item No. 2';
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Item No. 2"));
                if "Item No. 2" <> '' then begin
                    Item.Reset();
                    Item.SetCurrentKey("No. 2");
                    Item.SetRange("No. 2", "Item No. 2");
                    if Item.Find('-') and (Item.Next() = 0) then begin
                        Validate("Item No.", Item."No.");
                        if CurrFieldNo = FieldNo("Item No. 2") then
                            GetSingleFashionAttributes(Rec);
                    end else
                        Error(DoesNotExistErr, FieldCaption("Item No. 2"), "Item No. 2");
                end;
            end;
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour".Code;
            ToolTip = 'Specifies the colour of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Colour));
                VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Size Run of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Size Run"));
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the size of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Size));
                VerifyFashionAttributes(Rec, FieldNo(Size));
                UpdateUnitPrice(FieldNo(Size));
            end;
        }
        field(9; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant code of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Variant Code"));
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));

                if xRec."Variant Code" <> "Variant Code" then
                    "GTIN Code" := '';

                UpdateUnitPrice(FieldNo("Variant Code"));

                GetGTIN(Rec);
            end;
        }
        field(10; Brand; Code[10])
        {
            Caption = 'Brand Code';
            ToolTip = 'Specifies the brand of the item.';
            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Brand));
            end;
        }
        field(11; "Brand Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Brand".Description where(Code = field(Brand)));
            Caption = 'Brand Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Quantity; Decimal)
        {
            Caption = 'Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the quantity of the item.';
            trigger OnValidate()
            var
                Item: Record Item;
                QuantityMustBeGreaterErr: Label 'The quantity must be greater than the quantity shipped and the quantity received.';
            begin
                TestStatusOpen();

                if Rec."Quantity In Transfer Orders" > 0 then
                    if xRec.Quantity > Rec.Quantity then
                        if (Quantity <= "Quantity Shipped") or (Quantity <= "Quantity Received") then
                            Error(QuantityMustBeGreaterErr);

                if Rec."Transfer-from Code" <> '' then begin
                    Item.Get(Rec."Item No.");
                    Item.SetRange("Location Filter", Rec."Transfer-from Code");
                end;
                UpdateUnitPrice(FieldNo(Quantity));

                if xRec.Quantity <> Quantity then
                    "Check Availability" := true;

                "Outstanding Quantity" := Quantity - "Quantity Shipped" - "Canceled Quantity";
            end;
        }
        field(13; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price';
            ToolTip = 'Specifies the unit price of the item.';
            trigger OnValidate()
            var
                GeneralLedgerSetup: Record "General Ledger Setup";
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Unit Price"));
                GeneralLedgerSetup.Get();
                GeneralLedgerSetup.TestField("Amount Rounding Precision");

                "Line Amount" := Round(Quantity * "Unit Price", GeneralLedgerSetup."Amount Rounding Precision");
            end;
        }
        field(14; "Line Amount"; Decimal)
        {
            Caption = 'Line Amount';
            ToolTip = 'Specifies the whole price of the line.';
        }
        field(15; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much of the quantity in this line is still outstanding.';
        }
        field(16; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much of the quantity has already been received.';
            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceForQuantityReceived(Rec);
            end;
        }
        field(17; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the expected receipt date of the items.';
            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceForExpectedReceiptDate(Rec);
            end;
        }
        field(18; "Quantity Shipped"; Decimal)
        {
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how much of the quantity has already been shipped.';
        }
        field(19; "Quantity In Transfer Orders"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity In Transfer Orders';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Transfer Line".Quantity where("BET FN Source Type" = const(5079284),
                                                            "Derived From Line No." = filter(0),
                                                            "BET FN Source No" = field("Document No."),
                                                            "BET FN Source Line No" = field("Line No.")));
            ToolTip = 'Specifies how much of the quantity is contained in attached transfer orders.';
        }
        field(20; "Check Availability"; Boolean)
        {
            Caption = 'Check Availability';
        }
        field(30; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code of the item.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
            trigger OnValidate()
            var
                EAN: Record "BET FN EAN";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                EANBuffer: Code[20];
            begin
                TestStatusOpen();
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
#pragma warning disable AL0432                    
                    BETFNFashionCheckMgt.CheckEANCode("EAN-Code", true);
#pragma warning restore AL0432                    
                    EAN.Get("EAN-Code");
                    EAN.TestField("EAN Type", EAN."EAN Type"::"Item Variant");
                    EANBuffer := "EAN-Code";
                    Validate("Item No.", EAN."Item No.");
                    Validate("Variant Code", EAN."Variant Code");

                    "EAN-Code" := EANBuffer;
                    UpdateUnitPrice(FieldNo("EAN-Code"));
                end;
            end;
        }
        field(33; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code of the item.';
            trigger OnValidate()
            var
                ItemReference: Record "Item Reference";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                GTINBuffer: Code[50];
            begin
                TestStatusOpen();

                if (Rec."GTIN Code" <> '') and (Rec."GTIN Code" <> xRec."GTIN Code") then begin

                    BETFNFashionCheckMgt.CheckGTINCode(Rec."GTIN Code", true);

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Rec."GTIN Code");
                    ItemReference.FindFirst();

                    ItemReference.TestField("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");
                    GTINBuffer := Rec."GTIN Code";
                    Rec.Validate("Item No.", ItemReference."Item No.");
                    Rec.Validate("Variant Code", ItemReference."Variant Code");

                    Rec."GTIN Code" := GTINBuffer;
                    this.UpdateUnitPrice(FieldNo("GTIN Code"));
                end;
            end;
        }
        field(31; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;

            trigger OnValidate()
            begin
                UpdateUnitPrice(FieldNo("Location Code"));
            end;
        }
        field(32; "Order Date"; Date)
        {
            Caption = 'Order Date';

            trigger OnValidate()
            begin
                UpdateUnitPrice(FieldNo("Order Date"));

                if xRec."Order Date" <> "Order Date" then
                    "Check Availability" := true;
            end;
        }
        field(60; "Target Type"; Integer)
        {
            Caption = 'Target Type';
            ToolTip = 'Specifies the target type of the line.';
        }
        field(61; "Target Subtype"; Integer)
        {
            Caption = 'Target Subtype';
            ToolTip = 'Specifies the target subtype of the line.';
        }
        field(62; "Target No."; Code[20])
        {
            Caption = 'Target No.';
            ToolTip = 'Specifies the target No. of the line.';
        }
        field(63; "Target Line No."; Integer)
        {
            Caption = 'Target Line No.';
            ToolTip = 'Specifies the target line No. of the line.';
        }
        field(65; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(66; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(67; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(68; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(70; "Transfer-from Code"; Code[10])
        {
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies from which location the item is delivered.';
            trigger OnValidate()
            begin
                CheckAssocTransferOrder(FieldCaption("Transfer-from Code"));
            end;
        }
        field(75; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = Item,Surcharge;
            OptionCaption = 'Item, Surcharge';
            ToolTip = 'Specifies the type of the line.';
        }
        field(80; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies the value of the Canceled field.';
            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceLineFromLineCancel(Rec);
            end;
        }
        field(81; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the value of the Cancel Reason Code field.';
        }
        field(84; "Canceled Quantity"; Decimal)
        {
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the value of the Canceled Quantity field.';
        }
        field(85; "Canceled By Location"; Code[20])
        {
            Caption = 'Canceled By Location';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the value of the Canceled By Location field.';
        }

    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
        {
        }
    }

    trigger OnDelete()
    var
        TransferLine: Record "Transfer Line";
        BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
        TransferLinesExistErr: Label 'You are not allowed to delete the item request because transfer lines existing for the item request %1.', Comment = '%1: Item request';
    begin
        TransferLine.Reset();
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.SetRange("BET FN Source No", Rec."Document No.");
        if not TransferLine.IsEmpty() then
            Error(TransferLinesExistErr, Rec."Document No.");

        BETFNItemReqSourceMgt.UpdateSourceLineFromDelete(Rec);
    end;

    trigger OnInsert()
    begin
        TestStatusOpen();
    end;

    trigger OnModify()
    begin
        TestStatusOpen();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        Item: Record Item;

    procedure TestStatusOpen()
    begin
        GetItemRequestHeader();
        BETFNItemRequestHeader.TestField(Status, BETFNItemRequestHeader.Status::Open);
    end;

    local procedure GetItemRequestHeader()
    begin
        TestField("Document No.");

        if ("Document No." <> BETFNItemRequestHeader."No.") then
            BETFNItemRequestHeader.Get("Document No.");
    end;

    local procedure GetItem()
    begin
        if "Item No." <> '' then
            if "Item No." <> Item."No." then
                Item.Get("Item No.");
    end;

    local procedure VerifyFashionAttributes(var BETFNItemRequestLine: Record "BET FN Item Request Line"; CalledByFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
        ItemDoesNotExistErr: Label 'Item does not exist in this size.';
    begin
        if BETFNItemRequestLine."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo in [BETFNItemRequestLine.FieldNo("Variant Code"), BETFNItemRequestLine.FieldNo("GTIN Code")]:
                if BETFNItemRequestLine."Variant Code" <> '' then begin
                    ItemVariant.Get(BETFNItemRequestLine."Item No.", BETFNItemRequestLine."Variant Code");
                    BETFNItemRequestLine."Size Run" := ItemVariant."BET FN Size Run";
                    BETFNItemRequestLine.Size := ItemVariant."BET FN Size";
                    BETFNItemRequestLine.Colour := ItemVariant."BET FN Colour";
                    BETFNItemRequestLine.Validate("Size Run");
                    BETFNItemRequestLine.Validate(Size);
                    BETFNItemRequestLine.Validate(Colour);
                end else begin
                    BETFNItemRequestLine.Validate("Size Run", '');
                    BETFNItemRequestLine.Validate(Size, '');
                    BETFNItemRequestLine.Validate(Colour, '');
                end;
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo("Size Run")) or
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo(Size)) or
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo(Colour)):
                if (BETFNItemRequestLine."Size Run" <> '') and (BETFNItemRequestLine.Size <> '') and (BETFNItemRequestLine.Colour <> '')
                then begin
                    ItemVariant.Reset();
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant.SetRange("Item No.", BETFNItemRequestLine."Item No.");
                    ItemVariant.SetRange("BET FN Size Run", BETFNItemRequestLine."Size Run");
                    ItemVariant.SetRange("BET FN Size", BETFNItemRequestLine.Size);
                    ItemVariant.SetRange("BET FN Colour", BETFNItemRequestLine.Colour);
                    if not ItemVariant.FindFirst() then
                        Error(ItemDoesNotExistErr);

                    if ItemVariant.Code <> BETFNItemRequestLine."Variant Code" then
                        BETFNItemRequestLine.Validate("Variant Code", ItemVariant.Code);
                end else
                    if BETFNItemRequestLine."Variant Code" <> '' then
                        BETFNItemRequestLine.Validate("Variant Code", '');
        end;
    end;

    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
    local procedure GetEAN(var BETFNItemRequestLine: Record "BET FN Item Request Line"): Boolean
    var
#pragma warning disable AL0432    
        EAN: Record "BET FN EAN";
#pragma warning restore AL0432        
    begin
        EAN.Reset();
        EAN.SetCurrentKey("Item No.", "Variant Code");
        EAN.SetRange("Item No.", BETFNItemRequestLine."Item No.");
        EAN.SetRange("Variant Code", BETFNItemRequestLine."Variant Code");
        if EAN.Find('-') and (EAN.Next() = 0) then
            "EAN-Code" := EAN.Code
    end;

    local procedure GetGTIN(var BETFNItemRequestLine: Record "BET FN Item Request Line"): Boolean
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.SetRange("Item No.", BETFNItemRequestLine."Item No.");
        ItemReference.SetRange("Variant Code", BETFNItemRequestLine."Variant Code");
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if ItemReference.Find('-') and (ItemReference.Next() = 0) then
            "GTIN Code" := ItemReference."Reference No.";
    end;

    local procedure UpdateUnitPrice(CalledByFieldNo: Integer)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSalesPriceCalcMgt: Codeunit "BET FN Sales Price Calc Funcs";
    begin

        if (CalledByFieldNo <> CurrFieldNo) and (CurrFieldNo <> 0) then
            exit;
        //Specifies the Sales Price over Customer Price Group to departure location and with order date
        "Unit Price" := BETFNSalesPriceCalcMgt.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, "Item No.", "Variant Code", "Location Code", '', "Order Date");

        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("Amount Rounding Precision");
        GeneralLedgerSetup.TestField("Unit-Amount Rounding Precision");

        //Document is currently always in company currency.
        "Line Amount" := Round(Quantity * "Unit Price", GeneralLedgerSetup."Amount Rounding Precision");
        "Unit Price" := Round("Unit Price", GeneralLedgerSetup."Unit-Amount Rounding Precision");
    end;

    local procedure CheckAssocTransferOrder(FieldCaption: Text)
    var
        TransferHeader: Record "Transfer Header";
        ChangeNotAllowedErr: Label 'You cannot change %1 because transfer order %2 is associated with this item request line.', Comment = '%1 = Fieldcaption, %2 = transfer order no';
    begin
        TransferHeader.Reset();
        TransferHeader.SetRange("BET FN Source Type", Database::"BET FN Item Request Header");
        TransferHeader.SetRange("BET FN Source Type2", "BET FN Trans Order Source Type"::"Item Request");
        TransferHeader.SetRange("BET FN Source No", BETFNItemRequestHeader."No.");
        if (TransferHeader.FindFirst()) then
            Error(ChangeNotAllowedErr, FieldCaption, TransferHeader."No.");
    end;

    local procedure GetSingleFashionAttributes(var BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
    begin
        if (BETFNItemRequestLine."Item No." = '') then
            exit;

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", BETFNItemRequestLine."Item No.");
        if ItemVariant.Find('-') and (ItemVariant.Next() = 0) then
            BETFNItemRequestLine.Validate("Variant Code", ItemVariant.Code)
        else begin
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", BETFNItemRequestLine."Item No.");
            if BETFNColoursAssigned.Find('-') and (BETFNColoursAssigned.Next() = 0) then
                BETFNItemRequestLine.Validate(Colour, BETFNColoursAssigned."Colour Code");

            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetRange("Item No.", BETFNItemRequestLine."Item No.");
            if BETFNSizeRunsAssigned.Find('-') and (BETFNSizeRunsAssigned.Next() = 0) then begin
                BETFNItemRequestLine.Validate("Size Run", BETFNSizeRunsAssigned."Size Run");
                BETFNSizesAssigned.Reset();
                BETFNSizesAssigned.SetRange(BETFNSizesAssigned."Size Run", BETFNSizeRunsAssigned."Size Run");
                if BETFNSizesAssigned.Find('-') and (BETFNSizesAssigned.Next() = 0) then
                    BETFNItemRequestLine.Validate(Size, BETFNSizesAssigned.Size);
            end;
        end;
    end;
}