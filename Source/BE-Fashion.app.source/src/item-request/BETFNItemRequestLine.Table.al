/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
table 5079284 "BET FN Item Request Line"
{
    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Item Request Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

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
                    "EAN-Code" := '';
                end;

                if Rec."Item No." <> '' then begin
                    GetItem();

                    Item.TestField(Blocked, false);
                    Item.TestField("Gen. Prod. Posting Group");

                    if Item.Type = Item.Type::Inventory then begin
                        Item.TestField("Inventory Posting Group");
                    end;
                    Description := Item.Description;
                    Validate(Brand, Item."BET FN Brand");

                    GetEAN(Rec);

                    if (CurrFieldNo = FieldNo("Item No.")) or (CurrFieldNo = FieldNo("Item No. 2")) then
                        GetSingleFashionAttributes(Rec);

                    "Item No. 2" := Item."No. 2";

                    UpdateUnitPrice(FieldNo("Item No."));
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Description));
            end;
        }
        field(5; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            var
                Item: Record Item;
            begin
                Item.Reset();
                if ("Item No." <> '') then
                    Item.Get("Item No.");
                if Page.RunModal(0, Item) = Action::LookupOK then begin
                    Validate("Item No. 2", Item."No. 2");
                end;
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

                    end else begin
                        Error(DoesNotExistErr, FieldCaption("Item No. 2"), "Item No. 2");
                    end;
                end;
            end;
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour".Code;

            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption(Colour));
                VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Size Run"));
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;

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
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckAssocTransferOrder(FieldCaption("Variant Code"));
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));

                if xRec."Variant Code" <> "Variant Code" then begin
                    "EAN-Code" := '';
                end;

                UpdateUnitPrice(FieldNo("Variant Code"));

                GetEAN(Rec);
            end;
        }
        field(10; Brand; Code[10])
        {

            DataClassification = CustomerContent;
            Caption = 'Brand Code';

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
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            MinValue = 0;

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TestStatusOpen();

                if Rec."Quantity In Transfer Orders" > 0 then
                    if xRec.Quantity > Rec.Quantity then
                        if (Quantity <= "Quantity Shipped") or (Quantity <= "Quantity Received") then
                            Error('The quantity must be greater than the quantity shipped and the quantity received.'); //TODO XX

                if Rec."Transfer-from Code" <> '' then begin
                    Item.Get(Rec."Item No.");
                    Item."Location Filter" := Rec."Transfer-from Code";
                end;
                UpdateUnitPrice(FieldNo(Quantity));

                if xRec.Quantity <> Quantity then
                    "Check Availability" := true;

                "Outstanding Quantity" := Quantity - "Quantity Shipped" - "Canceled Quantity";
            end;
        }
        field(13; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Price';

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
            DataClassification = CustomerContent;
            Caption = 'Line Amount';
        }
        field(15; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(16; "Quantity Received"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceForQuantityReceived(Rec);
            end;
        }
        field(17; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';

            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceForExpectedReceiptDate(Rec);
            end;
        }
        field(18; "Quantity Shipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(19; "Quantity In Transfer Orders"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity In Transfer Orders';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Transfer Line".Quantity WHERE("BET FN Source Type" = CONST(5079284),
                                                            "Derived From Line No." = filter(0),
                                                            "BET FN Source No" = FIELD("Document No."),
                                                            "BET FN Source Line No" = FIELD("Line No.")));
        }
        field(20; "Check Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Availability';
        }
        field(30; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";

            trigger OnValidate()
            var
                EAN: Record "BET FN EAN";
                BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
                EANBuffer: Code[20];
            begin
                TestStatusOpen();
                if ("EAN-Code" <> '') and ("EAN-Code" <> xRec."EAN-Code") then begin
                    BETFNFashionCheckMgt.CheckEANCode("EAN-Code", true);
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
        field(31; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false),
                                           "BET FN Shop" = const(true));

            trigger OnValidate()
            begin
                UpdateUnitPrice(FieldNo("Location Code"));
            end;
        }
        field(32; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Caption = 'Target Type';
        }
        field(61; "Target Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Subtype';
        }
        field(62; "Target No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Target No.';
        }
        field(63; "Target Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Line No.';
        }
        field(65; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(66; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(67; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(68; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(70; "Transfer-from Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Code';
            TableRelation = Location where("Use As In-Transit" = const(false));

            trigger OnValidate()
            begin
                CheckAssocTransferOrder(FieldCaption("Transfer-from Code"));
            end;
        }
        field(75; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionMembers = Item,Surcharge;
            OptionCaption = 'Item, Surcharge';
        }
        field(80; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';

            trigger OnValidate()
            var
                BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
            begin
                BETFNItemReqSourceMgt.UpdateSourceLineFromLineCancel(Rec);
            end;
        }
        field(81; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(84; "Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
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
        BETFNItemReqSourceMgt: Codeunit "BET FN Item Req. Source Mgt.";
    begin
        TestStatusOpen();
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
        Item: Record Item;
        BETFNItemRequestHeader: Record "BET FN Item Request Header";

    procedure TestStatusOpen()
    begin
        GetItemRequestHeader();
        BETFNItemRequestHeader.TestField(Status, BETFNItemRequestHeader.Status::Open);
    end;

    local procedure GetItemRequestHeader()
    begin
        TestField("Document No.");

        if ("Document No." <> BETFNItemRequestHeader."No.") then begin
            BETFNItemRequestHeader.Get("Document No.");
        end;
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
        BETFNOrderType: Record "BET FN Order Type";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemDoesNotExistErr: Label 'Item does not exist in this size.';
    begin

        if BETFNItemRequestLine."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo in [BETFNItemRequestLine.FieldNo("Variant Code"), BETFNItemRequestLine.FieldNo("EAN-Code")]:
                begin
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
                end;
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo("Size Run")) or
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo(Size)) or
            (CalledByFieldNo = BETFNItemRequestLine.FieldNo(Colour)):
                begin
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
    end;

    local procedure GetEAN(var BETFNItemRequestLine: Record "BET FN Item Request Line"): Boolean
    var
        EAN: Record "BET FN EAN";
    begin
        EAN.Reset();
        EAN.SetCurrentKey("Item No.", "Variant Code");
        EAN.SetRange("Item No.", BETFNItemRequestLine."Item No.");
        EAN.SetRange("Variant Code", BETFNItemRequestLine."Variant Code");
        if EAN.Find('-') and (EAN.Next() = 0) then
            "EAN-Code" := EAN.Code
    end;

    local procedure UpdateUnitPrice(CalledByFieldNo: Integer)
    var
        Item: Record Item;
        GeneralLedgerSetup: Record "General Ledger Setup";
        TempSalesPriceListLine: Record "Price List Line" temporary;
        BETFNSalesPriceCalcMgt: Codeunit "BET FN Sales Price Calc Funcs";
    begin

        if (CalledByFieldNo <> CurrFieldNo) and (CurrFieldNo <> 0) then
            exit;
        //Specifies the Sales Price over Customer Price Group to departure location and with order date
        "Unit Price" := BETFNSalesPriceCalcMgt.GetGrossSalesPriceForLocation_FN("Sales Line Type"::Item, "Item No.", "Variant Code", "Location Code", "Order Date");

        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("Amount Rounding Precision");
        GeneralLedgerSetup.TestField("Unit-Amount Rounding Precision");

        //Document is currently always in company currency.
        "Line Amount" := Round(Quantity * "Unit Price", GeneralLedgerSetup."Amount Rounding Precision");
        "Unit Price" := Round("Unit Price", GeneralLedgerSetup."Unit-Amount Rounding Precision");
    end;

    local procedure CheckAssocTransferOrder(FieldCaption: Text[250])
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
        ItemVariant: Record "Item Variant";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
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
            if BETFNColoursAssigned.Find('-') and (BETFNColoursAssigned.Next() = 0) then begin
                BETFNItemRequestLine.Validate(Colour, BETFNColoursAssigned."Colour Code");
            end;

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