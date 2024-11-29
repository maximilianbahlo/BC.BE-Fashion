/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079437 "BET FN Warehouse Rcpt Ln Ext" extends "Warehouse Receipt Line"
{

    // [intercompany],[consignment], WHS
    // 
    // BEDAV LT 26.03.15 Artikel Nr. 2
    // BEDAV SF 27.03.15 new fields 5079307..5079308
    // BEDAV LT 11.08.15 Field 5079309
    // BEDAV LT 11.08.15 FillWhseRcptLineFields_FN Größensequenz
    // BEDAV LT 28.08.15 "Order No." TableRelation korrigiert
    // BEDAV USC 15.10.15 + 05.11.15 Anpassungen an neues Farbdatenmodell
    // 
    // beterna MTH 15.02.17 - Feld 5079214 "Statistic Colour Code"
    //                      - Abfrage wenn Restmenge auf "0" gesetzt wird
    // beterna CLI 30.07.19 Code-Isolierung: FN-Funktionen in COD5138702 "Whse. Rcpt. Line Functions" ausgelagert, Funktionsaufrufe angepasst:
    //                             - GetVariant_FN
    //                             - ChangeOutstandQty_FN
    //                             - FillWhseRcptLineFields_FN
    //                             - UpdateAmount_FN
    //                             - GetSingleFashionAttributes_FN
    //                             - CheckQuantities_FN
    // beterna CLI 09.08.19 Fkt. AllowingOverShip_FN gelöscht
    // beterna KWE 27.08.2019 - Variant Code - OnValidate(), Item No. - OnValidate(), Qty. to Receive - OnValidate() in COD5232640 ausgelagert
    fields
    {
        field(5079202; "BET FN Purchase Ord Outstd Qty"; Decimal)
        {

            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                            "Document No." = field("Source No."),
                                                                            "Line No." = field("Source Line No.")));
            Caption = 'Purch. Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size Run")) and ("BET FN Size Run" <> xRec."BET FN Size Run") then
                    TestField("Source No.", '');

                WhseRcptLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size")) and ("BET FN Size" <> xRec."BET FN Size") then
                    TestField("Source No.", '');

                WhseRcptLineFunctions_LC.GetVariant_FN(Rec);
            end;
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ColAss_LT: Record "BET FN Colours Assigned";
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
            begin
                if (CurrFieldNo = FieldNo("BET FN Colour")) and ("BET FN Colour" <> xRec."BET FN Colour") then
                    TestField("Source No.", '');

                WhseRcptLineFunctions_LC.GetVariant_FN(Rec);

                if "BET FN Colour" <> '' then begin
                    ColAss_LT.Reset();
                    ColAss_LT.Get("Item No.", "BET FN Colour");
                    "BET FN Colour Description" := ColAss_LT."Colour Description";
                    "BET FN Statistic Colour Code" := ColAss_LT."Statistic Colour Code";   //beterna MTH 15.02.17
                end else begin
                    "BET FN Colour Description" := '';
                    "BET FN Statistic Colour Code" := '';   //beterna MTH 15.02.17
                end;
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ToolTip = 'Specifies the EAN Code.';
        }
        field(5079291; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(5079292; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field BET FN Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
            begin
                if "BET FN Vendor Item No" <> '' then begin
                    WhsReceiptHeader_LT.Get("No.");
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor Item No.", Item_LT."Vendor No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                            Validate("Item No.", Item_LT."No.");
                end else begin
                    WhsReceiptHeader_LT.Get("No.");
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor No.");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                            Validate("Item No.", Item_LT."No.");
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
                VendorItemNoAlreadyInUseErr: Label 'Vendor Item No. is used by %1another Vendor.', Comment = '%1';
                VendorItemNoInvalidErr: Label 'Vendor Item No. of Item No. %1 is %2,  not %3.', Comment = '%1, %2, %3';
            begin
                WhsReceiptHeader_LT.Get("No.");

                if ("BET FN Vendor Item No" <> '') and (CurrFieldNo = FieldNo("BET FN Vendor Item No")) then begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        if "BET FN Vendor Item No" <> Item_LT."Vendor Item No." then
                            Error(VendorItemNoInvalidErr, "Item No.", Item_LT."Vendor Item No.", "BET FN Vendor Item No");
                    end;
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then begin
                        if Item_LT.Next() = 0 then
                            Validate("Item No.", Item_LT."No.")
                        else begin
                            Commit();
                            if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                                Validate("Item No.", Item_LT."No.");
                        end;
                    end else
                        if CurrFieldNo = FieldNo("BET FN Vendor Item No") then begin
                            Item_LT.SetRange("Vendor No.");
                            if Item_LT.Find('-') then
                                Message(VendorItemNoAlreadyInUseErr, Item_LT.Count());
                        end;
                end;
            end;
        }
        field(5079310; "BET FN Vendor Item No 50"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
                WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
            begin
                if "BET FN Vendor Item No 50" <> '' then begin
                    WhsReceiptHeader_LT.Get("No.");
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor Item No.", Item_LT."Vendor No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No 50");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                            Validate("Item No.", Item_LT."No.");
                end else begin
                    WhsReceiptHeader_LT.Get("No.");
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor No.");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then
                        if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                            Validate("Item No.", Item_LT."No.");
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                WhsReceiptHeader_LT: Record "Warehouse Receipt Header";
                VendorItemNoAlreadyInUseErr: Label 'Vendor Item No. is used by %1another Vendor.', Comment = '%1';
                VendorItemNoInvalidErr: Label 'Vendor Item No. of Item No. %1 is %2,  not %3.', Comment = '%1, %2, %3';
            begin
                WhsReceiptHeader_LT.Get("No.");

                if ("BET FN Vendor Item No 50" <> '') and (CurrFieldNo = FieldNo("BET FN Vendor Item No 50")) then begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        if "BET FN Vendor Item No 50" <> Item_LT."Vendor Item No." then
                            Error(VendorItemNoInvalidErr, "Item No.", Item_LT."Vendor Item No.", "BET FN Vendor Item No 50");
                    end;
                    if "BET FN Vendor No" = '' then
                        "BET FN Vendor No" := WhsReceiptHeader_LT."BET FN Vendor No";
                    Item_LT.SetCurrentKey("Vendor Item No.");
                    Item_LT.SetRange("Vendor Item No.", "BET FN Vendor Item No 50");
                    Item_LT.SetRange("Vendor No.", "BET FN Vendor No");
                    if Item_LT.Find('-') then begin
                        if Item_LT.Next() = 0 then
                            Validate("Item No.", Item_LT."No.")
                        else begin
                            Commit();
                            if Page.RunModal(Page::"BET FN Fashion Items By Vendor", Item_LT) = Action::LookupOK then
                                Validate("Item No.", Item_LT."No.");
                        end;
                    end else
                        if CurrFieldNo = FieldNo("BET FN Vendor Item No 50") then begin
                            Item_LT.SetRange("Vendor No.");
                            if Item_LT.Find('-') then
                                Message(VendorItemNoAlreadyInUseErr, Item_LT.Count());
                        end;
                end;
            end;
        }
        field(5079293; "BET FN Change Outstanding Qty"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Outstanding Qty';
            ToolTip = 'Specifies if outstanding quantity should be changed.';
            trigger OnValidate()
            var
                BETFNFashionSetup: Record "BET FN Fashion Setup";
                PurchaseLine_LT: Record "Purchase Line";
                PurchaseLineBuffer_LT: Record "Purchase Line";
                PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
                ConfirmManagement: Codeunit "Confirm Management";
                BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
                BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                SetOutstandingQtyToZeroQst: Label 'Do You really want to set the outstanding quantity to "0"?';
            begin
                if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then begin
                    if Rec."BET FN Change Outstanding Qty" then
                        if Rec."Qty. to Receive" + Rec."Qty. Received" < Rec.Quantity then begin
                            if CurrFieldNo <> 0 then
                                if "Qty. to Receive" + "Qty. Received" = 0 then
                                    if not ConfirmManagement.GetResponse(SetOutstandingQtyToZeroQst, false) then
                                        Error('');

                            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                            BETFNFashionSetup.TestField("Under-Rec. Cancel Reason Code");

                            Rec.Validate(Quantity, Rec."Qty. to Receive" + Rec."Qty. Received");

                            PurchaseLine_LT.LockTable();

                            if (Rec."Source Type" = Database::"Purchase Line") and PurchaseLine_LT.Get("Source Subtype", "Source No.", "Source Line No.") then
                                if Abs(Rec.Quantity) < Abs(PurchaseLine_LT.Quantity) then begin
                                    // Restmenge stornieren
                                    PurchaseLine_LT.SuspendStatusCheck(true); // replaces SetCallFromWhsReceipt_FN
                                    PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);

                                    PurchaseLine_LT.Validate("BET FN Canceled Quantity", PurchaseLine_LT."BET FN Canceled Quantity" + Abs(PurchaseLine_LT.Quantity) - Abs(Rec.Quantity));
                                    PurchaseLine_LT."BET FN Cancel Reason Code" := BETFNFashionSetup."Under-Rec. Cancel Reason Code";

                                    PurchaseLineBuffer_LT := PurchaseLine_LT;
                                    PurchaseLine_LT.Validate(Quantity, Quantity);
                                    PurchaseLine_LT.Validate("Direct Unit Cost", PurchaseLineBuffer_LT."Direct Unit Cost");
                                    PurchaseLine_LT.Validate("Line Discount %", PurchaseLineBuffer_LT."Line Discount %");
                                    PurchaseLine_LT.Modify();

                                    PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);
                                end;
                        end;
                end else begin
                    TestField("Source Document", "Source Document"::"Purchase Order");

                    if "BET FN Change Outstanding Qty" then begin
                        //beterna MTH 15.02.17...
                        if CurrFieldNo <> 0 then
                            if "Qty. to Receive" + "Qty. Received" = 0 then
                                if not ConfirmManagement.GetResponse(SetOutstandingQtyToZeroQst, false) then
                                    Error('');
                        //...beterna MTH 15.02.17

                        Validate(Quantity, "Qty. to Receive" + "Qty. Received");

