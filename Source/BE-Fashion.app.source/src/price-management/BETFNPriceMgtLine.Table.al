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
            Caption = 'Document No.';
            TableRelation = "BET FN Price Mgt Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Prepared; Boolean)
        {
            Caption = 'Prepared';
        }
        field(4; "Preparing Date"; Date)
        {
            Caption = 'Preparing Date';
        }
        field(7; Modified; Boolean)
        {
            Caption = 'Modified';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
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
                PriceManagementLine_LT.SetFilter("Line No.", '<>%1', "Line No.");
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
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(14; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Item Category Code.';
            trigger OnValidate()
            begin
                if "Item Category Code" <> xRec."Item Category Code" then
                    Modified := true;
            end;
        }
        field(30; "Reduction Method"; Option)
        {
            Caption = 'Reduction Method';
            Description = 'BEDAV CZ 31.05.13 Optionswert Reduction Amount entfernt';
            OptionCaption = 'New Gross Sales Price,Reduction %';
            OptionMembers = "New Gross Sales Price","Reduction %";
            ToolTip = 'Specifies the Reduction Method.';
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
            Caption = 'Value';
            ToolTip = 'Specifies the Value.';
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
            Caption = 'Change Gross Sales Prices';
            InitValue = true;
            ToolTip = 'Specifies if the Gross Sales Prices will be changed.';
        }
        field(33; "Change Sales Price Table"; Boolean)
        {
            Caption = 'Change Sales Price Table';
            InitValue = true;
            ToolTip = 'Specifies if the sales price in the sales price table will be changed.';
        }
        field(34; "Change Item Cards"; Boolean)
        {
            Caption = 'Change Item Cards';
            InitValue = true;
            ToolTip = 'Specifies if the sales price on the item will be changed.';
            trigger OnValidate()
            var
                PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
            begin
                PriceManagementMgt_LC.UpdateDetailLines(Rec, FieldNo("Change Item Cards"));
            end;
        }
        field(35; "Change Label Prices"; Boolean)
        {
            Caption = 'Change Label Prices';
            InitValue = true;
            ToolTip = 'Specifies if the label prices will be changed.';
        }
        field(36; "New Label Price (LCY)"; Decimal)
        {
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
            Caption = 'Use Rounded Prices Table';
            ToolTip = 'Specifies if the prices will be rounded according to the defined rounded prices.';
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
            Caption = 'Colour (Filter)';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Colour Code.';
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

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Expected Quantity" where("Document No." = field("Document No."),
                                                                                        "Line No." = field("Line No.")));
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Quantity.';
        }
        field(51; "Exp. Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Exp. Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                 "Line No." = field("Line No.")));
            Caption = 'Exp. Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value for the expected inventory.';
        }
        field(52; "Exp. New Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Exp. New Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                     "Line No." = field("Line No.")));
            Caption = 'Exp. New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value for the expected new inventory .';
        }
        field(53; "Exp. Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Exp. Reduction Amount" where("Document No." = field("Document No."),
                                                                                            "Line No." = field("Line No.")));
            Caption = 'Exp. Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the expected reduction amount.';
        }
        field(60; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                            "Line No." = field("Line No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value of the inventory.';
        }
        field(61; Quantity; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line".Quantity where("Document No." = field("Document No."),
                                                                             "Line No." = field("Line No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(62; "New Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."New Inventory Sales Value" where("Document No." = field("Document No."),
                                                                                                "Line No." = field("Line No.")));
            Caption = 'New Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value of the new inventory.';
        }
        field(63; "Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Price Mgt Detail Line"."Reduction Amount" where("Document No." = field("Document No."),
                                                                                       "Line No." = field("Line No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reduction Amount.';
        }
        field(64; Brand; Code[10])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(65; "Perform Reduction"; Boolean)
        {
            Caption = 'Perform Reduction';
            ToolTip = 'Specifies if Perform Reduction.';
            trigger OnValidate()
            var
                PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
                Item_LT: Record Item;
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
                    PriceMgtDetailLine_LT.SetRange("Customer Price Group", Rec."Customer Price Group");    // different price groups are allowed

                    if FashionSetup."Default Reduction Level" = FashionSetup."Default Reduction Level"::"Item Colour" then //BEDAV FD 18.12.15
                        PriceMgtDetailLine_LT.SetRange("Colour Code", "Colour Code");                                      //BEDAV FD 18.12.15

                    OnBeforeFindPriceMgtDetailLineOnValidatePerformReduction(Rec, PriceMgtDetailLine_LT);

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
            Caption = 'Last Reduction Date';
            Editable = false;
            ToolTip = 'Specifies the Last Reduction Date.';
        }
        field(67; "Reduction Date"; Date)
        {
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

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(69; "Vendor Item No."; Text[50])
        {

            CalcFormula = lookup(Item."Vendor Item No." where("No." = field("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(70; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            Description = 'beterna TK 14.09.2017 Default Customer Price Group -> Customer Price Group';
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(71; "Variant Prices Exist"; Boolean)
        {
            Caption = 'Variant Prices Exist';
            ToolTip = 'Specifies the Variant Prices Exist.';
        }
        field(72; "All Variants Included"; Boolean)
        {
            Caption = 'All Variants Included';
        }
        field(73; "Curr. Gross Sales Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Curr. Gross Sales Price (LCY)';
            ToolTip = 'Specifies the current Gross Sales Price (LCY).';
        }
        field(80; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Description = 'BEDAV FD 31.01.17';
            ToolTip = 'Specifies the Item No. 2.';

            // trigger OnLookup()
            // var
            //     Item_LT: Record Item;
            // begin
            //     // BEDAV FD 31.01.17...
            //     Item_LT.Reset();
            //     if "Item No." <> '' then
            //         Item_LT.Get("Item No.");
            //     if Page.RunModal(0, Item_LT) = Action::LookupOK then
            //         Validate("Item No.", Item_LT."No.");
            //     // ...BEDAV FD 31.01.17
            // end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                GetFashionSetup();
                Prepared := true;
                "Preparing Date" := WorkDate();

                InitHeaderDefaults();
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
            MaintainSiftIndex = false;
        }
        key(Key3; "Item No.", "Colour Code")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Item Category Code")
        {
            MaintainSiftIndex = false;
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
    begin
        TestField("Document No.");
        if "Document No." <> BETFNPriceMgtHeader."No." then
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPriceMgtDetailLineOnValidatePerformReduction(var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; var BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;
}

