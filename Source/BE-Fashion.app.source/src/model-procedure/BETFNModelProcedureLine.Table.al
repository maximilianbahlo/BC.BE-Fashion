/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
table 5138678 "BET FN Model Procedure Line"
{
    // Fashion PK
    // 
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Model Procedure Line';
    DrillDownPageID = "BET FN Model Procedure Line";
    LookupPageID = "BET FN Model Procedure Line";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; "Model Procedur Template Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Procedur Template Code';
            TableRelation = "BET FN Model Procedure Tmplt";
        }
        field(10; "Preparation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparation Date';
        }
        field(11; Responsibility; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Responsibility';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(15; "Task Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Task Code';
            TableRelation = "BET FN Model Procedure Tasks";

            trigger OnValidate()
            var
                ModelProcTask_LT: Record "BET FN Model Procedure Tasks";
            begin
                if ModelProcTask_LT.Get("Task Code") then begin
                    Description := ModelProcTask_LT.Description;
                    "Description 2" := ModelProcTask_LT."Description 2";
                end;
            end;
        }
        field(20; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(22; "Description 2"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(35; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Finished,Canceled';
            OptionMembers = Open,Finished,Canceled;
        }
        field(39; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';

            trigger OnValidate()
            var
                ModProcLine_LT: Record "BET FN Model Procedure Line";
            begin
                if ("Start Date" <> xRec."Start Date") and
                   ("Confirmed Date" = 0D)
                then
                    if ("Start Date" <> 0D) then begin
                        CalcProcessChainPlanned(Rec, true);

                        ModProcLine_LT.Reset();
                        ModProcLine_LT.SetRange("Item No.", "Item No.");
                        ModProcLine_LT.SetRange("Process Chain No.", "Process Chain No.");
                        ModProcLine_LT.SetRange("Line No.", LastLineNo_G);
                        if ModProcLine_LT.FindLast() then
                            ReCalcProcessChainPlanned(ModProcLine_LT, true);

                    end;

                if CurrFieldNo = FieldNo("Start Date") then
                    if "Start Date" = 0D then
                        "Manual Start Date" := false
                    else
                        "Manual Start Date" := true;
            end;
        }
        field(40; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
        }
        field(42; Duration; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Duration';
        }
        field(43; Dependency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Dependency';

            trigger OnLookup()
            var
                ModProcLine_LT: Record "BET FN Model Procedure Line";
            begin
                ModProcLine_LT.Reset();
                ModProcLine_LT.SetRange("Item No.", "Item No.");
                ModProcLine_LT.SetRange("Process Chain No.", "Process Chain No.");
                ModProcLine_LT.SetFilter("Line No.", '>%1', "Line No.");
                if Page.RunModal(0, ModProcLine_LT) = Action::LookupOK then
                    Dependency := ModProcLine_LT."Task Code";
            end;
        }
        field(44; "Document Type"; Enum "BET FN Model Procedure Doc Typ")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            InitValue = "Order";
        }
        field(45; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
            TableRelation = IF ("Kind of receiver" = CONST(Vendor)) "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(47; "Sample Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Order';
            TableRelation = "BET FN Sample Type";

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Sample Type" = '' then begin
                    "Kind of receiver" := "Kind of receiver"::" ";
                    Validate(Receiver, '');
                end else begin
                    "Kind of receiver" := "Kind of receiver"::Vendor;
                    if Item_LT.Get("Item No.") then
                        Validate(Receiver, Item_LT."Vendor No.");
                end;
            end;
        }
        field(49; "Kind of receiver"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Kind of receiver';
            OptionCaption = ' ,Vendor,Customer';
            OptionMembers = " ",Vendor,Customer;
        }
        field(50; Receiver; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiver';
            TableRelation = IF ("Kind of receiver" = CONST(Vendor)) Vendor
            ELSE
            IF ("Kind of receiver" = CONST(Customer)) Customer;

            trigger OnValidate()
            var
                Cust_LT: Record Customer;
                Vend_LT: Record Vendor;
            begin
                if Receiver = '' then
                    "Receiver Name" := ''
                else
                    case "Kind of receiver" of
                        "Kind of receiver"::" ":
                            "Receiver Name" := '';
                        "Kind of receiver"::Vendor:
                            if Vend_LT.Get(Receiver) then
                                "Receiver Name" := Vend_LT.Name;
                        "Kind of receiver"::Customer:
                            if Cust_LT.Get(Receiver) then
                                "Receiver Name" := Cust_LT.Name;
                    end;
            end;
        }
        field(51; "Receiver Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiver Name';
            Editable = false;
        }
        field(55; "Manual Start Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Start Date';
        }
        field(56; "Manual Due Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Due Date';
        }
        field(105; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                VarTab: Record "Item Variant";
            begin
                if "Variant Code" = '' then begin
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                end else begin
                    VarTab.Get("Item No.", "Variant Code");
                    Colour := VarTab."BET FN Colour";
                    "Size Run" := VarTab."BET FN Size Run";
                    Size := VarTab."BET FN Size";
                end;
            end;
        }
        field(106; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(107; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(108; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                FashionGetVariant(Rec);
            end;
        }
        field(109; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(65200; "Process Chain No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Process Chain No.';
            Description = 'Fashion PK';
            TableRelation = "BET FN Process Chain Header";
        }
        field(65201; "Confirmed Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Confirmed Date';
            Description = 'Fashion PK';

            trigger OnValidate()
            var
                ModProcLine_LT: Record "BET FN Model Procedure Line";
            begin
                //ML FD 20.04.12
                if not SkipStatusCheck_G then begin
                    CheckOrderStatus(Rec);

                    if ("Confirmed Date" <> 0D) and
                       ("Confirmed Date" <> xRec."Confirmed Date")
                    then
                        Status := Status::Finished
                    else
                        Status := Status::Open;
                end;

                if ("Confirmed Date" <> xRec."Confirmed Date") then begin
                    if ("Confirmed Date" <> 0D) then begin
                        Status := Status::Finished;

                        CalcProcessChainDue(Rec, true);

                        ModProcLine_LT.Reset();
                        ModProcLine_LT.SetRange("Item No.", "Item No.");
                        ModProcLine_LT.SetRange("Process Chain No.", "Process Chain No.");
                        ModProcLine_LT.SetRange("Line No.", LastLineNo_G);
                        if ModProcLine_LT.FindLast() then
                            ReCalcProcessChainDue(ModProcLine_LT);
                    end;

                    //ML FD 23.11.12...
                    /*
                    //Vorhergehende Prozessschritte auf erledigt setzen, falls übersprungen
                    ModProcLine_LT.Reset();
                    ModProcLine_LT.SetRange("Item No.","Item No.");
                    ModProcLine_LT.SetRange("Process Chain No.","Process Chain No.");
                    ModProcLine_LT.SetFilter("Line No.",'<%1',"Line No.");
                    ModProcLine_LT.SetRange(Status,ModProcLine_LT.Status::Open);
                    if not ModProcLine_LT.IsEmpty() THEN
                      ModProcLine_LT.ModifyAll(Status,ModProcLine_LT.Status::Finished);
                    */
                    //...ML FD 23.11.12

                    //Aktualisiere Bestellung
                    if ("Document Type" = "Document Type"::Order) and
                       ("Document No." <> '')
                    then
                        UpdatePurchOrderDates("Document No.");
                end;

            end;
        }
        field(65202; "Table ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
            Description = 'Fashion PK';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(65203; "Field ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Field ID';
            Description = 'Fashion PK';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Table ID"));
        }
        field(65204; "Calculation Condition"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Condition';
            Description = 'Fashion PK';
            OptionCaption = '<<>,>,<>';
            OptionMembers = "0","1","2";
        }
        field(65205; "Affects Ending Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Affects Ending Date';
            Description = 'Fashion PK';
        }
        field(65206; "Active Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active Version';
            Description = 'Fashion PK';
        }
        field(65207; "Table Name"; Text[50])
        {

            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object Type" = CONST(Table),
                                                             "Object ID" = FIELD("Table ID")));
            Caption = 'Table Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65208; "Field Name"; Text[50])
        {

            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Table ID"),
                                                        "No." = FIELD("Field ID")));
            Caption = 'Field Name';
            Description = 'Fashion PK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65209; "Linked To var. Order Status"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To var. Order Status';
            Description = 'Fashion PK';
        }
        field(65210; "Linked To Order Status Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Linked To Order Status Text';
            Description = 'Fashion PK';
            Editable = false;
        }
        field(65211; "Variable Shipping Time"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Variable Shipping Time';
            Description = 'Fashion PK';
        }
        field(65212; "Inbound Update Only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Inbound Update Only';
            Description = 'Fashion PK';
        }
        field(65213; "Status Picture"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Status Picture';
            Description = 'Fashion PK';
            SubType = Bitmap;
        }
    }

    keys
    {
        key(Key1; "Process Chain No.", "Item No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Status)
        {
        }
        key(Key3; Status, "Due Date")
        {
        }
        key(Key4; "Item No.", Dependency)
        {
        }
        key(Key5; Status, Responsibility, "Due Date")
        {
        }
        key(Key6; "Item No.", "Process Chain No.", Dependency)
        {
            MaintainSIFTIndex = false;
        }
        key(Key7; "Item No.", "Document No.", "Document Type")
        {
            MaintainSIFTIndex = false;
        }
        key(Key8; "Item No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        CalledByLineNo_G: Integer;
        LastLineNo_G: Integer;
        SkipStatusCheck_G: Boolean;
        CalledByRelease_G: Boolean;
        SkipConfirmation_G: Boolean;

    [Scope('OnPrem')]
    procedure FashionGetVariant(var ModProcLine_PT: Record "BET FN Model Procedure Line")
    var
        FashVariant_LT: Record "Item Variant";
    begin
        if (ModProcLine_PT.Colour = '') or (ModProcLine_PT."Size Run" = '') or (ModProcLine_PT.Size = '') then begin
            if ModProcLine_PT."Variant Code" <> '' then
                ModProcLine_PT."Variant Code" := '';
        end else
            if ModProcLine_PT."Variant Code" <> '' then begin
                FashVariant_LT.Get(ModProcLine_PT."Item No.", ModProcLine_PT."Variant Code");
                ModProcLine_PT.TestField(Colour, FashVariant_LT."BET FN Colour");
                ModProcLine_PT.TestField("Size Run", FashVariant_LT."BET FN Size Run");
                ModProcLine_PT.TestField(Size, FashVariant_LT."BET FN Size");
            end else begin
                FashVariant_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
                FashVariant_LT.SetRange("BET FN Colour", ModProcLine_PT.Colour);
                FashVariant_LT.SetRange("BET FN Size Run", ModProcLine_PT."Size Run");
                FashVariant_LT.SetRange("BET FN Size", ModProcLine_PT.Size);
                FashVariant_LT.FindFirst(); //ML FD 20.04.12 ('-');
                ModProcLine_PT."Variant Code" := FashVariant_LT.Code
            end;
    end;

    [Scope('OnPrem')]
    procedure CreateVendorSampleOrder(var ModProcLine_PT: Record "BET FN Model Procedure Line"; QtyType_P: Option OneVariant,OneVariantPerColour,AllVariants; SourceDate_P: Date)
    var
        PurchSetup_LT: Record "Purchases & Payables Setup";
        ItemVar_LT: Record "Item Variant";
        ColourAssi_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        PurchHead_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        PDM_Production_Setup_LT: Record "BET FN PDM Setup";
        SampleType_LT: Record "BET FN Sample Type";
        NoSerMngt_LC: Codeunit NoSeriesManagement;
        LineNo_L: Integer;
        F_L: Dialog;
        I_L: Integer;
        Total_L: Integer;
        CreateOrderTxt: Label 'Create Order:';
    begin
        ModProcLine_PT.TestField(Status, ModProcLine_PT.Status::Open);
        ModProcLine_PT.TestField("Document No.", '');
        ModProcLine_PT.TestField("Item No.");
        ModProcLine_PT.TestField("Kind of receiver", ModProcLine_PT."Kind of receiver"::Vendor);
        ModProcLine_PT.TestField(Receiver);
        if QtyType_P = QtyType_P::OneVariant then
            ModProcLine_PT.TestField(ModProcLine_PT."Variant Code");

        Item_LT.Get(ModProcLine_PT."Item No.");
        Item_LT.TestField("BET FN Season");

        PDM_Production_Setup_LT.Get();
        PDM_Production_Setup_LT.TestField("Sample Orders");
        PDM_Production_Setup_LT.TestField("Sample Location");

        PurchHead_LT.Init();
        PurchHead_LT."Document Type" := PurchHead_LT."Document Type"::Order;
        PurchHead_LT."No." := NoSerMngt_LC.GetNextNo(PDM_Production_Setup_LT."Sample Orders", WorkDate(), true);

        PurchSetup_LT.Get();
        PurchSetup_LT.TestField("Order Nos.");

        PurchHead_LT.Insert();
        if ModProcLine_PT."Sample Type" <> '' then
            PurchHead_LT."No. Series" := PDM_Production_Setup_LT."Sample Orders"
        else
            PurchHead_LT."No. Series" := PurchSetup_LT."Order Nos.";

        PurchHead_LT.Validate("Posting Date", WorkDate());
        PurchHead_LT."BET FN Order Type Fix" := PurchHead_LT."BET FN Order Type Fix"::Sample;
        PurchHead_LT.Validate("Buy-from Vendor No.", ModProcLine_PT.Receiver);
        PurchHead_LT.Validate("Order Date", WorkDate());
        if ModProcLine_PT."Sample Type" <> '' then begin
            SampleType_LT.Get(ModProcLine_PT."Sample Type");
            if SampleType_LT."Order Type Code" <> '' then
                PurchHead_LT.Validate("BET FN Order Type Variable", SampleType_LT."Order Type Code");
            PurchHead_LT.Validate("Location Code", PDM_Production_Setup_LT."Sample Location");
        end;
        PurchHead_LT.Validate("Posting Date", WorkDate());
        PurchHead_LT.Validate("Requested Receipt Date", SourceDate_P);
        PurchHead_LT.Validate("Expected Receipt Date", SourceDate_P);
        PurchHead_LT.Modify();

        ModProcLine_PT."Document Type" := PurchHead_LT."Document Type";
        ModProcLine_PT."Document No." := PurchHead_LT."No.";
        ModProcLine_PT.Status := ModProcLine_PT.Status::Finished;
        ModProcLine_PT.Modify();
        LineNo_L := 0;
        case QtyType_P of
            QtyType_P::OneVariant:
                begin
                    F_L.Open(CreateOrderTxt);
                    PurchLine_LT.Init();
                    PurchLine_LT."Document Type" := PurchHead_LT."Document Type";
                    PurchLine_LT."Document No." := PurchHead_LT."No.";
                    LineNo_L := LineNo_L + 10000;
                    PurchLine_LT."Line No." := LineNo_L;
                    PurchLine_LT."Buy-from Vendor No." := PurchHead_LT."Buy-from Vendor No.";
                    PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.Validate("No.", ModProcLine_PT."Item No.");
                    if ModProcLine_PT."Variant Code" <> '' then
                        PurchLine_LT.Validate("Variant Code", ModProcLine_PT."Variant Code")
                    else begin
                        PurchLine_LT.Validate("BET FN Colour", ModProcLine_PT.Colour);
                        PurchLine_LT.Validate("BET FN Size Run", ModProcLine_PT."Size Run");
                        PurchLine_LT.Validate("BET FN Size", ModProcLine_PT.Size)
                    end;
                    PurchLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                    if PurchHead_LT."BET FN Order Type Fix" <> PurchHead_LT."BET FN Order Type Fix"::Sample then
                        PurchLine_LT.TestField("Direct Unit Cost");
                    PurchLine_LT.Insert();
                    F_L.Close();
                end;
            QtyType_P::OneVariantPerColour:
                begin
                    ColourAssi_LT.Reset();
                    ColourAssi_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
                    if ColourAssi_LT.Find('-') then begin
                        F_L.Open(CreateOrderTxt + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
                        Total_L := ColourAssi_LT.Count();
                        I_L := 0;
                        repeat
                            I_L := I_L + 1;
                            F_L.Update(1, Round(I_L / Total_L * 10000, 1));
                            ItemVar_LT.Reset();
                            ItemVar_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
                            ItemVar_LT.SetRange("BET FN Colour", ColourAssi_LT."Colour Code");
                            if ModProcLine_PT."Size Run" <> '' then
                                ItemVar_LT.SetRange("BET FN Size Run", ModProcLine_PT."Size Run");
                            if ModProcLine_PT.Size <> '' then
                                ItemVar_LT.SetRange("BET FN Size", ModProcLine_PT.Size);

                            ItemVar_LT.Find('-');

                            PurchLine_LT.Init();
                            PurchLine_LT."Document Type" := PurchHead_LT."Document Type";
                            PurchLine_LT."Document No." := PurchHead_LT."No.";
                            LineNo_L := LineNo_L + 10000;
                            PurchLine_LT."Line No." := LineNo_L;
                            PurchLine_LT."Buy-from Vendor No." := PurchHead_LT."Buy-from Vendor No.";
                            PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
                            PurchLine_LT.Validate("No.", ModProcLine_PT."Item No.");

                            PurchLine_LT.Validate("Variant Code", ItemVar_LT.Code);
                            PurchLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                            if PurchHead_LT."BET FN Order Type Fix" <> PurchHead_LT."BET FN Order Type Fix"::Sample then
                                PurchLine_LT.TestField(PurchLine_LT."Direct Unit Cost");
                            PurchLine_LT.Insert();
                        until ColourAssi_LT.Next() = 0;
                        F_L.Close();
                    end;
                end;
            QtyType_P::AllVariants:
                begin
                    ItemVar_LT.Reset();
                    ItemVar_LT.SetRange(ItemVar_LT."Item No.", ModProcLine_PT."Item No.");
                    if ItemVar_LT.Find('-') then begin
                        F_L.Open(CreateOrderTxt + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
                        Total_L := ItemVar_LT.Count();
                        I_L := 0;
                        repeat
                            I_L := I_L + 1;
                            F_L.Update(1, Round(I_L / Total_L * 10000, 1));

                            PurchLine_LT.Init();
                            PurchLine_LT."Document Type" := PurchHead_LT."Document Type";
                            PurchLine_LT."Document No." := PurchHead_LT."No.";
                            LineNo_L := LineNo_L + 10000;
                            PurchLine_LT."Line No." := LineNo_L;
                            PurchLine_LT."Buy-from Vendor No." := PurchHead_LT."Buy-from Vendor No.";
                            PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
                            PurchLine_LT.Validate("No.", ModProcLine_PT."Item No.");
                            PurchLine_LT.Validate("Variant Code", ItemVar_LT.Code);
                            PurchLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                            if PurchHead_LT."BET FN Order Type Fix" <> PurchHead_LT."BET FN Order Type Fix"::Sample then
                                PurchLine_LT.TestField("Direct Unit Cost");
                            PurchLine_LT.Insert();
                        until ItemVar_LT.Next() = 0;
                        F_L.Close();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CLearDates(var ModelProcLine_PT: Record "BET FN Model Procedure Line")
    var
        ModelProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        ModelProcLine_LT.Reset();
        ModelProcLine_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
        ModelProcLine_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
        ModelProcLine_LT.ModifyAll("Start Date", 0D);
        ModelProcLine_LT.ModifyAll("Due Date", 0D);
        ModelProcLine_LT.ModifyAll("Confirmed Date", 0D); //ML FD 20.04.12
        ModelProcLine_LT.ModifyAll("Manual Start Date", false);
        ModelProcLine_LT.ModifyAll("Manual Due Date", false);
    end;

    [Scope('OnPrem')]
    procedure CalcDueDate(var ModelProcLine_PT: Record "BET FN Model Procedure Line"; Direction_P: Option Forward,Backward)
    var
        ModelProcLine_LT: Record "BET FN Model Procedure Line";
        ModelProcLine2_LT: Record "BET FN Model Procedure Line";
        ModelProcLine3_LT: Record "BET FN Model Procedure Line";
        NextFound_L: Boolean;
        PrevFound_L: Boolean;
        i: Integer;
        NoTaskWithoutSuccessorFoundErr: Label 'No task without successor found.';
    begin
        // Allgemeine Bedienhinweise:
        // - Vorwärtsberechnet wir nur von Positionen, die ein "Startdatum" haben und keinen Vorgänger haben (Field "Previous Step" = '')
        // - Rückwärtsgerechnet wird von Positionen, die ein "Fälligkeitsdatum" haben und keinen Nachfolger (Blau markiert) haben.

        if Direction_P = Direction_P::Forward then begin
            // 1. Fälligkeitsdatum zurücksetzen
            ModelProcLine_LT.Reset();
            ModelProcLine_LT.SetCurrentKey("Item No.", Dependency);
            ModelProcLine_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
            ModelProcLine_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
            ModelProcLine_LT.ModifyAll("Due Date", 0D);
            ModelProcLine_LT.ModifyAll("Manual Due Date", false);

            ModelProcLine_LT.SetFilter(Dependency, '<>%1', '');
            ModelProcLine_LT.ModifyAll("Start Date", 0D);
            ModelProcLine_LT.ModifyAll("Manual Start Date", false);

            // 2. Die ohne Vorgänger berechnen
            i := 0;
            ModelProcLine_LT.SetRange(Dependency, '');
            ModelProcLine_LT.SetFilter(ModelProcLine_LT."Start Date", '<>%1', 0D);
            if ModelProcLine_LT.FindSet(true, false) then
                repeat
                    ModelProcLine_LT."Due Date" :=
                    CalcDate(Format(ModelProcLine_LT.Duration), ModelProcLine_LT."Start Date");
                    i := i + 1;
                    ModelProcLine_LT.Modify();
                until ModelProcLine_LT.Next() = 0;

            // 3. Die den Berechneten zum Vorgänger haben
            NextFound_L := true;
            while NextFound_L do begin
                ModelProcLine_LT.Reset();
                ModelProcLine_LT.SetCurrentKey("Item No.", Dependency);
                ModelProcLine_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                ModelProcLine_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
                ModelProcLine_LT.SetFilter(ModelProcLine_LT."Due Date", '<>%1', 0D);
                if ModelProcLine_LT.Find('-') then
                    repeat
                        NextFound_L := false;
                        ModelProcLine2_LT.Reset();
                        ModelProcLine2_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                        ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
                        ModelProcLine2_LT.SetRange(Dependency, ModelProcLine_LT."Task Code");
                        if ModelProcLine2_LT.FindSet(true, false) then
                            repeat
                                if ModelProcLine2_LT."Start Date" = 0D then begin
                                    ModelProcLine2_LT."Start Date" := ModelProcLine_LT."Due Date";
                                    ModelProcLine2_LT."Due Date" :=
                                      CalcDate(Format(ModelProcLine2_LT.Duration), ModelProcLine2_LT."Start Date");
                                    i := i + 1;
                                    ModelProcLine2_LT.Modify();
                                end;
                            until ModelProcLine2_LT.Next() = 0;
                    until ModelProcLine_LT.Next() = 0;

                // 4. Gibt es noch einen berechneten Vorgänger?
                NextFound_L := false;
                ModelProcLine2_LT.Reset();
                ModelProcLine2_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
                ModelProcLine2_LT.SetRange("Due Date", 0D);
                if ModelProcLine2_LT.Find('-') then
                    repeat
                        ModelProcLine3_LT.Reset();
                        ModelProcLine3_LT.SetRange("Item No.", ModelProcLine2_LT."Item No.");
                        ModelProcLine3_LT.SetRange("Task Code", ModelProcLine2_LT.Dependency);
                        ModelProcLine3_LT.SetFilter("Due Date", '<>%1', 0D);
                        if ModelProcLine3_LT.FindFirst() then
                            NextFound_L := true;
                    until NextFound_L or (ModelProcLine2_LT.Next() = 0);
            end;

        end else begin

            // Rückwärts rechnen
            // 1. Startdatum zurücksetzen
            ModelProcLine_LT.Reset();
            ModelProcLine_LT.SetCurrentKey("Item No.", Dependency);
            ModelProcLine_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
            ModelProcLine_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
            ModelProcLine_LT.ModifyAll(ModelProcLine_LT."Start Date", 0D);
            ModelProcLine_LT.ModifyAll("Manual Start Date", false);

            // 2. Von denen mit Nachfolger das Fälligkeitsdatum löschen
            if ModelProcLine_LT.Find('-') then
                repeat
                    ModelProcLine2_LT.Reset();
                    ModelProcLine2_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                    ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_LT."Item No.");
                    ModelProcLine2_LT.SetRange(Dependency, ModelProcLine_LT."Task Code");
                    if ModelProcLine2_LT.FindFirst() then begin
                        ModelProcLine_LT."Due Date" := 0D;
                        ModelProcLine_LT."Manual Due Date" := false;
                        ModelProcLine_LT.Modify();
                    end
                until ModelProcLine_LT.Next() = 0;

            // 3. Die mit Fälligkeitsdatum und ohne Nachfolger markieren
            PrevFound_L := false;
            ModelProcLine_LT.Ascending(false);
            ModelProcLine_LT.SetFilter(ModelProcLine_LT."Due Date", '<>%1', 0D);
            if ModelProcLine_LT.Find('-') then
                repeat
                    ModelProcLine2_LT.Reset();
                    ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_LT."Item No.");
                    ModelProcLine2_LT.SetRange(Dependency, ModelProcLine_LT."Task Code");
                    if not ModelProcLine2_LT.FindFirst() then begin
                        ModelProcLine_LT.Mark(true);
                        PrevFound_L := true;
                    end
                until ModelProcLine_LT.Next() = 0;

            // 4. Die mit Fälligkeitsdatum und ohne Nachfolger markieren
            if not PrevFound_L then begin
                // wenn keine Aufgabe ohne Nachfolger, dann evtl. Fälligkeit nicht auf letzter Position
                // Markieren alle mit Fälligkeits- und ohne Startdatum
                ModelProcLine_LT.SetFilter(ModelProcLine_LT."Start Date", '%1', 0D);
                if ModelProcLine_LT.Find('-') then
                    repeat
                        ModelProcLine_LT.Mark(true);
                        PrevFound_L := true;
                    until ModelProcLine_LT.Next() = 0;
            end;
            ModelProcLine_LT.SetRange(ModelProcLine_LT."Start Date");

            if not PrevFound_L then
                Error(NoTaskWithoutSuccessorFoundErr);

            // 5. Die ohne Nachfolger berechnen
            i := 0;
            ModelProcLine_LT.MarkedOnly(true);
            if ModelProcLine_LT.Find('-') then
                repeat
                    ModelProcLine_LT."Start Date" :=
                      CalcDate('-' + Format(ModelProcLine_LT.Duration), ModelProcLine_LT."Due Date");
                    i := i - 1;
                    ModelProcLine_LT.Modify();
                until ModelProcLine_LT.Next() = 0;
            ModelProcLine_LT.MarkedOnly(false);

            // 6. Für die berechneten den Vorgänger finden und berechnen
            NextFound_L := true;
            while NextFound_L do begin
                ModelProcLine_LT.Reset();
                ModelProcLine_LT.SetCurrentKey("Item No.", Dependency);
                ModelProcLine_LT.Ascending(true);
                ModelProcLine_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                ModelProcLine_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
                ModelProcLine_LT.SetFilter("Start Date", '<>%1', 0D);
                NextFound_L := false;
                if ModelProcLine_LT.Find('-') then
                    repeat
                        ModelProcLine2_LT.Reset();
                        ModelProcLine2_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                        ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_LT."Item No.");
                        ModelProcLine2_LT.SetRange("Task Code", ModelProcLine_LT.Dependency);
                        if ModelProcLine2_LT.Find('-') then
                            repeat
                                if ModelProcLine2_LT."Due Date" = 0D then begin
                                    ModelProcLine2_LT."Due Date" := ModelProcLine_LT."Start Date";
                                    ModelProcLine2_LT."Start Date" :=
                                      CalcDate('-' + Format(ModelProcLine2_LT.Duration), ModelProcLine2_LT."Due Date");
                                    i := i - 1;
                                    ModelProcLine2_LT.Modify();
                                end;
                            until ModelProcLine2_LT.Next() = 0;
                    until ModelProcLine_LT.Next() = 0;

                // 7. Gibt es noch einen berechneten Nachfolger?
                NextFound_L := false;
                ModelProcLine2_LT.Reset();
                ModelProcLine2_LT.SetRange("Process Chain No.", ModelProcLine_PT."Process Chain No."); //ML FD 20.04.12
                ModelProcLine2_LT.SetRange("Item No.", ModelProcLine_PT."Item No.");
                ModelProcLine2_LT.SetRange("Start Date", 0D);
                if ModelProcLine2_LT.Find('-') then
                    repeat
                        ModelProcLine3_LT.Reset();
                        ModelProcLine3_LT.SetRange("Item No.", ModelProcLine2_LT."Item No.");
                        ModelProcLine3_LT.SetRange(Dependency, ModelProcLine2_LT."Task Code");
                        ModelProcLine3_LT.SetFilter("Start Date", '<>%1', 0D);
                        if not ModelProcLine3_LT.IsEmpty() then
                            NextFound_L := true;
                    until NextFound_L or (ModelProcLine2_LT.Next() = 0);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SuccessorExists(ModProcLine_PT: Record "BET FN Model Procedure Line"): Boolean
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        ModProcLine_LT.Reset();
        ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
        ModProcLine_LT.SetRange(Dependency, ModProcLine_PT."Task Code");
        exit(not ModProcLine_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure OpenDocument(ModProcLine_LT: Record "BET FN Model Procedure Line")
    var
        SalesHead_LT: Record "Sales Header";
        PurchHead_LT: Record "Purchase Header";
    begin
        if ModProcLine_LT."Document No." <> '' then
            case ModProcLine_LT."Kind of receiver" of
                ModProcLine_LT."Kind of receiver"::Vendor:
                    case ModProcLine_LT."Document Type" of
                        ModProcLine_LT."Document Type"::Order:
                            begin
                                PurchHead_LT.Reset();
                                PurchHead_LT.SetRange("Document Type", PurchHead_LT."Document Type"::Order);
                                PurchHead_LT.SetRange("No.", ModProcLine_LT."Document No.");
                                PurchHead_LT.Find('-');
                                Page.RunModal(Page::"Purchase Order", PurchHead_LT);
                            end;
                    end;
                ModProcLine_LT."Kind of receiver"::Customer:
                    case ModProcLine_LT."Document Type" of
                        ModProcLine_LT."Document Type"::Order:
                            begin
                                SalesHead_LT.Reset();
                                SalesHead_LT.SetRange("Document Type", SalesHead_LT."Document Type"::Order);
                                SalesHead_LT.SetRange("No.", ModProcLine_LT."Document No.");
                                if SalesHead_LT.Find('-') then
                                    Page.RunModal(Page::"Sales Order", SalesHead_LT);
                            end;
                    end;
            end
    end;

    [Scope('OnPrem')]
    procedure CreateCustomerSampleOrder(var ModProcLine_PT: Record "BET FN Model Procedure Line"; QtyType_P: Option OneVariant,OneVariantPerColour,AllVariants; SourceDate_P: Date)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        ItemVar_LT: Record "Item Variant";
        ColourAssi_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        SalesHead_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PDM_Production_Setup_LT: Record "BET FN PDM Setup";
        SampleType_LT: Record "BET FN Sample Type";
        NoSerMngt_LC: Codeunit NoSeriesManagement;
        F_L: Dialog;
        LineNo_L: Integer;
        I_L: Integer;
        Total_L: Integer;
        CreateOrderTxt: Label 'Create Order:';
    begin
        ModProcLine_PT.TestField(Status, ModProcLine_PT.Status::Open);
        ModProcLine_PT.TestField("Document No.", '');
        ModProcLine_PT.TestField("Item No.");
        ModProcLine_PT.TestField("Kind of receiver", ModProcLine_PT."Kind of receiver"::Customer);
        ModProcLine_PT.TestField(Receiver);
        ModProcLine_PT.TestField("Process Chain No."); //ML FD 20.04.12
        if QtyType_P = QtyType_P::OneVariant then
            ModProcLine_PT.TestField(ModProcLine_PT."Variant Code");

        Item_LT.Get(ModProcLine_PT."Item No.");
        Item_LT.TestField("BET FN Season");

        PDM_Production_Setup_LT.Get();
        PDM_Production_Setup_LT.TestField("Sample Orders");
        PDM_Production_Setup_LT.TestField("Sample Location");

        SalesHead_LT.Init();
        SalesHead_LT."Document Type" := SalesHead_LT."Document Type"::Order;
        SalesHead_LT."No." := NoSerMngt_LC.GetNextNo(PDM_Production_Setup_LT."Sample Orders", WorkDate(), true);

        SalesSetup_LT.Get();
        SalesSetup_LT.TestField("Order Nos.");

        SalesHead_LT.Insert(true);
        if ModProcLine_PT."Sample Type" <> '' then
            SalesHead_LT."No. Series" := PDM_Production_Setup_LT."Sample Orders"
        else
            SalesHead_LT."No. Series" := SalesSetup_LT."Order Nos.";

        SalesHead_LT.Validate("Posting Date", WorkDate());
        SalesHead_LT."BET FN Order Type Fix" := SalesHead_LT."BET FN Order Type Fix"::Sample;
        SalesHead_LT.Validate("Sell-to Customer No.", ModProcLine_PT.Receiver);
        SalesHead_LT.Validate("Order Date", WorkDate());
        SalesHead_LT.Validate("Posting Date", WorkDate());
        SalesHead_LT.Validate("Shipment Date", SourceDate_P);
        if ModProcLine_PT."Sample Type" <> '' then begin
            SalesHead_LT.Validate("Location Code", PDM_Production_Setup_LT."Sample Location");
            SampleType_LT.Get(ModProcLine_PT."Sample Type");
            if SampleType_LT."Order Type Code" <> '' then
                SalesHead_LT.Validate("BET FN Order Type Variable", SampleType_LT."Order Type Code");
        end;
        SalesHead_LT.Modify();

        ModProcLine_PT."Document Type" := SalesHead_LT."Document Type";
        ModProcLine_PT."Document No." := SalesHead_LT."No.";
        ModProcLine_PT.Status := ModProcLine_PT.Status::Finished;
        ModProcLine_PT.Modify();
        LineNo_L := 0;
        case QtyType_P of
            QtyType_P::OneVariant:
                begin
                    F_L.Open(CreateOrderTxt);
                    SalesLine_LT.Init();
                    SalesLine_LT."Document Type" := SalesHead_LT."Document Type";
                    SalesLine_LT."Document No." := SalesHead_LT."No.";
                    LineNo_L := LineNo_L + 10000;
                    SalesLine_LT."Line No." := LineNo_L;
                    SalesLine_LT."Sell-to Customer No." := SalesHead_LT."Sell-to Customer No.";
                    SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.Validate("No.", ModProcLine_PT."Item No.");
                    if ModProcLine_PT."Variant Code" <> '' then
                        SalesLine_LT.Validate("Variant Code", ModProcLine_PT."Variant Code")
                    else begin
                        SalesLine_LT.Validate("BET FN Colour", ModProcLine_PT.Colour);
                        SalesLine_LT.Validate("BET FN Size Run", ModProcLine_PT."Size Run");
                        SalesLine_LT.Validate("BET FN Size", ModProcLine_PT.Size)
                    end;
                    SalesLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                    if SalesHead_LT."BET FN Order Type Fix" <> SalesHead_LT."BET FN Order Type Fix"::Sample then
                        SalesLine_LT.TestField("Unit Price");
                    SalesLine_LT.Insert();
                    F_L.Close();
                end;
            QtyType_P::OneVariantPerColour:
                begin
                    ColourAssi_LT.Reset();
                    ColourAssi_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
                    if ColourAssi_LT.Find('-') then begin
                        F_L.Open(CreateOrderTxt + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
                        Total_L := ColourAssi_LT.Count();
                        I_L := 0;
                        repeat
                            I_L := I_L + 1;
                            F_L.Update(1, Round(I_L / Total_L * 10000, 1));
                            ItemVar_LT.Reset();
                            ItemVar_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
                            ItemVar_LT.SetRange("BET FN Colour", ColourAssi_LT."Colour Code");
                            if ModProcLine_PT."Size Run" <> '' then
                                ItemVar_LT.SetRange("BET FN Size Run", ModProcLine_PT."Size Run");
                            if ModProcLine_PT.Size <> '' then
                                ItemVar_LT.SetRange("BET FN Size", ModProcLine_PT.Size);

                            ItemVar_LT.Find('-');

                            SalesLine_LT.Init();
                            SalesLine_LT."Document Type" := SalesHead_LT."Document Type";
                            SalesLine_LT."Document No." := SalesHead_LT."No.";
                            LineNo_L := LineNo_L + 10000;
                            SalesLine_LT."Line No." := LineNo_L;
                            SalesLine_LT."Sell-to Customer No." := SalesHead_LT."Sell-to Customer No.";
                            SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                            SalesLine_LT.Validate("No.", ModProcLine_PT."Item No.");

                            SalesLine_LT.Validate("Variant Code", ItemVar_LT.Code);
                            SalesLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                            if SalesHead_LT."BET FN Order Type Fix" <> SalesHead_LT."BET FN Order Type Fix"::Sample then
                                SalesLine_LT.TestField("Unit Price");
                            SalesLine_LT.Insert();
                        until ColourAssi_LT.Next() = 0;
                        F_L.Close();
                    end;
                end;
            QtyType_P::AllVariants:
                begin
                    ItemVar_LT.Reset();
                    ItemVar_LT.SetRange(ItemVar_LT."Item No.", ModProcLine_PT."Item No.");
                    if ItemVar_LT.Find('-') then begin
                        F_L.Open(CreateOrderTxt + ' @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
                        Total_L := ItemVar_LT.Count();
                        I_L := 0;
                        repeat
                            I_L := I_L + 1;
                            F_L.Update(1, Round(I_L / Total_L * 10000, 1));
                            SalesLine_LT.Init();
                            SalesLine_LT."Document Type" := SalesHead_LT."Document Type";
                            SalesLine_LT."Document No." := SalesHead_LT."No.";
                            LineNo_L := LineNo_L + 10000;
                            SalesLine_LT."Line No." := LineNo_L;
                            SalesLine_LT."Sell-to Customer No." := SalesHead_LT."Sell-to Customer No.";
                            SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                            SalesLine_LT.Validate("No.", ModProcLine_PT."Item No.");
                            SalesLine_LT.Validate("Variant Code", ItemVar_LT.Code);
                            SalesLine_LT.Validate(Quantity, ModProcLine_PT.Quantity);
                            if SalesHead_LT."BET FN Order Type Fix" <> SalesHead_LT."BET FN Order Type Fix"::Sample then
                                SalesLine_LT.TestField(SalesLine_LT."Unit Price");
                            SalesLine_LT.Insert();
                        until ItemVar_LT.Next() = 0;
                        F_L.Close();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetTemplate(ModProcTempl_PT: Record "BET FN Model Procedure Tmplt"; ItemNo_P: Code[20])
    var
        ModProcTemplLine_LT: Record "BET FN Model Proc Tmplt Ln";
        Item_LT: Record Item;
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        Vend_LT: Record Vendor;
    begin
        Item_LT.Get(ItemNo_P);
        ModProcLine_LT.Reset();
        ModProcLine_LT.SetRange(ModProcLine_LT."Item No.", Item_LT."No.");
        ModProcLine_LT.DeleteAll();

        ModProcTemplLine_LT.Reset();
        ModProcTemplLine_LT.SetRange(Code, ModProcTempl_PT.Code);
        if ModProcTemplLine_LT.Find('-') then
            repeat
                ModProcLine_LT.Init();
                ModProcLine_LT."Item No." := Item_LT."No.";
                ModProcLine_LT."Line No." := ModProcTemplLine_LT."Line No.";
                ModProcLine_LT."Model Procedur Template Code" := ModProcTempl_PT.Code;
                ModProcLine_LT.Validate("Task Code", ModProcTemplLine_LT."Task Code");
                ModProcLine_LT.Responsibility := ModProcTemplLine_LT.Responsibility;
                ModProcLine_LT.Duration := ModProcTemplLine_LT.Duration;
                ModProcLine_LT.Dependency := ModProcTemplLine_LT.Dependency;
                ModProcLine_LT.Responsibility := ModProcTemplLine_LT.Responsibility;
                ModProcLine_LT."Kind of receiver" := ModProcTemplLine_LT."Kind of Receiver";
                ModProcLine_LT."Sample Type" := ModProcTemplLine_LT."Sample Type";
                if ModProcLine_LT."Kind of receiver" = ModProcLine_LT."Kind of receiver"::Vendor then begin
                    ModProcLine_LT.Receiver := Item_LT."Vendor No.";
                    if ModProcLine_LT.Receiver <> '' then
                        if Vend_LT.Get(ModProcLine_LT.Receiver) then
                            ModProcLine_LT."Receiver Name" := Vend_LT.Name;
                end;
                ModProcLine_LT.Insert();
            until ModProcTemplLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ReCalcProcessChainPlanned(var ModProcLine_PT: Record "BET FN Model Procedure Line"; FirstCall_P: Boolean)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        DateFormula_L: DateFormula;
        TempTx_L: Text[30];
    begin
        //ML FD 20.04.12
        //"Datum geplant" --> Bottom-Up (ACHTUNG: REKURSIV!!!!!)
        if FirstCall_P then begin
            Clear(CalledByLineNo_G);
            CalledByLineNo_G := ModProcLine_PT."Line No.";
        end;

        ModProcLine_LT.Reset();
        ModProcLine_LT.SetCurrentKey("Item No.", "Process Chain No.", Dependency);
        ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
        ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
        ModProcLine_LT.SetRange(Dependency, ModProcLine_PT."Task Code");
        if ModProcLine_LT.FindSet(true, false) then
            repeat
                if ModProcLine_LT."Confirmed Date" = 0D then begin
                    TempTx_L := Format(ModProcLine_LT.Duration);
                    if CopyStr(TempTx_L, 1, 1) = '-' then
                        TempTx_L := CopyStr(TempTx_L, 2, StrLen(TempTx_L) - 1)
                    else
                        TempTx_L := '-' + TempTx_L;

                    Evaluate(DateFormula_L, TempTx_L);
                    if ModProcLine_PT."Start Date" <> 0D then
                        ModProcLine_LT."Start Date" := CalcDate(DateFormula_L, ModProcLine_PT."Start Date")
                    else
                        ModProcLine_LT."Start Date" := 0D;
                    ModProcLine_LT."Due Date" := ModProcLine_LT."Start Date";
                    ModProcLine_LT.Modify();

                    ReCalcProcessChainPlanned(ModProcLine_LT, false); //rekursiver Aufruf für übergeordnete Aufgaben
                end;
            until ModProcLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalcProcessChainPlanned(var ModProcLine_PT: Record "BET FN Model Procedure Line"; FirstCall_P: Boolean)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        //ML FD 20.04.12
        //"Geplantes Datum" --> Top-Down (ACHTUNG: REKURSIV!!!!!)
        if not ModProcLine_PT."Affects Ending Date" then begin
            ModProcLine_PT."Due Date" := ModProcLine_PT."Start Date";
            ModProcLine_PT.Modify();
            exit;
        end;

        if FirstCall_P then begin
            Clear(CalledByLineNo_G);
            CalledByLineNo_G := ModProcLine_PT."Line No.";
            ModProcLine_PT."Due Date" := ModProcLine_PT."Start Date";
            ModProcLine_PT.Modify();

            //Letzte Zeile holen:
            Clear(LastLineNo_G);
            ModProcLine_LT.Reset();
            ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
            ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
            if ModProcLine_LT.FindLast() then
                LastLineNo_G := ModProcLine_LT."Line No.";
        end;

        ModProcLine_LT.Reset();
        ModProcLine_LT.SetCurrentKey("Item No.", "Process Chain No.", Dependency);
        ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
        ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
        ModProcLine_LT.SetRange("Task Code", ModProcLine_PT.Dependency);
        if ModProcLine_LT.FindSet(true, false) then
            repeat
                if ModProcLine_PT."Start Date" <> 0D then
                    ModProcLine_LT.Validate("Start Date", CalcDate(ModProcLine_PT.Duration, ModProcLine_PT."Start Date"))
                else
                    ModProcLine_LT.Validate("Start Date", 0D);
                ModProcLine_LT.Modify();

                CalcProcessChainPlanned(ModProcLine_LT, false); //rekursiver Aufruf für untergeordnete Aufgaben
            until ModProcLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ReCalcProcessChainDue(var ModProcLine_PT: Record "BET FN Model Procedure Line")
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        DateFormula_L: DateFormula;
        TempTx_L: Text[30];
    begin
        //ML FD 20.04.12
        //Fälligkeitsdatum --> Bottom-Up (ACHTUNG: REKURSIV!!!!!)
        ModProcLine_LT.Reset();
        ModProcLine_LT.SetCurrentKey("Item No.", "Process Chain No.", Dependency);
        ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
        ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
        ModProcLine_LT.SetFilter("Line No.", '>=%1', CalledByLineNo_G);
        ModProcLine_LT.SetRange(Dependency, ModProcLine_PT."Task Code");
        if ModProcLine_LT.FindSet(true, false) then
            repeat
                TempTx_L := Format(ModProcLine_LT.Duration);
                if CopyStr(TempTx_L, 1, 1) = '-' then
                    TempTx_L := CopyStr(TempTx_L, 2, StrLen(TempTx_L) - 1)
                else
                    TempTx_L := '-' + TempTx_L;

                Evaluate(DateFormula_L, TempTx_L);
                if ModProcLine_PT."Due Date" <> 0D then
                    ModProcLine_LT.Validate("Due Date", CalcDate(DateFormula_L, ModProcLine_PT."Due Date"))
                else
                    ModProcLine_LT.Validate("Due Date", 0D);
                ModProcLine_LT.Modify();

                ReCalcProcessChainDue(ModProcLine_LT); //rekursiver Aufruf für übergeordnete Aufgaben
            until ModProcLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalcProcessChainDue(var ModProcLine_PT: Record "BET FN Model Procedure Line"; FirstCall_P: Boolean)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        //ML FD 20.04.12
        //"Fälligkeitsdatum" --> Top-Down (ACHTUNG: REKURSIV!!!!!)
        if not ModProcLine_PT."Affects Ending Date" then begin
            ModProcLine_PT."Due Date" := ModProcLine_PT."Confirmed Date";
            ModProcLine_PT.Modify();
            exit;
        end;

        case ModProcLine_PT."Calculation Condition" of
            1: //Nur wenn Überschreitung
                if (ModProcLine_PT."Due Date" > ModProcLine_PT."Confirmed Date") and
                    (ModProcLine_PT."Confirmed Date" <> 0D)
                then begin
                    ModProcLine_PT."Due Date" := ModProcLine_PT."Confirmed Date";
                    ModProcLine_PT.Modify();
                    exit;
                end;
            2: //Nur wenn Unterschreitung
                if (ModProcLine_PT."Due Date" < ModProcLine_PT."Confirmed Date") and
                    (ModProcLine_PT."Confirmed Date" <> 0D)
                then begin
                    // LW ModProcLine_PT."Due Date" := ModProcLine_PT."Confirmed Date";
                    ModProcLine_PT.Modify();
                    exit;
                end;
        end;

        if FirstCall_P then begin
            Clear(CalledByLineNo_G);
            CalledByLineNo_G := ModProcLine_PT."Line No.";
            ModProcLine_PT.Validate("Due Date", ModProcLine_PT."Confirmed Date");
            ModProcLine_PT.Modify();

            //Letzte Zeile holen:
            Clear(LastLineNo_G);
            ModProcLine_LT.Reset();
            ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
            ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
            if ModProcLine_LT.FindLast() then
                LastLineNo_G := ModProcLine_LT."Line No.";
        end;

        ModProcLine_LT.Reset();
        ModProcLine_LT.SetCurrentKey("Item No.", "Process Chain No.", Dependency);
        ModProcLine_LT.SetRange("Item No.", ModProcLine_PT."Item No.");
        ModProcLine_LT.SetRange("Process Chain No.", ModProcLine_PT."Process Chain No.");
        ModProcLine_LT.SetRange("Task Code", ModProcLine_PT.Dependency);
        if ModProcLine_LT.FindSet(true, false) then
            repeat
                if ModProcLine_PT."Due Date" <> 0D then
                    ModProcLine_LT.Validate("Due Date", CalcDate(ModProcLine_PT.Duration, ModProcLine_PT."Due Date"))
                else
                    ModProcLine_LT.Validate("Due Date", 0D);
                ModProcLine_LT.Modify();

                CalcProcessChainDue(ModProcLine_LT, false); //rekursiver Aufruf für untergeordnete Aufgaben
            until ModProcLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetSkipStatusCheck()
    begin
        //ML FD 20.04.12
        SkipStatusCheck_G := true;
    end;

    [Scope('OnPrem')]
    procedure SetCalledByRelease()
    begin
        //ML FD 20.04.12
        CalledByRelease_G := true;
    end;

    [Scope('OnPrem')]
    procedure CheckOrderStatus(ProcLine_PT: Record "BET FN Model Procedure Line")
    // var
    //     PurchHeader_LT: Record "Purchase Header";
    //     Text001_L: Label 'Sie können den Auftragsstatus von Order %1 nicht ändern, da sie bereits im Status "%2" ist.';
    //     Text002_L: Label 'Keine Änderungen der Lieferkette zulässig.\\Der Auftrag %1 ist bereits im Status "%2".';
    begin
        //ML FD 20.04.12
        /*
        PurchHeader_LT.LOCKTABLE;
        IF PurchHeader_LT.Get("Document Type","Document No.") then begin
          IF OrderStatus_LT.Get(PurchHeader_LT."Order Status (Variable)") then begin
            IF OrderStatus_LT."Arrived Status" OR
               OrderStatus_LT."Canceled Status" OR
               OrderStatus_LT."Finished Status" OR
               OrderStatus_LT."Posted Status"
             then begin
               IF (ProcLine_PT."Linked To var. Order Status" <> '') then begin
                 IF (ProcLine_PT."Linked To var. Order Status" <> PurchHeader_LT."Order Status (Variable)") THEN
                   Error(Text001_L,PurchHeader_LT."No.",OrderStatus_LT.Description);
               END ELSE
                 Error(Text002_L,PurchHeader_LT."No.",OrderStatus_LT.Description);
             end;
          end;
        end;
        */

    end;

    [Scope('OnPrem')]
    procedure SetOrderStatus(var ProcLine_PT: Record "BET FN Model Procedure Line")
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        PurchHeader_LT: Record "Purchase Header";
    begin
        //ML FD 20.04.12
        if ProcLine_PT."Confirmed Date" <> 0D then begin
            PurchHeader_LT.LockTable();
            if PurchHeader_LT.Get(ProcLine_PT."Document Type", ProcLine_PT."Document No.") then
                UpdatePurchOrderDates(PurchHeader_LT."No.");  //Datum auf Order übertragen
                                                              /*
                                                              IF ProcLine_PT."Linked To var. Order Status" <> '' then begin
                                                                IF ProcLine_PT."Linked To var. Order Status" <> PurchHeader_LT."Order Status (Variable)" then begin
                                                                  PurchHeader_LT.LOCKTABLE;
                                                                  PurchHeader_LT.Find();
                                                                  PurchHeader_LT.Validate("Order Status (Variable)",ProcLine_PT."Linked To var. Order Status");
                                                                  PurchHeader_LT.Modify();
                                                                end;
                                                              end;
                                                              */
        end else begin
            ModProcLine_LT.Reset();
            ModProcLine_LT.SetRange("Item No.", ProcLine_PT."Item No.");
            ModProcLine_LT.SetRange("Process Chain No.", ProcLine_PT."Process Chain No.");
            ModProcLine_LT.SetFilter("Line No.", '<>%1', ProcLine_PT."Line No.");
            ModProcLine_LT.SetRange("Document Type", ProcLine_PT."Document Type");
            ModProcLine_LT.SetRange("Document No.", ProcLine_PT."Document No.");
            ModProcLine_LT.SetFilter("Linked To var. Order Status", '<>%1', '');
            ModProcLine_LT.SetFilter("Confirmed Date", '<>%1', 0D);
            if ModProcLine_LT.FindLast() then begin
                PurchHeader_LT.LockTable();
                if PurchHeader_LT.Get(ModProcLine_LT."Document Type", ModProcLine_LT."Document No.") then
                    UpdatePurchOrderDates(PurchHeader_LT."No.");  //Datum auf Order übertragen
                                                                  /*
                                                                  IF ModProcLine_LT."Linked To var. Order Status" <> PurchHeader_LT."Order Status (Variable)" then begin
                                                                    PurchHeader_LT.LOCKTABLE;
                                                                    PurchHeader_LT.Find();
                                                                    PurchHeader_LT.Validate("Order Status (Variable)",ModProcLine_LT."Linked To var. Order Status");
                                                                    PurchHeader_LT.Modify();
                                                                  end;
                                                                  */
            end else begin
                PurchHeader_LT.LockTable();
                if PurchHeader_LT.Get(ProcLine_PT."Document Type", ProcLine_PT."Document No.") then
                    UpdatePurchOrderDates(PurchHeader_LT."No.");  //Datum auf Order übertragen
                                                                  /*
                                                                  PurchHeader_LT.LOCKTABLE;
                                                                  PurchHeader_LT.Find();
                                                                  PurchHeader_LT.Validate("Order Status (Variable)",'');
                                                                  PurchHeader_LT.Modify();
                                                                  */
            end;
        end;

    end;

    [Scope('OnPrem')]
    procedure SetOrderStatus_AssistEdit(var ProcLine_PT: Record "BET FN Model Procedure Line")
    // var
    //     ProcessChainHeader_LT: Record "Process Chain Header";
    //     PurchHead_LT: Record "Purchase Header";
    begin
        //ML FD 20.04.12
        /*
        ProcessChainHeader_LT.Get(ProcLine_PT."Process Chain No.");
        PurchHead_LT.Get(PurchHead_LT."Document Type"::Order,ProcessChainHeader_LT."Assigned Order No.");
        PurchHead_LT.Validate("Order Status (Variable)",ProcLine_PT."Linked To var. Order Status");
        PurchHead_LT.Modify();
        */

    end;

    [Scope('OnPrem')]
    procedure UpdatePurchOrderDates(OrderNo_P: Code[20])
    var
        PurchHeader_LT: Record "Purchase Header";
        ProcLine_LT: Record "BET FN Model Procedure Line";
        ReleasePurchDoc_LC: Codeunit "Release Purchase Document";
        NewOrderDate_L: Date;
        NewShippingDate_L: Date;
        NewExDate_L: Date;
        NewExpRcptDate_L: Date;
        Reopen_L: Boolean;
        UpdateShippingDateQst: Label 'Do you want to update the Shipping Date (ETD) in the assigned Order %1?', Comment = '%1';
    begin
        //ML FD 20.04.12
        //Aktualisiere Kopf
        PurchHeader_LT.LockTable();
        if not PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_P) then
            exit;

        Reopen_L := PurchHeader_LT.Status = PurchHeader_LT.Status::Released;

        Clear(NewOrderDate_L);    //Bestelldatum
        Clear(NewExDate_L);       //Datum Ex Works
        Clear(NewShippingDate_L); //Verschiffungsdatum
        Clear(NewExpRcptDate_L);  //Erwartetes Wareneingangsdatum

        ProcLine_LT.LockTable();
        ProcLine_LT.Reset();
        ProcLine_LT.SetCurrentKey("Item No.", "Document No.", "Document Type");
        //IF PurchHeader_LT."Item No." <> '' THEN
        //  ProcLine_LT.SetRange("Item No.",PurchHeader_LT."Item No."); //ML FD 30.01.13 //ML FD 23.11.12 //PurchHeader_LT
        ProcLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        ProcLine_LT.SetRange("Table ID", Database::"Purchase Header");
        ProcLine_LT.SetRange("Field ID", PurchHeader_LT.FieldNo("Order Date"));
        if ProcLine_LT.FindFirst() then
            if (ProcLine_LT."Due Date" <> PurchHeader_LT."Order Date") and
               (ProcLine_LT."Due Date" <> 0D) and
               (ProcLine_LT."Confirmed Date" = ProcLine_LT."Due Date")
            then
                NewOrderDate_L := ProcLine_LT."Due Date";

        ProcLine_LT.SetRange("Field ID", PurchHeader_LT.FieldNo("BET FN Shipment Date Ex Work"));
        if ProcLine_LT.FindFirst() then
            if (ProcLine_LT."Due Date" <> PurchHeader_LT."BET FN Shipment Date Ex Work") and
               (ProcLine_LT."Due Date" <> 0D)
            then
                NewExDate_L := ProcLine_LT."Due Date"
            else
                if (ProcLine_LT."Start Date" <> 0D) and
                   (ProcLine_LT."Due Date" = 0D) and
                   (PurchHeader_LT."BET FN Shipment Date Ex Work" = 0D)
                then
                    NewExDate_L := ProcLine_LT."Start Date";

        ProcLine_LT.SetRange("Field ID", PurchHeader_LT.FieldNo("BET FN Shipping Date ETD"));
        if ProcLine_LT.FindFirst() then
            if (ProcLine_LT."Due Date" <> PurchHeader_LT."BET FN Shipping Date ETD") and
               (ProcLine_LT."Due Date" <> 0D)
            then
                NewShippingDate_L := ProcLine_LT."Due Date"
            else
                if (ProcLine_LT."Start Date" <> 0D) and
                   (ProcLine_LT."Due Date" = 0D) and
                   (PurchHeader_LT."BET FN Shipping Date ETD" = 0D)
                then
                    NewShippingDate_L := ProcLine_LT."Start Date";

        ProcLine_LT.SetRange("Field ID", PurchHeader_LT.FieldNo("Expected Receipt Date"));
        if ProcLine_LT.FindFirst() then
            if (ProcLine_LT."Due Date" <> PurchHeader_LT."Expected Receipt Date") and
               (ProcLine_LT."Due Date" <> 0D)
            then
                NewExpRcptDate_L := ProcLine_LT."Due Date"
            else
                if (ProcLine_LT."Start Date" <> 0D) and
                   (ProcLine_LT."Due Date" = 0D) and
                   (PurchHeader_LT."Expected Receipt Date" = 0D)
                then
                    NewExpRcptDate_L := ProcLine_LT."Start Date";

        //Schreibe neue Werte auf Kopf
        if (NewOrderDate_L <> 0D) or
           (NewExDate_L <> 0D) or
           (NewShippingDate_L <> 0D) or
           (NewExpRcptDate_L <> 0D)
        then begin
            if Reopen_L then
                ReleasePurchDoc_LC.Reopen(PurchHeader_LT);

            PurchHeader_LT.SetHideValidationDialog(true); //ML FD 06.08.12

            if NewOrderDate_L <> 0D then
                PurchHeader_LT.Validate("Order Date", NewOrderDate_L);

            if NewExDate_L <> 0D then
                PurchHeader_LT.Validate("BET FN Shipment Date Ex Work", NewExDate_L);

            //ML THK 25.03.13...
            //IF (NewShippingDate_L <> 0D) THEN
            //  PurchHeader_LT.Validate("Shipping Date (ETD)",NewShippingDate_L);
            if (NewShippingDate_L <> 0D) then
                if (NewShippingDate_L <> PurchHeader_LT."BET FN Shipping Date ETD") then
                    if Confirm(UpdateShippingDateQst, false, PurchHeader_LT."No.") then
                        PurchHeader_LT.Validate("BET FN Shipping Date ETD", NewShippingDate_L)
                    else
                        Error('');
            //...ML THK 25.03.13

            if NewExpRcptDate_L <> 0D then
                PurchHeader_LT.Validate("Expected Receipt Date", NewExpRcptDate_L);

            PurchHeader_LT.Modify();

            PurchHeader_LT.SetHideValidationDialog(false); //ML FD 06.08.12
                                                           /*
                                                           //ML FD 25.11.12...
                                                           AdvicedOrders_LT.Reset();
                                                           AdvicedOrders_LT.SetRange("Document Type",PurchHeader_LT."Document Type");
                                                           AdvicedOrders_LT.SetRange("No.",PurchHeader_LT."No.");
                                                           IF AdvicedOrders_LT.FindSet(true,false) then begin
                                                             AdvicedOrders_LT."Expected Receipt Date (Order)" := PurchHeader_LT."Expected Receipt Date";
                                                             AdvicedOrders_LT."Shipping Date (ETD)" := PurchHeader_LT."Shipping Date (ETD)";
                                                             AdvicedOrders_LT.Modify();
                                                           end;
                                                           //...ML FD 25.11.12
                                                           */
            if Reopen_L then
                ReleasePurchDoc_LC.Run(PurchHeader_LT);
        end;

    end;

    [Scope('OnPrem')]
    procedure UpdateProcessChain(OrderNo_P: Code[20]; Date_P: Date)
    var
        // ProcLine_LT: Record "Model Procedure Line";
        PurchHeader_LT: Record "Purchase Header";
    // PurchLine_LT: Record "Purchase Line";
    // ReleasePurchDoc_L: Codeunit "Release Purchase Document";
    // Reopen_L: Boolean;
    // NewOrderDate_L: Date;
    // NewExDate_L: Date;
    // NewExpRcptDate_L: Date;
    begin
        //ML FD 20.04.12
        PurchHeader_LT.LockTable();
        if (OrderNo_P = '') or (Date_P = 0D) or
           (not PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_P))
        then
            exit;
        /*
        IF (NOT OrderStatus_LT.Get(OrderStatus_PT.Code)) OR
          (PurchHeader_LT."Order Status (Variable)" <> OrderStatus_LT.Code)
        then begin
          if not SkipConfirmation_G THEN //ML FD 25.11.12
            exit;
        end;
        
        //Aktualisiere Lieferkette
        ProcLine_LT.Reset();
        ProcLine_LT.SetCurrentKey("Item No.","Document No.","Document Type");
        //IF PurchHeader_LT."Item No." <> '' THEN
        //  ProcLine_LT.SetRange("Item No.",PurchHeader_LT."Item No.")
        //ELSE BEGIN
          PurchLine_LT.Reset();
          PurchLine_LT.SetRange("Document Type",PurchHeader_LT."Document Type");
          PurchLine_LT.SetRange("Document No.",PurchHeader_LT."No.");
          PurchLine_LT.SetRange(Type,PurchLine_LT.Type::Item);
          if not PurchLine_LT.FindFirst() THEN
            exit;
          ProcLine_LT.SetRange("Item No.",PurchLine_LT."No.");
        end;
        ProcLine_LT.SetRange("Document No.",PurchHeader_LT."No.");
        ProcLine_LT.SetRange("Document Type",PurchHeader_LT."Document Type");
        if not ProcLine_LT.IsEmpty() then begin
          CASE TRUE OF
            OrderStatus_LT."Placed Status",
            OrderStatus_LT."Shipped Status",
            OrderStatus_LT."Arrived Status":
              BEGIN
                ProcLine_LT.SetRange("Linked To var. Order Status",OrderStatus_LT.Code);
                IF OrderStatus_LT."Placed Status" then begin
                  ProcLine_LT.SetRange("Table ID",Database::"Purchase Header");
                  ProcLine_LT.SetRange("Field ID",PurchHeader_LT.FieldNo("Order Date"));
                end;
                IF OrderStatus_LT."Shipped Status" then begin
                  ProcLine_LT.SetRange("Table ID",Database::"Purchase Header");
                  ProcLine_LT.SetRange("Field ID",PurchHeader_LT.FieldNo("Shipping Date (ETD)"));
                end;
              end;
            OrderStatus_LT."Adviced Status":
              BEGIN
                OrderStatus2_LT.Reset();
                OrderStatus2_LT.SetRange("Arrived Status",TRUE);
                OrderStatus2_LT.FindFirst();
        
                ProcLine_LT.SetRange("Linked To var. Order Status",OrderStatus2_LT.Code);
              end;
            ELSE
              exit; //Wenn kein automatisch zu setzender Status gefunden
          end;
        
          ProcLine_LT.SetSkipStatusCheck();
        
          IF CalledByRelease_G THEN
            ProcLine_LT.SetCalledByRelease();
        
          IF ProcLine_LT.FindSet(true,false) then begin
            ProcLine_LT.Validate("Confirmed Date",Date_P);
            IF OrderStatus_LT."Adviced Status"
               OR SkipConfirmation_G //ML FD 25.11.12
            THEN
              ProcLine_LT."Confirmed Date" := 0D
            ELSE
              ProcLine_LT.Status := ProcLine_LT.Status::Finished;
            ProcLine_LT.Modify();
          END ELSE
            exit;
        end;
        */
        UpdatePurchOrderDates(OrderNo_P);

    end;

    [Scope('OnPrem')]
    procedure UpdateProcessChainByField(TableNo_P: Integer; FieldNo_P: Integer; OrderNo_P: Code[20]; Date_P: Date)
    var
        ProcLine_LT: Record "BET FN Model Procedure Line";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
    begin
        //ML FD 04.06.12
        PurchHeader_LT.LockTable();
        if (OrderNo_P = '') or (Date_P = 0D) or
           (not PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_P))
        then
            exit;

        if (TableNo_P = 0) or (FieldNo_P = 0) then
            exit;

        //Aktualisiere Lieferkette
        ProcLine_LT.Reset();
        ProcLine_LT.SetCurrentKey("Item No.", "Document No.", "Document Type");
        //IF PurchHeader_LT."Item No." <> '' THEN
        //  ProcLine_LT.SetRange("Item No.",PurchHeader_LT."Item No.")
        //ELSE BEGIN
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        if not PurchLine_LT.FindFirst() then
            exit;
        ProcLine_LT.SetRange("Item No.", PurchLine_LT."No.");
        //end;
        ProcLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        ProcLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        if not ProcLine_LT.IsEmpty() then begin
            ProcLine_LT.SetRange("Table ID", TableNo_P);
            ProcLine_LT.SetRange("Field ID", FieldNo_P);

            ProcLine_LT.SetSkipStatusCheck();

            if CalledByRelease_G then
                ProcLine_LT.SetCalledByRelease();

            if ProcLine_LT.FindSet(true, false) then begin
                ProcLine_LT.Validate("Confirmed Date", Date_P);
                if (TableNo_P = Database::"Purchase Header") and
                   (FieldNo_P = PurchHeader_LT.FieldNo("BET FN Shipping Date ETD"))
                then
                    ProcLine_LT."Confirmed Date" := 0D
                else
                    ProcLine_LT.Status := ProcLine_LT.Status::Finished;
                ProcLine_LT.Modify();
            end else
                exit;
        end;

        UpdatePurchOrderDates(OrderNo_P);
    end;

    [Scope('OnPrem')]
    procedure SetSkipConfirmation(Set_P: Boolean)
    begin
        //ML FD 25.11.12
        SkipConfirmation_G := Set_P;
    end;
}