#pragma warning disable AL0432
                        WhseRcptLineFunctions_LC.ChangeOutstandQty_FN(Rec);
#pragma warning restore AL0432
                        "BET FN Change Outstanding Qty" := true;

                        if ("Source Type" = 39) and PurchaseLine_LT.Get("Source Subtype", "Source No.", "Source Line No.") then begin
                            // beterna CLI 09.08.19...
                            // PurchaseLine_LT.SetCallFromWhsReceipt_FN(true);
                            // PurchaseLine_LT.Get("Source Subtype","Source No.","Source Line No.");
                            // PurchaseLine_LT.WareHouseAllowChangeQty_FN(true);
                            // PurchaseHeader_LT.Get("Source Subtype", "Source No.");                        
                            // PurchaseHeader_LT."Whse. Allow Change Qty." := true;
                            // PurchaseHeader_LT.Modify();
                            PurchaseLine_LT.SuspendStatusCheck(true); // replaces SetCallFromWhsReceipt_FN
                            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);
                            // ...beterna CLI 09.08.19
                            if Abs(Quantity) < Abs(PurchaseLine_LT.Quantity) then
#pragma warning disable AL0432
                                PurchaseLine_LT."BET FN Quantity To Overship" := PurchaseLine_LT."BET FN Quantity To Overship" + (Abs(Quantity) - Abs(PurchaseLine_LT.Quantity))
