/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079252 "BET FN Price Mgt Line"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 18.12.15 Erfassung auf Farbebene
    // BEDAV FD 31.01.17 Ticket #788 "Item No. 2"
    // beterna TK 14.09.2017 #1003 Default Customer Price Group -> Customer Price Group
    // beterna MTH 15.02.17 #1086 Keine Änderung, wenn Detailzeilen existieren
    // beterna USC 01.03.2018 #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Price Management Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No.";
        Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Price Mgt Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Prepared; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepared';
        }
        field(4; "Preparing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Preparing Date';
        }
        field(7; Modified; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Modified';
        }
        field(11; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                PriceManagement_LT: Record "BET FN Price Mgt Header";
                PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                Item_LT: Record Item;
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
                ItemAlreadyExistsErr: Label 'The Item %1 does already exist in this document.', Comment = '%1';
            begin
                TestField("Perform Reduction", false);   //beterna MTH 15.02.17

                // früher OnInsert:
                GetFashionSetup();
                Prepared := true;
                "Preparing Date" := WorkDate();

                InitHeaderDefaults();
                // .. früher OnInsert

                if "Item No." <> xRec."Item No." then begin
                    Validate("Colour Code", '');   //beterna MTH 15.02.17
                    Modified := true;
                end;

                if Item_LT.Get("Item No.") then begin
                    "Item No. 2" := Item_LT."No. 2"; // BEDAV FD 31.01.17
                    Brand := Item_LT."BET FN Brand";
                    "Item Category Code" := Item_LT."Item Category Code";
                    Description := Item_LT.Description;
                end;

                Clear(PriceManagementMgt_LC);
                "Variant Prices Exist" := PriceManagementMgt_LC.CheckVariantPrices(Rec);

                // früher OnInsert:
                PriceManagementLine_LT.Reset();
                PriceManagementLine_LT.SetRange("Document No.", "Document No.");
                PriceManagementLine_LT.SetRange("Item No.", "Item No.");
                if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then //BEDAV FD 18.12.15
                    PriceManagementLine_LT.SetRange("Colour Code", "Colour Code");                                              //BEDAV FD 18.12.15
                if not PriceManagementLine_LT.IsEmpty() then
                    Error(ItemAlreadyExistsErr, "Item No.");

                // Clear(PriceManagementMgt_LC);
                // "Variant Prices Exist" := PriceManagementMgt_LC.CheckVariantPrices(Rec);
                // .. früher OnInsert
            end;
        }
        field(12; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(14; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if "Item Category Code" <> xRec."Item Category Code" then
                    Modified := true;
            end;
        }
        field(30; "Reduction Method"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Method';
            Description = 'BEDAV CZ 31.05.13 Optionswert Reduction Amount entfernt';
            OptionCaption = 'New Gross Sales Price,Reduction %';
            OptionMembers = "New Gross Sales Price","Reduction %";

            trigger OnValidate()
            var
                PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
            begin
                if "Reduction Method" = "Reduction Method"::"Reduction %" then
                    "Use Rounded Prices Table" := true
                else  // USC 07.11.13
                    "Use Rounded Prices Table" := false;  // USC 07.11.13

                PriceMgtDetailLine_LT.Reset();
                PriceMgtDetailLine_LT.SetRange("Document No.", "Document No.");
                PriceMgtDetailLine_LT.SetRange("Line No.", "Line No.");
                if not PriceMgtDetailLine_LT.IsEmpty() then begin
                    PriceMgtDetailLine_LT.ModifyAll("Reduction Method", "Reduction Method");
                    if "Reduction Method" = "Reduction Method"::"Reduction %" then
                        PriceMgtDetailLine_LT.ModifyAll("Use Rounded Prices Table", true)
                    else
                        PriceMgtDetailLine_LT.ModifyAll("Use Rounded Prices Table", false);
                end;
            end;
        }
        field(31; Value; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Value';

            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                Clear(PriceManagementMgt_LC);

                if (Value <> 0) and
                   not "Perform Reduction"
                then
                    if ("Reduction Method" = "Reduction Method"::"New Gross Sales Price")
                      or ("Reduction Method" = "Reduction Method"::"Reduction %")  // USC 13.11.13
                    then
                        Validate("Perform Reduction", true);

                if (Value = 0) and
                   "Perform Reduction"
                then
                    Validate("Perform Reduction", false);

                PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo(Value));
            end;
        }
        field(32; "Change Gross Sales Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Gross Sales Prices';
            InitValue = true;
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Sales Price Table';
            InitValue = true;
        }
        field(34; "Change Item Cards"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Item Cards';
            InitValue = true;

            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo("Change Item Cards"));
            end;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Change Label Prices';
            InitValue = true;
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Label Price (LCY)';

            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo("New Label Price (LCY)"));
            end;
        }
        field(37; "Use Rounded Prices Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Rounded Prices Table';

            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                Clear(PriceManagementMgt_LC);
                if "Use Rounded Prices Table" <> xRec."Use Rounded Prices Table" then begin
                    PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo("Use Rounded Prices Table"));
                    Validate(Value);
                end;
            end;
        }
        field(42; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour (Filter)';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                // BEDAV USC 15.10.15
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetFilter("Item No.", "Item No.");
                if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                    Validate("Colour Code", DelChr("Colour Code" + '|' + ColoursAssigned_LT."Colour Code", '<', '|'));
            end;

            trigger OnValidate()
            begin
                TestField("Perform Reduction", false);   //beterna MTH 15.02.17

                if "Colour Code" <> xRec."Colour Code" then
                    Modified := true;
            end;
        }
        field(50; "Expected Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Expected Quantity" WHERE("Document No." = FIELD("Document No."),
                                                                                        "Line No." = FIELD("Line No.")));
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Exp. Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                 "Line No." = FIELD("Line No.")));
            Caption = 'Exp. Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Exp. New Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                     "Line No." = FIELD("Line No.")));
            Caption = 'Exp. New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Exp. Reduction Amount" WHERE("Document No." = FIELD("Document No."),
                                                                                            "Line No." = FIELD("Line No.")));
            Caption = 'Exp. Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                            "Line No." = FIELD("Line No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61; Quantity; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line".Quantity WHERE("Document No." = FIELD("Document No."),
                                                                             "Line No." = FIELD("Line No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."New Inventory Sales Value" WHERE("Document No." = FIELD("Document No."),
                                                                                                "Line No." = FIELD("Line No.")));
            Caption = 'New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Price Mgt Detail Line"."Reduction Amount" WHERE("Document No." = FIELD("Document No."),
                                                                                       "Line No." = FIELD("Line No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(65; "Perform Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Perform Reduction';

            trigger OnValidate()
            var
                Item_LT: Record Item;
                PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
                Notification_L: Notification;
                ItemAlreadyRecordedMsg: Label 'Item %1 is already recorded in Price Management %2.', Comment = '%1 %2';
            begin
                //BEDAV FD 18.12.15...
                GetFashionSetup();
                if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then
                    TestField("Colour Code");
                //...BEDAV FD 18.12.15

                // GW USC 13.11.13...
                if "Perform Reduction" then begin
                    PriceMgtDetailLine_LT.Reset();
                    PriceMgtDetailLine_LT.SetCurrentKey("Item No.", "Variant Code");
                    PriceMgtDetailLine_LT.SetRange("Item No.", "Item No.");
                    if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then //BEDAV FD 18.12.15
                        PriceMgtDetailLine_LT.SetRange("Colour Code", "Colour Code");                                               //BEDAV FD 18.12.15
                    if PriceMgtDetailLine_LT.FindFirst() then begin
                        Notification_L.Message := StrSubstNo(ItemAlreadyRecordedMsg, "Item No.", PriceMgtDetailLine_LT."Document No.");
                        Notification_L.Scope := NotificationScope::LocalScope;
                        Notification_L.Send();
                        "Perform Reduction" := false;
                        exit;
                    end;
                end;
                // ...GW USC 13.11.13

                Clear(PriceManagementMgt_LC);
                if "Perform Reduction" then begin
                    if "Perform Reduction" <> xRec."Perform Reduction" then begin
                        Item_LT.Get("Item No.");
                        if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then //BEDAV FD 18.12.15
                            Item_LT.SetRange("BET FN Colour Filter", "Colour Code");                                                            //BEDAV FD 18.12.15
                        PriceManagementMgt_LC.InsertDetailLines(Rec, Item_LT);
                    end;
                end else
                    PriceManagementMgt_LC.DeleteDetailLines(Rec);
            end;
        }
        field(66; "Last Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Reduction Date';
            Editable = false;
        }
        field(67; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Date';
            Editable = false;

            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo("Reduction Date"));
            end;
        }
        field(68; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(69; "Vendor Item No."; Text[50])
        {

            CalcFormula = Lookup(Item."Vendor Item No." WHERE("No." = FIELD("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            Description = 'beterna TK 14.09.2017 Default Customer Price Group -> Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(71; "Variant Prices Exist"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Prices Exist';
        }
        field(72; "All Variants Included"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'All Variants Included';
        }
        field(73; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Curr. Gross Sales Price (LCY)';
        }
        field(80; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'BEDAV FD 31.01.17';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // BEDAV FD 31.01.17...
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No.", Item_LT."No.");
                // ...BEDAV FD 31.01.17
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // BEDAV FD 31.01.17...
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...BEDAV FD 31.01.17
            end;
        }
        field(5407705; "Rounded Price Code"; Code[10])
        {
            Caption = 'Rounded Price Code';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Rounded Prices Header".Code;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item Category Code", Brand, "Item No.", "Colour Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Item No.", "Colour Code")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Item Category Code")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
    begin
        PriceManagementMgt_LC.DeleteDetailLines(Rec);
    end;

    trigger OnInsert()
    var
        PriceManagement_LT: Record "BET FN Price Mgt Header";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
        ItemAlreadyExistsErr: Label 'The Item %1 does already exist in this document.', Comment = '%1';
    begin
        // analog anderer Belegzeilen bei Validierung der Nr.
        // GetFashionSetup();
        // Prepared := true;
        // "Preparing Date" := WorkDate();

        // InitHeaderDefaults();

        // PriceManagementLine_LT.Reset();
        // PriceManagementLine_LT.SetRange("Document No.", "Document No.");
        // PriceManagementLine_LT.SetRange("Item No.", "Item No.");
        // if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then //BEDAV FD 18.12.15
        //     PriceManagementLine_LT.SetRange("Colour Code", "Colour Code");                                              //BEDAV FD 18.12.15
        // if not PriceManagementLine_LT.IsEmpty() then
        //     Error(ItemAlreadyExistsErr, "Item No.");

        // Clear(PriceManagementMgt_LC);
        // "Variant Prices Exist" := PriceManagementMgt_LC.CheckVariantPrices(Rec);
    end;

    trigger OnModify()
    var
        PriceManagement_LT: Record "BET FN Price Mgt Header";
    begin
        if PriceManagement_LT.Get("Document No.") then
            PriceManagement_LT.TestField(Status, PriceManagement_LT.Status::Open);

        Modified := false;
        Prepared := true;
        "Preparing Date" := WorkDate();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashionSetup: Record "BET FN Fashion Setup";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        GotFashionSetup: Boolean;

    local procedure GetFashionSetup()
    begin
        if not GotFashionSetup then begin
            FashionSetup.Get();
            GotFashionSetup := true;
        end;
    end;

    local procedure GetHeader()
    var
        myInt: Integer;
    begin
        TestField("Document No.");
        If "Document No." <> BETFNPriceMgtHeader."No." then
            BETFNPriceMgtHeader.Get("Document No.");
    end;

    local procedure InitHeaderDefaults()
    begin
        GetHeader();
        "Reduction Date" := BETFNPriceMgtHeader."Reduction Date";
        "Use Rounded Prices Table" := BETFNPriceMgtHeader."Use Rounded Prices";
        "Customer Price Group" := BETFNPriceMgtHeader."Customer Price Group";
        "Rounded Price Code" := BETFNPriceMgtHeader."Rounded Price Code";
    end;
}

