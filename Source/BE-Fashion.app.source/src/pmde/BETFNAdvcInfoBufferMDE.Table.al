/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407681 "BET FN Advc Info Buffer MDE"
{
    // beterna WX MG 12.03.20  #29827

    Caption = 'Advice Information Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Description = 'Order / AVIS';
            TableRelation = Vendor;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
            end;
        }
        field(3; "Buy-from Vendor Name"; Text[50])
        {
            Caption = 'Buy-from Vendor Name';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(9; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                AdviceLine_LT: Record "BET FN Advice Line";
            begin
            end;
        }
        field(11; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'Order / AVIS';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(21; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'Order / AVIS';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(22; "Source Type Description Int."; Text[249])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Source Type Description"; Text[50])
        {
            Caption = 'Source Type Description';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(39; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Description = 'Order / AVIS';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
            DataClassification = CustomerContent;
        }
        field(40; "Target Location Code"; Code[10])
        {
            Caption = 'Receiving Location Code';
            Description = 'AVIS';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
            DataClassification = CustomerContent;
        }
        field(42; "Buy-from Country/Region Code"; Code[10])
        {
            Caption = 'Buy-from Country/Region Code';
            Description = 'Order / AVIS';
            TableRelation = "Country/Region";
            DataClassification = CustomerContent;
        }
        field(43; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            Description = 'Order / AVIS, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ApprovalEntry: Record "Approval Entry";
            begin
            end;
        }
        field(44; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(45; "Target Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Target Location Code")));
            Caption = 'Target Location Name';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(46; "Purchaser Name"; Text[50])
        {
            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Purchaser Code")));
            Caption = 'Purchaser Name';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;

            trigger OnValidate()
            var
                ApprovalEntry: Record "Approval Entry";
            begin
            end;
        }
        field(49; "Order No. (First)"; Code[20])
        {
            Caption = 'Order No. (First)';
            Description = 'AVIS';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
            DataClassification = CustomerContent;
        }
        field(58; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            Description = 'Order / AVIS';
            TableRelation = "Shipping Agent";
            DataClassification = CustomerContent;
        }
        field(59; "Shipping Agent Description"; Text[50])
        {
            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Code';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Shipping Agent";
        }
        field(100; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Description = 'Order / AVIS';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(101; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Artikel Beschreibung';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Description = 'Order / AVIS';
            DataClassification = CustomerContent;
        }
        field(103; Colour; Code[10])
        {
            Caption = 'Colour';
            Description = 'Order / AVIS';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
        }
        field(104; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Farbe Beschreibung';
            Description = 'Order / AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Order Type (variable)"; Code[80])
        {
            Caption = 'Order Type (variable)';
            Description = 'AVIS';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
        }
        field(201; "Transport Reference"; Text[30])
        {
            Caption = 'Transport Reference';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(202; "Est. Time of Departure ETD"; Date)
        {
            Caption = 'Est. Time of Departure ETD';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(203; "Port of Departure"; Code[10])
        {
            Caption = 'Port of Departure';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            DataClassification = CustomerContent;
        }
        field(204; "Port of Arrival"; Code[10])
        {
            Caption = 'Port of Arrival';
            Description = 'AVIS';
            TableRelation = "Entry/Exit Point";
            DataClassification = CustomerContent;
        }
        field(205; "Estimated Time of Arrival ETA"; Date)
        {
            Caption = 'Estimated Time of Arrival ETA';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(206; "Bill of Lading No."; Code[20])
        {
            Caption = 'Bill of Lading No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(207; "Container No."; Code[20])
        {
            Caption = 'Information Container No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(208; "No. of Boxes"; Decimal)
        {
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(209; "Type of shipment"; Option)
        {
            Caption = 'Type of shipment';
            Description = 'AVIS';
            OptionCaption = ' ,Package,Palette';
            OptionMembers = " ",Package,Palette;
            DataClassification = CustomerContent;
        }
        field(210; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(211; Weight; Decimal)
        {
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            Description = 'AVIS';
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(212; "Customs Registration No."; Text[30])
        {
            Caption = 'Customs Registration No.';
            Description = 'AVIS';
            DataClassification = CustomerContent;
        }
        field(213; "Container Type"; Option)
        {
            Caption = 'Container Type';
            Description = 'AVIS';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
            DataClassification = CustomerContent;
        }
        field(214; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            Description = 'AVIS';
            TableRelation = "Transport Method";
            DataClassification = CustomerContent;
        }
        field(215; "Transport Method Desc."; Text[100])
        {
            CalcFormula = Lookup("Transport Method".Description WHERE(Code = FIELD("Transport Method")));
            Caption = 'Transport Method Description';
            Description = 'AVIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(216; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(217; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            DataClassification = CustomerContent;
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(218; Division; Code[10])
        {
            Caption = 'Divison Code';
            DataClassification = CustomerContent;
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(219; "Item Category Description"; Text[100])
        {
            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(220; "Main Waregroup Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Main Waregroup".Description WHERE(Code = FIELD("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(221; "Division Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Division".Description WHERE(Code = FIELD(Division)));
            Caption = 'Division Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; Identation; Integer)
        {
            Caption = 'Identation';
            Description = 'Identation';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source No.", "Expected Receipt Date")
        {
        }
        key(Key3; "Expected Receipt Date")
        {
        }
    }

    fieldgroups
    {
    }

    procedure CreateAndShowBufferForPurchaseOrdersAndAdvices(ShowFilterPage_P: Boolean)
    var
        AdviceInformationBufferMDE_LTT: Record "BET FN Advc Info Buffer MDE" temporary;
        AdviceImpInformationsFilter_LP: Page "BET FN Advc Imp Info Filter";
        LocationFilter_L: Text;
        ExpectedReceiptDateFilter_L: Text;
        BuyFromVendorNoFilter_L: Text;
    begin
        AdviceInformationBufferMDE_LTT.DeleteAll();

        // Page öffnen um die Filter anzuzeigen...
        Clear(LocationFilter_L);
        Clear(ExpectedReceiptDateFilter_L);
        Clear(BuyFromVendorNoFilter_L);

        if ShowFilterPage_P then begin
            Clear(AdviceImpInformationsFilter_LP);
            AdviceImpInformationsFilter_LP.LookupMode(true);
            if not (AdviceImpInformationsFilter_LP.RunModal = ACTION::LookupOK) then
                exit;

            AdviceImpInformationsFilter_LP.GetFiltersFormPage(LocationFilter_L, ExpectedReceiptDateFilter_L, BuyFromVendorNoFilter_L)
        end;

        // DS berechnen...
        CreateBufferForPurchaseOrdersAndAdvices(AdviceInformationBufferMDE_LTT, true, true, BuyFromVendorNoFilter_L, LocationFilter_L, ExpectedReceiptDateFilter_L, true);

        // DS in einem Worksheet als Tree anzeigen...
        PAGE.Run(PAGE::"BET FN Advc Imp Info Buffer", AdviceInformationBufferMDE_LTT);
    end;

    procedure CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE" temporary; ShowFilterPage_P: Boolean)
    var
        AdviceImpInformationsFilter_LP: Page "BET FN Advc Imp Info Filter";
        LocationFilter_L: Text;
        ExpectedReceiptDateFilter_L: Text;
        BuyFromVendorNoFilter_L: Text;
    begin
        if AdviceInformationBufferMDE_PT.IsTemporary() then
            AdviceInformationBufferMDE_PT.DeleteAll();

        // Page öffnen um die Filter anzuzeigen...
        Clear(LocationFilter_L);
        Clear(ExpectedReceiptDateFilter_L);
        Clear(BuyFromVendorNoFilter_L);

        if ShowFilterPage_P then begin
            Clear(AdviceImpInformationsFilter_LP);
            AdviceImpInformationsFilter_LP.LookupMode(true);
            if not (AdviceImpInformationsFilter_LP.RunModal = ACTION::LookupOK) then
                exit;

            AdviceImpInformationsFilter_LP.GetFiltersFormPage(LocationFilter_L, ExpectedReceiptDateFilter_L, BuyFromVendorNoFilter_L)
        end;

        // Page öffnen um die Filter anzuzeigen...
        CreateBufferForPurchaseOrdersAndAdvices(AdviceInformationBufferMDE_PT, true, true, BuyFromVendorNoFilter_L, LocationFilter_L, ExpectedReceiptDateFilter_L, true);
    end;

    procedure CreateBufferForPurchaseOrdersAndAdvices(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; TakePurchHeaders_P: Boolean; TakeAdviceHeaders_P: Boolean; BuyFromVendorNoFilter_P: Text; LocationFilter_P: Text; ExpectedReceiptDateFilter_P: Text; AskQuestion_P: Boolean)
    var
        Text001_L: Label 'Create View for Physical Whse. Receipt. Continue?';
        PurchaseLine_LT: Record "Purchase Line";
        AdviceLine_LT: Record "BET FN Advice Line";
        PurchHeaderwithOutstQty_LQ: Query "BET FN Purch Hdr W Outst Qty";
        PurchLinewithOutstQty_LQ: Query "BET FN Purch Line W Outst Qty";
        AdviceHeaderwithOutstQty_LQ: Query "BET FN Advc Hdr W Outst Qty";
        AdviceLinewithOutstQty_LQ: Query "BET FN Advc Line W Outst Qty";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        Text002_L: Label 'get %1...';
        NextCounter_L: Integer;
    begin
        // Überlegung anstatt der Repeat Until auf dem REcord dies auf ein Querry umzustellen --> dies ist performanter, jedoch können dann individuelle Filter des Anwenders nicht dynamisch auf den Query übernommen werden!!!

        if AskQuestion_P then
            if not Confirm(Text001_L, false) then
                exit;

        if AdviceInformationBufferMDE_PT.IsTemporary then
            AdviceInformationBufferMDE_PT.DeleteAll();


        if TakePurchHeaders_P then begin
            Clear(PurchHeaderwithOutstQty_LQ);
            PurchHeaderwithOutstQty_LQ.SetFilter(Buy_from_Vendor_No_Filter, BuyFromVendorNoFilter_P);
            PurchHeaderwithOutstQty_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
            PurchHeaderwithOutstQty_LQ.SetFilter(Expected_Receipt_Date_Filter, ExpectedReceiptDateFilter_P);
            DialogMgt_LC.OpenQueryDialog(StrSubstNo(Text002_L, PurchaseLine_LT.TableCaption));
            PurchHeaderwithOutstQty_LQ.Open();
            while PurchHeaderwithOutstQty_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                // Buffer für 1. Ebene der EK-Zeilen schreiben...
                CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                 DATABASE::"Purchase Header",
                                 PurchHeaderwithOutstQty_LQ.Document_No,
                                 PurchHeaderwithOutstQty_LQ.Location_Code,
                                 '',
                                 PurchHeaderwithOutstQty_LQ.Expected_Receipt_Date,
                                 0,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Vendor_No,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Vendor_Name,
                                 PurchHeaderwithOutstQty_LQ.Buy_from_Country_Region_Code,
                                 PurchHeaderwithOutstQty_LQ.Order_Type_variable,
                                 PurchHeaderwithOutstQty_LQ.Purchaser_Code,
                                 PurchHeaderwithOutstQty_LQ.Shipping_Agent_Code,
                                 PurchHeaderwithOutstQty_LQ.Transport_Method,
                                 '',       // Artikel Nr.
                                 '',       // Farbe
                                 PurchHeaderwithOutstQty_LQ.Sum_Outstanding_Quantity);


                // Buffer für 2. Ebene der EK-Zeilen schreiben...
                Clear(PurchLinewithOutstQty_LQ);
                PurchLinewithOutstQty_LQ.SetRange(Document_Type_Filter, PurchHeaderwithOutstQty_LQ.Document_Type);
                PurchLinewithOutstQty_LQ.SetRange(Document_No_Filter, PurchHeaderwithOutstQty_LQ.Document_No);
                PurchLinewithOutstQty_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
                PurchLinewithOutstQty_LQ.Open();
                while PurchLinewithOutstQty_LQ.Read() do begin

                    CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                     DATABASE::"Purchase Line",
                                     PurchLinewithOutstQty_LQ.Document_No,
                                     PurchLinewithOutstQty_LQ.Location_Code,
                                     '',
                                     PurchLinewithOutstQty_LQ.Expected_Receipt_Date,
                                     1,
                                     PurchLinewithOutstQty_LQ.Buy_from_Vendor_No,
                                     PurchLinewithOutstQty_LQ.Buy_from_Vendor_Name,
                                     PurchLinewithOutstQty_LQ.Buy_from_Country_Region_Code,
                                     PurchLinewithOutstQty_LQ.Order_Type_variable,
                                     PurchLinewithOutstQty_LQ.Purchaser_Code,
                                     PurchLinewithOutstQty_LQ.Shipping_Agent_Code,
                                     PurchLinewithOutstQty_LQ.Transport_Method,
                                     PurchLinewithOutstQty_LQ.No,
                                     PurchLinewithOutstQty_LQ.Colour,
                                     PurchLinewithOutstQty_LQ.Sum_Outstanding_Quantity);
                end;
            end;
            DialogMgt_LC.CloseQueryDialog();
        end;

        if TakeAdviceHeaders_P then begin
            Clear(AdviceHeaderwithOutstQty_LQ);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Buy_from_Vendor_No_Filter, BuyFromVendorNoFilter_P);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Target_Location_Code_Filter, LocationFilter_P);
            AdviceHeaderwithOutstQty_LQ.SetFilter(Expected_Receipt_Date_Filter, ExpectedReceiptDateFilter_P);
            DialogMgt_LC.OpenQueryDialog(StrSubstNo(Text002_L, AdviceLine_LT.TableCaption));
            AdviceHeaderwithOutstQty_LQ.Open();
            while AdviceHeaderwithOutstQty_LQ.Read() do begin
                DialogMgt_LC.UpdateQueryDialogAsDonut(100);
                // Buffer für 1. Ebene der Avis-Zeilen schreiben...
                CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                 DATABASE::"BET FN Advice Header",
                                 AdviceHeaderwithOutstQty_LQ.Document_No,
                                 AdviceHeaderwithOutstQty_LQ.Location_Code,
                                 AdviceHeaderwithOutstQty_LQ.Target_Location_Code,
                                 AdviceHeaderwithOutstQty_LQ.Expected_Receipt_Date,
                                 0,
                                 AdviceHeaderwithOutstQty_LQ.Buy_from_Vendor_No,
                                 AdviceHeaderwithOutstQty_LQ.Buy_from_Vendor_Name,
                                 '', //!! AdviceHeaderwithOutstQty_LQ.Buy_from_Country_Region_Code,
                                 AdviceHeaderwithOutstQty_LQ.Order_Type_variable,
                                 AdviceHeaderwithOutstQty_LQ.Purchaser_Code,
                                 '', //!!AdviceHeaderwithOutstQty_LQ.Shipping_Agent_Code,
                                 AdviceHeaderwithOutstQty_LQ.Transport_Method,
                                 '',       // Artikel Nr.
                                 '',       // Farbe
                                 AdviceHeaderwithOutstQty_LQ.Sum_Outstanding_Quantity);

                // Zusätzliche Eigenschaften
                FillBufferLineAdviceFields(AdviceInformationBufferMDE_PT,
                                           AdviceHeaderwithOutstQty_LQ.Transport_Reference,
                                           AdviceHeaderwithOutstQty_LQ.Est_Time_of_Departure_ETD,
                                           AdviceHeaderwithOutstQty_LQ.Port_of_Departure,
                                           AdviceHeaderwithOutstQty_LQ.Port_of_Arrival,
                                           AdviceHeaderwithOutstQty_LQ.Estimated_Time_of_Arrival_ETA,
                                           AdviceHeaderwithOutstQty_LQ.Bill_of_Lading_No,
                                           AdviceHeaderwithOutstQty_LQ.Container_No,
                                           AdviceHeaderwithOutstQty_LQ.No_of_Boxes,
                                           AdviceHeaderwithOutstQty_LQ.Type_of_shipment,
                                           AdviceHeaderwithOutstQty_LQ.Unit_Volume,
                                           AdviceHeaderwithOutstQty_LQ.Weight,
                                           AdviceHeaderwithOutstQty_LQ.Customs_Registration_No,
                                           AdviceHeaderwithOutstQty_LQ.Container_Type);

                Clear(AdviceLinewithOutstQty_LQ);
                AdviceLinewithOutstQty_LQ.SetRange(Document_No_Filter, AdviceHeaderwithOutstQty_LQ.Document_No);
                AdviceLinewithOutstQty_LQ.SetFilter(Outstanding_Quantity_Filter, '>0');
                AdviceLinewithOutstQty_LQ.Open();
                while AdviceLinewithOutstQty_LQ.Read() do begin
                    // Buffer für 2. Ebene der Avis-Zeilen schreiben...
                    CreateBufferLine(AdviceInformationBufferMDE_PT, NextCounter_L,
                                     DATABASE::"BET FN Advice Line",
                                     AdviceLinewithOutstQty_LQ.Document_No,
                                     AdviceLinewithOutstQty_LQ.Location_Code,
                                     AdviceLinewithOutstQty_LQ.Target_Location_Code,
                                     AdviceLinewithOutstQty_LQ.Expected_Receipt_Date,
                                     1,
                                     AdviceLinewithOutstQty_LQ.Buy_from_Vendor_No,
                                     AdviceLinewithOutstQty_LQ.Buy_from_Vendor_Name,
                                     '', //!! AdviceLinewithOutstQty_LQ.Buy_from_Country_Region_Code,
                                     AdviceLinewithOutstQty_LQ.Order_Type_variable,
                                     AdviceLinewithOutstQty_LQ.Purchaser_Code,
                                     '', //!! AdviceLinewithOutstQty_LQ.Shipping_Agent_Code,
                                     AdviceLinewithOutstQty_LQ.Transport_Method,
                                     AdviceLinewithOutstQty_LQ.Item_No,
                                     AdviceLinewithOutstQty_LQ.Colour,
                                     AdviceLinewithOutstQty_LQ.Sum_Outstanding_Quantity);

                    // Zusätzliche Eigenschaften
                    FillBufferLineAdviceFields(AdviceInformationBufferMDE_PT,
                                               AdviceLinewithOutstQty_LQ.Transport_Reference,
                                               AdviceLinewithOutstQty_LQ.Est_Time_of_Departure_ETD,
                                               AdviceLinewithOutstQty_LQ.Port_of_Departure,
                                               AdviceLinewithOutstQty_LQ.Port_of_Arrival,
                                               AdviceLinewithOutstQty_LQ.Estimated_Time_of_Arrival_ETA,
                                               AdviceLinewithOutstQty_LQ.Bill_of_Lading_No,
                                               AdviceLinewithOutstQty_LQ.Container_No,
                                               AdviceLinewithOutstQty_LQ.No_of_Boxes,
                                               AdviceLinewithOutstQty_LQ.Type_of_shipment,
                                               AdviceLinewithOutstQty_LQ.Unit_Volume,
                                               AdviceLinewithOutstQty_LQ.Weight,
                                               AdviceLinewithOutstQty_LQ.Customs_Registration_No,
                                               AdviceLinewithOutstQty_LQ.Container_Type);

                end;
            end;
            DialogMgt_LC.CloseQueryDialog();
        end;
    end;

    procedure OpenDocument()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
    begin
        case "Source Type" of
            DATABASE::"Purchase Header":
                begin
                    PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, "Source No.");
                    PAGE.RunModal(PAGE::"Purchase Order", PurchaseHeader_LT);
                end;
            DATABASE::"BET FN Advice Header":
                begin
                    AdviceHeader_LT.Get("Source No.");
                    PAGE.RunModal(PAGE::"BET FN Advice", AdviceHeader_LT);
                end;
        end;
    end;

    local procedure CreateBufferLine(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; var NextCounter_P: Integer; SourceType_P: Integer; SourceNo_P: Code[20]; LocationCode_P: Code[10]; TargetLocationCode_P: Code[10]; ExpectedReceiptDate_P: Date; Indentation_P: Integer; BuyFromVendorNo_P: Code[20]; BuyFromVendorName_P: Text[50]; BuyfromCountryRegionCode_P: Code[10]; OrderTypeVariable_P: Code[80]; PurchaserCode_P: Code[10]; ShippingAgent_P: Code[10]; TransportMethod_P: Code[10]; ItemNo_P: Code[20]; Colour_P: Code[10]; OustandingQuantity_P: Decimal)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        i: Integer;
        Item_LT: Record Item;
    begin
        // beterna USC 06.04.2014 OrderTypeVariable_P auf Code80 geändert (#895)
        // Zeile für Beleg / Erw. WE Datum erstellen....
        AdviceInformationBufferMDE_PT.Reset();
        AdviceInformationBufferMDE_PT.Init();
        NextCounter_P += 10000;
        AdviceInformationBufferMDE_PT."Entry No." := NextCounter_P;
        AdviceInformationBufferMDE_PT."Source Type" := SourceType_P;
        AdviceInformationBufferMDE_PT."Source No." := SourceNo_P;
        AdviceInformationBufferMDE_PT."Location Code" := LocationCode_P;
        AdviceInformationBufferMDE_PT."Target Location Code" := TargetLocationCode_P;
        AdviceInformationBufferMDE_PT."Expected Receipt Date" := ExpectedReceiptDate_P;
        AdviceInformationBufferMDE_PT.Identation := Indentation_P;

        AdviceInformationBufferMDE_PT."Buy-from Vendor No." := BuyFromVendorNo_P;
        AdviceInformationBufferMDE_PT."Buy-from Vendor Name" := BuyFromVendorName_P;
        AdviceInformationBufferMDE_PT."Buy-from Country/Region Code" := BuyfromCountryRegionCode_P;
        AdviceInformationBufferMDE_PT."Purchaser Code" := PurchaserCode_P;
        AdviceInformationBufferMDE_PT."Shipping Agent Code" := ShippingAgent_P;
        AdviceInformationBufferMDE_PT."Order Type (variable)" := OrderTypeVariable_P;
        AdviceInformationBufferMDE_PT."Transport Method" := TransportMethod_P;

        AdviceInformationBufferMDE_PT.Validate("Item No.", ItemNo_P);

        // beterna IvA CW  07.01.19 ...
        if (ItemNo_P <> '') and Item_LT.Get(ItemNo_P) then begin
            AdviceInformationBufferMDE_PT."Item Category Code" := Item_LT."Item Category Code";
            AdviceInformationBufferMDE_PT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
            AdviceInformationBufferMDE_PT.Division := Item_LT."BET FN Division";
        end;
        // ... beterna IvA CW  07.01.19

        AdviceInformationBufferMDE_PT.Validate(Colour, Colour_P);


        AdviceInformationBufferMDE_PT.Quantity := OustandingQuantity_P;

        AdviceInformationBufferMDE_PT.CalcFields("Source Type Description Int.");
        if Indentation_P > 0 then
            for i := 1 to Indentation_P do
                AdviceInformationBufferMDE_PT."Source Type Description" += '   ';

        AdviceInformationBufferMDE_PT."Source Type Description" += AdviceInformationBufferMDE_PT."Source Type Description Int.";

        AdviceInformationBufferMDE_PT.Insert();
    end;

    local procedure FillBufferLineAdviceFields(var AdviceInformationBufferMDE_PT: Record "BET FN Advc Info Buffer MDE"; TransportReference_P: Text; EstTimeofDepartureETD_P: Date; PortofDeparture_P: Code[20]; PortofArrival_P: Code[20]; EstimatedTimeofArrivalETA_P: Date; BillofLadingNo_P: Code[20]; ContainerNo_P: Code[20]; NoofBoxes_P: Integer; Typeofshipment_P: Option "0","1","2","3","4","5","6","7","8","9"; UnitVolume_P: Decimal; Weight_P: Decimal; CustomsRegistrationNo_P: Text; ContainerType_P: Option "0","1","2","3","4","5","6","7","8","9")
    begin
        AdviceInformationBufferMDE_PT."Transport Reference" := TransportReference_P;
        AdviceInformationBufferMDE_PT."Est. Time of Departure ETD" := EstTimeofDepartureETD_P;
        AdviceInformationBufferMDE_PT."Port of Departure" := PortofDeparture_P;
        AdviceInformationBufferMDE_PT."Port of Arrival" := PortofArrival_P;
        AdviceInformationBufferMDE_PT."Estimated Time of Arrival ETA" := EstimatedTimeofArrivalETA_P;
        AdviceInformationBufferMDE_PT."Bill of Lading No." := BillofLadingNo_P;
        AdviceInformationBufferMDE_PT."Container No." := ContainerNo_P;
        AdviceInformationBufferMDE_PT."No. of Boxes" := NoofBoxes_P;
        AdviceInformationBufferMDE_PT."Type of shipment" := Typeofshipment_P;
        AdviceInformationBufferMDE_PT."Unit Volume" := UnitVolume_P;
        AdviceInformationBufferMDE_PT.Weight := Weight_P;
        AdviceInformationBufferMDE_PT."Customs Registration No." := CustomsRegistrationNo_P;
        AdviceInformationBufferMDE_PT."Container Type" := ContainerType_P;
        AdviceInformationBufferMDE_PT.Modify();
    end;
}