#pragma warning restore AL0432
                            else
#pragma warning disable AL0432
                                PurchaseLine_LT."BET FN Quantity To Overship" := PurchaseLine_LT."BET FN Quantity To Overship" - (Abs(Quantity) - Abs(PurchaseLine_LT.Quantity));
#pragma warning restore AL0432

                            PurchaseLineBuffer_LT := PurchaseLine_LT;
                            PurchaseLine_LT.Validate(Quantity, Quantity);
                            PurchaseLine_LT.Validate("Direct Unit Cost", PurchaseLineBuffer_LT."Direct Unit Cost");
                            PurchaseLine_LT.Validate("Line Discount %", PurchaseLineBuffer_LT."Line Discount %");
                            PurchaseLine_LT.Modify();

                            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);
                        end;
                    end;
                end;
            end;
        }

        field(5079294; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079295; "BET FN Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Direct Unit Cost';

            trigger OnValidate()
            var
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
            begin
                WhseRcptLineFunctions_LC.UpdateAmount_FN(Rec);
            end;
        }
        field(5079296; "BET FN Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            var
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
            begin
                WhseRcptLineFunctions_LC.UpdateAmount_FN(Rec);
            end;
        }
        field(5079297; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
        }
        field(5079298; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Editable = false;
        }
        field(5079299; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079300; "BET FN Amount Quantity To Rc"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount Qty. to Receive';
            Editable = false;
        }
        field(5079301; "BET FN Amount LCY Qty To Rc"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY) Qty. to Receive';
            Editable = false;
        }
        field(5079302; "BET FN Quantity To Rc Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Receive Part QM';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the "Qty. to Receive Part QM".';
            trigger OnValidate()
            var
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
                PurchOrderErr: Label 'Only at advice an purchase order possible.';
            begin
                // Check if Source Document is Purchase Order or Advice
                if not (("Source Document" = "Source Document"::"Purchase Order") or ("Source Document" = "Source Document"::"BET FN Advice")) then
                    Error(PurchOrderErr);

                WhseRcptLineFunctions_LC.CheckQuantities_FN(Rec);
            end;
        }
        field(5079303; "BET FN Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(5079304; "BET FN Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(5079305; "BET FN Document No Filter"; Code[20])
        {

            Caption = 'Document No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(5079306; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "BET FN Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Item No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");
                        if CurrFieldNo = FieldNo("BET FN Item No 2") then
                            WhseRcptLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(5079307; "BET FN Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Order No.';
        }
        field(5079308; "BET FN Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Line No.';
            ToolTip = 'Specifies the Order Line No.';
        }
        field(5079309; "BET FN Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Editable = false;
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("BET FN Vendor No"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Vendor Colour Code.';
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            ToolTip = 'Specifies the Vendor Colour Description.';
        }
        #region [package-preacquisition]
        field(5079397; "BET FN Whse. Rcpt. Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }
        #endregion [package-preacquisition]
        #region [intercompany]
        field(5232600; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Editable = false;
        }
        field(5232601; "BET FN Shipment Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            Editable = false;
        }
        #endregion [intercompany]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
        #region [edi]
        field(5407701; "BET FN IN DESADV Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN DESADV Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(5407702; "BET FN Diff Qty IN DESADV"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Qty. IN DESADV';
            DecimalPlaces = 0 : 5;
        }
        #endregion [edi]
    }

    keys
    {
        key("BET FN Key2"; "Source Document")
        {
        }
        key("BET FN Key12"; "No.", "Item No.", "Source No.", "Location Code", "Variant Code", "Source Type", "Source Subtype", "Due Date")
        {
        }
        key("BET FN Key13"; "No.", "Source Type", "Source Subtype", "Source No.", "Item No.", "Variant Code")
        {
            IncludedFields = "Qty. to Receive";
        }
    }

    var
        BETFNFromOverReceiptHandling: Boolean;

    /// <summary>
    /// BETFNSetFromOverReceiptHandling.
    /// </summary>
    /// <param name="FromOverReceiptHandling2">Boolean.</param>
    procedure BETFNSetFromOverReceiptHandling(FromOverReceiptHandling2: Boolean)
    begin
        BETFNFromOverReceiptHandling := FromOverReceiptHandling2;
    end;

    /// <summary>
    /// BETFNGetFromOverReceiptHandling.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure BETFNGetFromOverReceiptHandling(): Boolean
    begin
        exit(BETFNFromOverReceiptHandling);
    end;
}
