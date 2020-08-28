tableextension 5407857 "Item Ext" extends Item
{
    // Fashion Keys: Sorting
    //               Ident Numbers Type
    //               Item Category Code
    //               Ingredient,Item Category Code
    //               NOS,Replenishment by
    //               Collection
    //               To Correct
    //               Webshop Item  => BE.Commerce (BC)
    // Fashion BC, EDI, FDOC, KBS, KONSI, NOS, PDM, TB
    // 
    // BEDAV USC 08.01.14 Feld 5079377: Name and ENU Caption changed
    // BEDAV DAN 15.04.14 Anpassung für FDOC
    // BEDAV USC 05.05.14 Korrektur in Fkt. CreateEANCard_FN vorgenommen
    // BEDAV USC 19.09.14 Löschen der Saisonfarben
    // BEDAV LT 20.04.15 No.2 Prüfung eindeutig
    // BEDAV SF 23.04.15 Caption Class FDIM Fields
    // BEDAV USC 14.10.15 + 26.10.15 diverse Anpassungen an neues Farbdatenmodell
    // BEDAV USC 26.10.15 Fkt CopyItem_FN entfernt, wird nicht benötigt (ID 567)
    // BEDAV USC 06.01.15 Feld 5138671 Workflow Caption geändert
    // BEDAV CZ 12.02.16 Konsignation
    // BEDAV FD 17.03.16 CaptionClass für FDim und "FDim Description" erneuert
    // BEDAV DAN 08.11.16 Feld 5138678 Preview Picture für Anzeige Bild in Übersicht und Karte
    // BEDAV DAN 06.12.16 Anpassung Löschen FDOC beim Löschen des Artikels
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 25.04.2017 (#900)
    // beterna DAN 11.08.17 #989 Löschen zug. Pflegesymbole
    // beterna OST 12.01.18 Umbau BE.Commerce auf Events
    // beterna SFI 08.06.18 new field 5138679 No Check Unit Cost necessary Ticket 1118
    // beterna ROP 14.06.18 #1141, Anp. ItemSizesInText_FN
    // beterna MTH 25.07.18 KBS Erweiterung TableRelation "Production BOM No." WHERE(Model No.=FIELD(No.))
    // beterna FD 05.09.18  - In-Season Steuerung (5138680..5138681)
    // beterna MTH 11.09.18 KBS Feld 5407830 "Providing Unit of Measure"
    // beterna ROP 25.10.18 Anp. ItemSizesInText_FN
    // beterna CLI 09.12.2018 - Feld 5704 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken, Anpassung Code
    //                        - Keys "Item Category Code,Product Group Code" und "Ingredient,Item Category Code,Product Group Code" angepasst
    // beterna KWE 22.07.2019 - Fkt. "OpenItemDetailsPage_FN" ausgelagert in COD5079410
    // beterna KWE 26.07.2019 - Fkt. "CreateEANCards_FN", "CheckValidateFDim_FN", "ItemSizesInText_FN"
    //                          "CheckTransactionData_FN", "AssistEditIngredients_FN", "CheckItemNo2_FN" ausgelagert in COD5079410
    // beterna KWE 09.08.2019 - No. 2 - OnValidate(), Description - OnValidate(), Vendor Item No. - OnValidate(),
    //                          Ident Numbers Type - OnValidate(), Season - OnValidate(), Brand - OnValidate(),
    //                          DeleteRelatedData(), Replenishment by - OnValidate(), Division - OnValidate(),
    //                          Main Waregroup - OnValidate(), NOS Starting Date - OnValidate(),
    //                          NOS Ending Date - OnValidate(), NOS - OnValidate(), FDim1 - OnValidate(),
    //                          FDim2 - OnValidate(), FDim3 - OnValidate(), FDim4 - OnValidate(), FDim5 - OnValidate(),
    //                          FDim6 - OnValidate(), FDim7 - OnValidate(), FDim8 - OnValidate(), FDim9 - OnValidate(),
    //                          FDim10 - OnValidate(), Purchase Type - OnValidate(), Ingredient - OnValidate(),
    //                          Depository Item - OnValidate(), No Check Unit Cost necessary - OnValidate(),
    //                          Webshop Item - OnValidate(), Retail Consigment Type - OnValidate(),
    //                          Item Category Code - OnValidate(), Vendor No. - OnValidate(),
    //                          Base Unit of Measure - OnValidate() in COD5407812 ausgelagert
    //                        - Product Group Code: ObsoleteState=Removed gesetzt
    // beterna CLI 06.09.19 #1344 LookupPageID angepasst (Item Lookup -> Item List)

    // Alte FN-Keys:
    // key(Key17; Sorting)
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key18; "Ident Numbers Type")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key19; "Item Category Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key20; Ingredient, "Item Category Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key21; NOS, "Replenishment by")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key22; Collection)
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key23; "To Correct")
    // {
    //     MaintainSIFTIndex = false;
    //     MaintainSQLIndex = false;
    // }
    // key(Key24; "Webshop Item")
    // {
    //     MaintainSIFTIndex = false;
    // }

    fields
    {
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            InitValue = EAN;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = Season;

            trigger OnValidate()
            begin
                OnAfterValidateSeason(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079231; "Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            Description = 'FN';
            TableRelation = "Sales Zone";
        }
        field(5079257; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN BEDAV USC 30.11.11 Text => Code';
            TableRelation = Brand;

            trigger OnValidate()
            begin
                OnAfterValidateBrand(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079266; "Replenishment by"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment by';
            Description = 'FN NOS';
            OptionCaption = ' ,Keep on Stock Quantities,Sales';
            OptionMembers = " ","Keep on Stock Quantities",Sales;

            trigger OnValidate()
            begin
                OnAfterValidateReplenishmentBy(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079267; "Brand Description"; Text[30])
        {

            CalcFormula = Lookup (Brand.Description WHERE(Code = FIELD(Brand)));
            Caption = 'Brand Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079268; "Collection Description"; Text[50])
        {

            CalcFormula = Lookup ("Collection Header".Description WHERE("No." = FIELD(Collection)));
            Caption = 'Collection Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Division;

            trigger OnValidate()
            begin
                OnAfterValidateDivision(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "Main Waregroup";

            trigger OnValidate()
            begin
                OnAfterValidateMainWaregroup(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079283; "Division Description"; Text[50])
        {

            CalcFormula = Lookup (Division.Description WHERE(Code = FIELD(Division)));
            Caption = 'Division Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079284; "Main Waregroup Description"; Text[50])
        {

            CalcFormula = Lookup ("Main Waregroup".Description WHERE(Code = FIELD("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079285; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup ("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079310; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
            Description = 'FN';
        }
        field(5079311; "Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            Description = 'FN';
            TableRelation = "Label Type";
        }
        field(5079339; "NOS Order Limit Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Order Limit Quantity';
            Description = 'FN NOS';
            MinValue = 0;
        }
        field(5079340; "NOS Pick Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Pick Quantity';
            DecimalPlaces = 0 : 3;
            Description = 'FN NOS';
            MinValue = 0;
        }
        field(5079341; "NOS Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Starting Date';
            Description = 'FN NOS';

            trigger OnValidate()
            begin
                OnAfterValidateNOSStartingDate(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079342; "NOS Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Ending Date';
            Description = 'FN NOS';

            trigger OnValidate()
            begin
                OnAfterValidateNOSEndingDate(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079343; NOS; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
            Description = 'FN NOS';

            trigger OnValidate()
            begin
                OnAfterValidateNOS(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079344; "Set Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Set Item';
            Description = 'FN';
        }
        field(5079351; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 1";

            trigger OnValidate()
            begin
                OnAfterValidateFDim1(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079352; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 2";

            trigger OnValidate()
            begin
                OnAfterValidateFDim2(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079353; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 3";

            trigger OnValidate()
            begin
                OnAfterValidateFDim3(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079354; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 4";

            trigger OnValidate()
            begin
                OnAfterValidateFDim4(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079355; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 5";

            trigger OnValidate()
            begin
                OnAfterValidateFDim5(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079356; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 6";

            trigger OnValidate()
            begin
                OnAfterValidateFDim6(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079357; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 7";

            trigger OnValidate()
            begin
                OnAfterValidateFDim7(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079358; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 8";

            trigger OnValidate()
            begin
                OnAfterValidateFDim8(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079359; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 9";

            trigger OnValidate()
            begin
                OnAfterValidateFDim9(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079360; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 10";

            trigger OnValidate()
            begin
                OnAfterValidateFDim10(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079370; "No. of Size Runs"; Integer)
        {

            CalcFormula = Count ("Size Runs Assigned" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Size Runs';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079371; "No. of Colours"; Integer)
        {

            CalcFormula = Count ("Colours Assigned" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Colours';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079372; "No. of Variants"; Integer)
        {

            CalcFormula = Count ("Item Variant" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Variants';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079373; "No. of Lots"; Integer)
        {

            CalcFormula = Count ("Lot Header" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Lots';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079374; "No. of Campaign"; Integer)
        {

            CalcFormula = Count ("Retail Action Assigned" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Campaign';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079375; "Warehouse Value"; Decimal)
        {

            CalcFormula = Sum ("Value Entry"."Cost Amount (Actual)" WHERE("Item No." = FIELD("No."),
                                                                          "Location Code" = FIELD("Location Filter"),
                                                                          "Variant Code" = FIELD("Variant Filter"),
                                                                          "Posting Date" = FIELD("Date Filter")));
            Caption = 'Warehouse Value';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079376; "Warehouse Value Sale"; Decimal)
        {

            CalcFormula = Sum ("Stock Value Entry"."Sales Stock Value" WHERE("Item No." = FIELD("No."),
                                                                             "Posting Date" = FIELD(UPPERLIMIT("Date Filter")),
                                                                             "Variant Code" = FIELD("Variant Filter"),
                                                                             "Location Code" = FIELD("Location Filter")));
            Caption = 'Warehouse Value Sale';
            Description = 'FN BEDAV TK 07.12.12';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079377; "Quantity Replenished"; Decimal)
        {

            CalcFormula = Sum ("Replenishment Line".Quantity WHERE("Item No." = FIELD("No.")));
            Caption = 'Quantity Replenished';
            DecimalPlaces = 0 : 0;
            Description = 'FN USC 08.01.14 Name and ENU Caption changed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079378; "Gross Sales (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            CalcFormula = - Sum ("Value Entry"."Realized Gross Sales Amount" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                  "Item No." = FIELD("No."),
                                                                                  "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                                                                  "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                                                                                  "Location Code" = FIELD("Location Filter"),
                                                                                  "Drop Shipment" = FIELD("Drop Shipment Filter"),
                                                                                  "Variant Code" = FIELD("Variant Filter"),
                                                                                  "Posting Date" = FIELD("Date Filter"),
                                                                                  Colour = FIELD("Colour Filter"),
                                                                                  "Size Run" = FIELD("Size Run Filter"),
                                                                                  Size = FIELD("Sizes Filter")));
            Caption = 'Gross Sales (LCY)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079379; "Qty. on Purch. Quote"; Decimal)
        {

            CalcFormula = Sum ("Purchase Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Quote),
                                                                               Type = CONST(Item),
                                                                               "No." = FIELD("No."),
                                                                               "Shortcut Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                                                               "Shortcut Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                                                                               "Location Code" = FIELD("Location Filter"),
                                                                               "Drop Shipment" = FIELD("Drop Shipment Filter"),
                                                                               "Variant Code" = FIELD("Variant Filter"),
                                                                               "Expected Receipt Date" = FIELD("Date Filter"),
                                                                               Colour = FIELD("Colour Filter"),
                                                                               "Size Run" = FIELD("Size Run Filter"),
                                                                               Size = FIELD("Sizes Filter"),
                                                                               "Order Season" = FIELD("Season Filter")));
            Caption = 'Qty. on Purch. Quote';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079380; "Reduction (Expected)"; Decimal)
        {

            CalcFormula = Sum ("Stock Value Entry"."Reduction (Expected)" WHERE("Item No." = FIELD("No."),
                                                                                "Posting Date" = FIELD("Date Filter"),
                                                                                "Variant Code" = FIELD("Variant Filter"),
                                                                                "Location Code" = FIELD("Location Filter")));
            Caption = 'Reduction (Expected)';
            Description = 'FN BEDAV TK 07.12.12';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079381; "Reduction (Actual)"; Decimal)
        {

            CalcFormula = Sum ("Stock Value Entry"."Reduction (Actual)" WHERE("Item No." = FIELD("No."),
                                                                              "Posting Date" = FIELD("Date Filter"),
                                                                              "Variant Code" = FIELD("Variant Filter"),
                                                                              "Location Code" = FIELD("Location Filter")));
            Caption = 'Reduction (Actual)';
            Description = 'FN BEDAV TK 07.12.12';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";

            trigger OnValidate()
            begin
                OnAfterValidatePurchaseType(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079390; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'FN BEDAV USC 14.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079391; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            Description = 'FN';
            FieldClass = FlowFilter;
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));
        }
        field(5079392; "Sizes Filter"; Code[10])
        {

            Caption = 'Sizes Filter';
            Description = 'FN';
            FieldClass = FlowFilter;
            TableRelation = IF ("Size Run Filter" = FILTER(= '')) "Sizes Assigned".Size
            ELSE
            IF ("Size Run Filter" = FILTER(<> '')) "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run Filter"));
        }
        field(5079393; "Entry Type Filter"; Option)
        {

            Caption = 'Entry Type Filter';
            Description = 'FN';
            FieldClass = FlowFilter;
            OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer';
            OptionMembers = Einkauf,Verkauf,Zugang,Abgang,Umlagerung;
        }
        field(5079394; Sorting; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting';
            Description = 'FN';
        }
        field(5079395; "Sorting Way"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting Way';
            Description = 'FN';
            OptionCaption = 'Item,Quote,Sale(LCY),Sale(Quantity),Inventory,LUG';
            OptionMembers = Item,Quote,"Sale(LCY)","Sale(Quantity)",Inventory,LUG;
        }
        field(5079396; "Season Filter"; Code[10])
        {

            Caption = 'Season Filter';
            Description = 'FN';
            FieldClass = FlowFilter;
            TableRelation = Season;
        }
        field(5079400; Width; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Widht';
            Description = 'FN Manufacturing';
        }
        field(5079401; "Description 3"; Text[65])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
            Description = 'FN Manufacturing';
        }
        field(5079402; Ingredient; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient';
            Description = 'FN Manufacturing';

            trigger OnValidate()
            begin
                OnAfterValidateIngredient(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079403; Collection; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection';
            Description = 'FN Manufacturing';
            TableRelation = "Collection Header";
        }
        field(5079440; "Created from IN PRICAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IN PRICAT';
            Description = 'FN EDI';
        }
        field(5079441; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Description = 'FN';
        }
        field(5079442; "Keep In Stock"; Decimal)
        {

            CalcFormula = Sum ("Keep in Stock Quantities"."Keep in Stock Quantity" WHERE("Variant Code" = FIELD("No."),
                                                                                         "Location Code" = FIELD("Location Filter"),
                                                                                         "Item No." = FIELD("Variant Filter"),
                                                                                         "Starting Date" = FIELD("Date Filter"),
                                                                                         "Size Run" = FIELD("Size Run Filter"),
                                                                                         Size = FIELD("Sizes Filter")));
            Caption = 'Keep in Stock Quantity';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079443; "Vendor Name"; Text[50])
        {

            CalcFormula = Lookup (Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079444; "Vendor Item Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Description';
            Description = 'FN';
        }
        field(5079445; "To Correct"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'To Correct';
            Description = 'FN';
            Editable = false;
        }
        field(5079446; "Depository Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Depository Item';
            Description = 'FN';

            trigger OnValidate()
            begin
                OnAfterValidateDepositoryItem(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5079451; "FDim1 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 1".Description WHERE(Code = FIELD(FDim1)));
            CaptionClass = '12,1,9';
            Caption = 'Fashion Dimension 1 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079452; "FDim2 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 2".Description WHERE(Code = FIELD(FDim2)));
            CaptionClass = '12,2,9';
            Caption = 'Fashion Dimension 2 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079453; "FDim3 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 3".Description WHERE(Code = FIELD(FDim3)));
            CaptionClass = '12,3,9';
            Caption = 'Fashion Dimension 3 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079454; "FDim4 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 4".Description WHERE(Code = FIELD(FDim4)));
            CaptionClass = '12,4,9';
            Caption = 'Fashion Dimension 4 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079455; "FDim5 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 5".Description WHERE(Code = FIELD(FDim5)));
            CaptionClass = '12,5,9';
            Caption = 'Fashion Dimension 5 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079456; "FDim6 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 6".Description WHERE(Code = FIELD(FDim6)));
            CaptionClass = '12,6,9';
            Caption = 'Fashion Dimension 6 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079457; "FDim7 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 7".Description WHERE(Code = FIELD(FDim7)));
            CaptionClass = '12,7,9';
            Caption = 'Fashion Dimension 7 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079458; "FDim8 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 8".Description WHERE(Code = FIELD(FDim8)));
            CaptionClass = '12,8,9';
            Caption = 'Fashion Dimension 8 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079459; "FDim9 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 9".Description WHERE(Code = FIELD(FDim9)));
            CaptionClass = '12,9,9';
            Caption = 'Fashion Dimension 9 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079460; "FDim10 Description"; Text[50])
        {

            CalcFormula = Lookup ("Fashion Dimension 10".Description WHERE(Code = FIELD(FDim10)));
            CaptionClass = '12,10,9';
            Caption = 'Fashion Dimension 10 Description';
            Description = 'FN USC 19.06.14';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138661; "Model Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Model Status';
            Description = 'FN PDM';
            OptionCaption = 'Sale,Preparation,Production';
            OptionMembers = Sale,Preparation,Production;
        }
        field(5138662; "Item Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Type';
            Description = 'FN PDM';
            OptionCaption = 'Purchase,Production,Bundle';
            OptionMembers = Purchase,Production,Bundle;
        }
        field(5138665; "Target Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Target Group';
            Description = 'FN PDM';
            TableRelation = "Target Group";
        }
        field(5138666; "Price Level"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Level';
            Description = 'FN PDM';
            TableRelation = "Price Level";
        }
        field(5138667; "Main Material"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Material';
            Description = 'FN PDM';
            TableRelation = Material;
        }
        field(5138670; Attachments; Boolean)
        {

            CalcFormula = Exist ("Fashion Document" WHERE("Source Table" = CONST(27),
                                                          "Source Field 1" = FIELD("No.")));
            Caption = 'Attachments';
            Description = 'FN PDM, FDOC';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138671; Workflows; Boolean)
        {

            CalcFormula = Exist ("Model Procedure Line" WHERE("Item No." = FIELD("No.")));
            Caption = 'Process Chain';
            Description = 'FN PDM, BEDAV USC 06.01.15 Caption geändert';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138672; Properties; Boolean)
        {

            CalcFormula = Exist ("Model Property" WHERE("Item No." = FIELD("No.")));
            Caption = 'Properties';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138673; "Colour Break Down"; Boolean)
        {

            CalcFormula = Exist ("Colour Position" WHERE("Item No." = FIELD("No.")));
            Caption = 'Colour Break Down';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138674; "Admeasurement Scales"; Boolean)
        {

            CalcFormula = Exist ("Admeasurement Scale" WHERE("Item No." = FIELD("No.")));
            Caption = 'Admeasurements Scales';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138675; Calculations; Boolean)
        {

            CalcFormula = Exist ("Calculation Header" WHERE("Item No." = FIELD("No.")));
            Caption = 'Calculations';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138676; "Used Sizes"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Used Sizes';
            Description = 'FN';
        }
        field(5138677; "Nos. of Washing Labels"; Integer)
        {

            CalcFormula = Count ("Washing Labels assigned" WHERE("Item No." = FIELD("No.")));
            Caption = 'Nos. of Washing Labels';
            Description = 'FN PDM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138678; "Preview Picture"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(5138679; "No Check Unit Cost necessary"; Boolean)
        {

            Caption = 'No Check Unit Cost necessary';
            DataClassification = CustomerContent;
            Description = 'FN beterna SFI 08.06.18';

            trigger OnValidate()
            begin
                OnAfterValidateNoCheckUnitCostNecessary(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5138680; "In-Season Item Tracking Active"; Boolean)
        {

            Caption = 'In-Season Item Tracking Active';
            DataClassification = CustomerContent;
            Description = 'FN beterna FD 05.09.18';
            InitValue = true;
        }
        field(5138681; "In-Season Show Item Tracking"; Boolean)
        {

            Caption = 'In-Season Show Item Tracking';
            DataClassification = CustomerContent;
            Description = 'FN beterna FD 05.09.18';
            InitValue = true;
        }
        field(5407541; "Webshop Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Item';
            Description = 'FN BE.Commerce';

            trigger OnValidate()
            begin
                OnAfterValidateWebshopItem(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";

            trigger OnValidate()
            begin
                OnAfterValidateRetailConsigmentType(Rec, xRec, CurrFieldNo);
            end;
        }
        field(5407830; "Providing Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Providing Unit of Measure';
            Description = 'beterna MTH 11.09.18 KBS';
            TableRelation = IF ("No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("No."))
            ELSE
            "Unit of Measure";
        }
    }

    local procedure OnAfterValidateBrand(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // [item-correction] Create item correction entry for modified brand.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForBrand(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateSeason(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // [item-correction] Create item correction entry for modified season.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForSeason(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateReplenishmentBy(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // [replenishment] 
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Rec, Rec.FieldNo("Replenishment by"));
    end;

    local procedure OnAfterValidateDivision(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // [item-correction]
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForDivision(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateMainWaregroup(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // [item-correction]
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForMainWaregroup(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateNOSStartingDate(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.CheckStartEndDate(Rec."NOS Starting Date", Rec."NOS Ending Date");

        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Rec, Rec.FieldNo("NOS Starting Date"));
    end;

    local procedure OnAfterValidateNOSEndingDate(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.CheckStartEndDate(Rec."NOS Starting Date", Rec."NOS Ending Date");

        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Rec, Rec.FieldNo("NOS Ending Date"));
    end;

    local procedure OnAfterValidateNOS(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // [replenishment]
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Rec, Rec.FieldNo(NOS));
    end;

    local procedure OnAfterValidateFDim1(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim1(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim2_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim3(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim3_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim4(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim4_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim5(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim5_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim6(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim6_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim7(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim7_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim8(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim8_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim9(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim9_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateFDim10(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [item-correction]
        ItemFunctions_LC.OnAfterValidateFDim10_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidatePurchaseType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [cronus-object-functions] Check if change of purchase type is allowed
        ItemFunctions_LC.CheckIfChangeOfPurchTypeIsAllowed(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateIngredient(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // [cronus-object-functions]
        ItemFunctions_LC.SetProvidingUnitOfMeasure(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateDepositoryItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateDepositoryItem_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateNoCheckUnitCostNecessary(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateNoCheckUnitCostNecessary_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateWebshopItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateWebshopItem_FN(Rec, xRec, CurrFieldNo);
    end;

    local procedure OnAfterValidateRetailConsigmentType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateRetailConsigmentType_FN(Rec, xRec, CurrFieldNo);
    end;
}
