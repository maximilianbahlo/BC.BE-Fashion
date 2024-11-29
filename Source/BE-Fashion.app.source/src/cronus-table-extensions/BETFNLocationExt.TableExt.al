/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407866 "BET FN Location Ext" extends Location
{

    // Fashion NOS - Feld 5079377 Name, Caption und CalcFormula geändert
    // Fashion WHS - Multipicking 2 Step Felder 5232695ff
    // 
    // BEDAV THK 27.03.14 - Felder 5138632, 5138633 + Fkt. ValidateShortcutDimCode_FN()
    // BEDAV FL 26.09.14 - Feld 5079351 Lagerortpreisgruppe für Preisfindung "Brutto VK-Preis"
    //                     Table Filter beachten: Es dürfen nur Preisgruppen mit der Währung "leer" verwendet werden, wegen der Brutto VK-Preis (MW) Ermittlung in EK-Beleg
    // BEDAV LT 04.05.15 - Field 5138634
    // BEDAV BSF 09.07.2015 - neues Feld und Schlüssel "Attached to Company"
    // BEDAV FL 23.02.16 - Felder 5138635ff --> Erlaube EK/VK RG/GS ohne Lieferung/Retoure
    // BEDAV FL 04.04.16 - Felder 5079403f --> Shipping Agent --> für VK-Rekl. --> für Label Druck
    // BEDAV FL 20.04.16 - Zugangsbuchungen nur mit Einstandspreis größer 0, außer wenn das entspr. Kennzeichen gesetzt ist
    // BEDAV SF 09.05.16 - new fields 5232688..5232689
    // BEDAV SF 19.05.16 - new fields 5232686..5232687
    // BEDAV BL 27.05.2016 - FlowField "No. of GLN" angepasst
    // BEDAV SF 14.06.16 new fields 5232684..5232685
    // BEDAV TJ 08.02.17 new fields 5232701..5232703
    // beterna USC 21.06.17 Prüfung Einstandspreis Umlagerung in Fkt. CheckValueEntryWithoutCostAmount (#922)
    // beterna USC 29.06.17 Feld 5079405 No Check Unit Cost necessary: Caption, CONFIRM und Textvariable korrigiert (#932)
    // FN beterna THK 07.07.17 - Feld 5232704
    // beterna OST 12.01.18 [be-commerce]-Umstellung auf Events
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Filter
    // beterna MTH 31.05.18 Anp. Feld "Advice Default Target Location"
    // beterna SFI 08.06.18 Ticket 1118 new field 5232705 Lagerortgruppenfilter Einstandspreis
    // beterna SFI 11.06.18 Ticket 1118 Anp. in Fkt.CheckValueEntryWithoutCostAmount erweiter um Artikelprüfung
    // beterna FD 05.09.18  - Zuordnung Bundesland für Filialsteuerung in Kampagnen
    // beterna KWE 26.07.2019 - Fkt. "ValidateShortcutDimCode_FN", "CheckPostingNotAllowed", "CheckCompanyLocation",
    //                          "CheckValueEntryWithoutCostAmount" in COD5138712 ausgelagert
    // beterna KWE 16.08.2019 - OnDelete() in COD5407827 ausgelagert
    //                        - Use Cross-Docking - OnValidate() & Directed Put-away and Pick - OnValidate() FN-Code entfernt

    fields
    {
        field(5079240; "BET FN Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = Retail;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
            ToolTip = 'Specifies the Type.';
            trigger OnValidate()
            var
                ItemEntry_LT: Record "Item Ledger Entry";
                TypeChangeNotAllowedErr: Label 'Changing Type is not allowed, because they are open item entries in location %1.', Comment = '%1';
            begin
                if xRec."BET FN Type" <> "BET FN Type" then begin
                    ItemEntry_LT.SetCurrentKey("Lot No.", "Item No.", "Location Code", Open);
                    ItemEntry_LT.SetFilter("Lot No.", '<>%1', '');
                    ItemEntry_LT.SetRange("Location Code", Code);
                    ItemEntry_LT.SetRange(Open, true);
                    if not ItemEntry_LT.IsEmpty() then
                        Error(TypeChangeNotAllowedErr, Code);
                end;
            end;
        }
        field(5079241; "BET FN Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        #region [store-manager]
        field(5079353; "BET FN Store Manager Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Store Manager Sequence';
            ToolTip = 'Specifies the Store Manager Sequence.';
        }
        #endregion [store-manager]
        #region [nos]
        field(5079242; "BET FN Replenishment From Loc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment from Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code where this location is replenished from.';
        }
        field(5079243; "BET FN Sequence For Distrn"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence for distribution';
            ToolTip = 'Specifies the Sequence for distribution.';
        }
        #endregion [nos]
        field(5079244; "BET FN Ranking Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking Base';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5079245; "BET FN Ranking"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';
            ToolTip = 'Specifies the Ranking.';
        }
        field(5079344; "BET FN Active"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
            ToolTip = 'Specifies if the location is active.';
        }
        field(5079345; "BET FN Main Warehouse"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Warehouse';
            ToolTip = 'Specifies if the Location is a Main Warehouse.';
        }
        field(5079347; "BET FN Deliver With IN Transt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deliver with In-Transit';
            ToolTip = 'Specifies if "Deliver with In-Transit" is used.';
            trigger OnValidate()
            var
                NoTransitLocation_LT: Record Location;
                TransLocation_LT: Record Location;
                Route_LT: Record "Transfer Route";
                ConfirmManagement: Codeunit "Confirm Management";
                IsHandled: Boolean;
                TransLocationString_L: Code[10];
                CreateTransitLocationQst: Label 'Create Transit Location %1?', Comment = '%1';
            begin
                IsHandled := false;
#pragma warning disable AL0432
                OnBeforeOnValidate_BETFNDeliverWithINTranst(Rec, IsHandled);
#pragma warning restore AL0432
                BETFNOnBeforeOnValidate_BETFNDeliverWithINTranst(Rec, IsHandled);
                if IsHandled then
                    exit;
                if "BET FN Deliver With IN Transt" then begin
                    TestField("Use As In-Transit", false);
                    TransLocationString_L := CopyStr(Code, 1, 9) + '#';
                    if TransLocation_LT.Get(TransLocationString_L) then
                        TransLocation_LT.TestField("Use As In-Transit")
                    else
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateTransitLocationQst, TransLocationString_L), true) then begin
                            TransLocation_LT.Reset();
                            TransLocation_LT.Init();
                            TransLocation_LT := Rec;
                            TransLocation_LT.Code := TransLocationString_L;
                            TransLocation_LT.Name := 'TRANSIT ' + CopyStr(Name, 1, 22);
                            TransLocation_LT."Use As In-Transit" := true;
                            TransLocation_LT."BET FN Deliver With IN Transt" := false;
                            TransLocation_LT."BET FN Shop" := false;
                            TransLocation_LT."BET FN Ranking" := 0;
                            TransLocation_LT.Insert();
                        end;
                    Route_LT.Reset();
                    Route_LT.SetRange("Transfer-to Code", Code);
                    Route_LT.DeleteAll();
                    Route_LT.Reset();

                    NoTransitLocation_LT.Reset();
                    NoTransitLocation_LT.SetRange("Use As In-Transit", false);
                    NoTransitLocation_LT.SetFilter(Code, '<>%1', Code);
                    if NoTransitLocation_LT.Find('-') then
                        repeat
                            Route_LT.Reset();
                            Route_LT.Init();
                            Route_LT."Transfer-from Code" := NoTransitLocation_LT.Code;
                            Route_LT."Transfer-to Code" := Code;
                            Route_LT."In-Transit Code" := TransLocation_LT.Code;
                            Route_LT.Insert();
                        until NoTransitLocation_LT.Next() = 0;
                end else begin
                    Route_LT.Reset();
                    Route_LT.SetRange("Transfer-to Code", Code);
                    Route_LT.DeleteAll();
                    Route_LT.Reset();
                end;
            end;
        }
        field(5079348; "BET FN Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shop';
            ToolTip = 'Specifies if the Location is a Shop.';
        }
        field(5079349; "BET FN Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
            ToolTip = 'Specifies if Direct Shipment is used.';
        }
        #region [nos]
        field(5079350; "BET FN Allocated Transtloc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocated Transit Location';
            TableRelation = Location;
        }
        #endregion [nos]
        field(5079351; "BET FN Location Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Price Group';
            TableRelation = "Customer Price Group".Code where("BET FN Currency Code" = filter(= ''),
                                                               "Price Includes VAT" = const(true));
            ToolTip = 'Specifies the Location Price Group.';
        }
        field(5079352; "BET FN Posting Not Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting not allowed';
            ToolTip = 'Specifies if Posting is not allowed.';
        }
        field(5079377; "BET FN Replenished Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Replenishment Line".Quantity where("Location Code" = field(Code)));
            Caption = 'Replenished Qty.';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079378; "BET FN Sales Quantity"; Decimal)
        {

            CalcFormula = - sum("Item Ledger Entry".Quantity where("Location Code" = field(Code),
                                                                   "Posting Date" = field("BET FN Date Filter"),
                                                                   "Item Category Code" = field("BET FN Item Category Filter"),
                                                                   "BET FN Colour" = field("BET FN Colour Filter"),
                                                                   "BET FN Size Run" = field("BET FN Size Run Filter"),
                                                                   "BET FN Size" = field("BET FN Size Filter"),
                                                                   "Entry Type" = const(Sale)));
            Caption = 'Sales (Quantity)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079390; "BET FN Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(5079391; "BET FN Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079392; "BET FN Size Filter"; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Total";
        }
        field(5079394; "BET FN Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(5079395; "BET FN Item Category Filter"; Code[20])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(5079396; "BET FN Chk PJ Exist Whse Rcpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs. Rec.';
            ToolTip = 'Specifies wether the existance of a printjob is checked if a warehouse receipt ist posted.';
        }
        field(5079397; "BET FN Chk PJ Exist Whse Shpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs. Shp.';
            ToolTip = 'Specifies wether the existance of a printjob is checked if a warehouse shipment ist posted.';
        }
        #region [advice]
        field(5079398; "BET FN Advice Def Target Loc"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Default Target Location';
            TableRelation = Location.Code where("BET FN Advice Location" = const(false));
            ToolTip = 'Specifies the default Target Location for advices.';
            trigger OnValidate()
            var
                Location_LT: Record Location;
                CannotBeErr: Label 'cannot be %1.', Comment = '%1';
            begin
                if "BET FN Advice Def Target Loc" = Code then
                    FieldError("BET FN Advice Def Target Loc", StrSubstNo(CannotBeErr, Code));

                //beterna MTH 31.05.18...
                if "BET FN Advice Def Target Loc" <> '' then begin
                    Location_LT.Get("BET FN Advice Def Target Loc");
                    Location_LT.TestField("BET FN Advice Location", false);
                end;

                "BET FN Advice Location" := "BET FN Advice Def Target Loc" <> '';
                //...beterna MTH 31.05.18
            end;
        }
        field(5079399; "BET FN Advice Location QM"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location QM';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Advice Location for Quality Management".';
        }
        field(5079400; "BET FN Advice Location"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location';
            ToolTip = 'Specifies the Advice Location.';
        }
        #endregion [advice]
        #region [edi]
        field(5079401; "BET FN No Of GLN"; Integer)
        {

            CalcFormula = count("BET FN GLN Participants" where("Source Type" = filter(Location),
                                                          "Source No." = field(Code)));
            Caption = 'No. of GLNs';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Number of attached GLN.';
        }
        #endregion [edi]
        field(5079402; "BET FN Attached To Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Company';
            TableRelation = Company;
            ToolTip = 'Specifies the Company where the location is attached to.';
            trigger OnValidate()
            var
                Company_LT: Record Company;
                ItemLedgerEntry_LT: Record "Item Ledger Entry";
                LocationCannotBeAssignedToCompanyErr: Label 'Location %1 can not be assigned to the company %2 since this location is already has item ledger entries in company %3.', Comment = '%1, %2, %3';
            begin
                // Fashion BEDAV BSF 09.07.2015 ...
                if "BET FN Attached To Company" <> '' then begin
                    Company_LT.FindSet();
                    repeat
                        if Company_LT.Name <> "BET FN Attached To Company" then
                            if ItemLedgerEntry_LT.ChangeCompany(Company_LT.Name) then begin
                                ItemLedgerEntry_LT.Reset();
                                ItemLedgerEntry_LT.SetCurrentKey("Entry Type", "Location Code");
                                ItemLedgerEntry_LT.SetRange("Location Code", Code);
                                if not ItemLedgerEntry_LT.IsEmpty() then
                                    Error(LocationCannotBeAssignedToCompanyErr, Code, "BET FN Attached To Company", Company_LT.Name);
                            end;
                    until Company_LT.Next() = 0;
                end;
                // ... Fashion BEDAV BSF 09.07.2015
            end;
        }
        field(5079403; "BET FN Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            AccessByPermission = tabledata "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
            trigger OnValidate()
            begin
                if "BET FN Shipping Agent Code" <> xRec."BET FN Shipping Agent Code" then
                    Validate("BET FN Shipping Agt Serv Code", '');
            end;
        }
        field(5079404; "BET FN Shipping Agt Serv Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("BET FN Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
        }
        field(5079405; "BET FN No Check Unit Cost Nec"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Check Unit Cost necessary';
            ToolTip = 'Specifies if a check of the Unit Cost is not necessary, e.g. if you want to post a positive adjustment without unit costs.';
            trigger OnValidate()
            var
                ConfirmManagement: Codeunit "Confirm Management";
                PostWithoutUnitCostQst: Label 'Post any Pos. Adjustment without Unit Cost for Location %1. Continue?', Comment = '%1';
            begin
                if "BET FN No Check Unit Cost Nec" and (CurrFieldNo = FieldNo("BET FN No Check Unit Cost Nec")) then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostWithoutUnitCostQst, Code), false) then
                        Validate("BET FN No Check Unit Cost Nec", false);
            end;
        }
        field(5138632; "BET FN Global Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the Global Dimension 1 Code.';
            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "BET FN Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 1, "BET FN Global Dim 1 Code");
            end;
        }
        field(5138633; "BET FN Global Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the Global Dimension 2 Code.';
            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "BET FN Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 2, "BET FN Global Dim 2 Code");
            end;
        }
        field(5138634; "BET FN Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5138635; "BET FN Allow SalesInv ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales Inv. with Item Ship.';
            ToolTip = 'Specifies if Sales Invoices with Item Shipping are allowed.';
        }
        field(5138636; "BET FN Allow SalesCrM ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales Cr. Mem. with Item Ship.';
            ToolTip = 'Specifies if Sales Credit Memos with Item Shipping are allowed';
        }
        field(5138637; "BET FN Allow PurchInv ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch Inv. with Item Ship.';
            ToolTip = 'Specifies if Purchase Invoices with Item Shipping are allowed';
        }
        field(5138638; "BET FN Allow PurchCrM ItemShpt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch. Cr. Mem. with Item Ship.';
            ToolTip = 'Specifies if Purchase Credit Memos with Item Shipping are allowed';
        }
        field(5232650; "BET FN Purchase Ret Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Return Bin Code';
            TableRelation = Bin.Code where("Location Code" = field(Code));
            ToolTip = 'Specifies the "Purchase Return Bin Code".';
        }
        field(5232651; "BET FN Sales Return Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Return Bin Code';
            TableRelation = Bin.Code where("Location Code" = field(Code));
            ToolTip = 'Specifies the "Sales Return Bin Code".';
        }
        field(5232684; "BET FN Avail Loc Gr Pos Trans"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Positive Transfer';
            TableRelation = "BET FN Location Group";
        }
        field(5232685; "BET FN Avail Loc Gr Neg Trans"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Negative Transfer';
            TableRelation = "BET FN Location Group";
        }
        field(5232686; "BET FN Avail Loc Gr Prod Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Production Model';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the production output.';
        }
        field(5232687; "BET FN Avail LocGr Prod Ingred"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Production Ingredient';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the production input.';
        }
        field(5232688; "BET FN Available Loc Gr Mdl"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Assigned Model';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the assembly output.';
        }
        field(5232689; "BET FN Avail Loc Gr Ingred"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Assigned Ingredient';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the assembly input.';
        }
        field(5232690; "BET FN Available Loc Gr Purch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Purchase';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the purchase quantities.';
        }
        field(5232691; "BET FN Available Loc Gr Sales"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Sales';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the sales quantities.';
        }
        field(5232692; "BET FN Available Loc Gr Invt"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Location Group Inventory';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the inventory.';
        }
        field(5232693; "BET FN Available Invt Zn Gr"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availabilty Inventory Zone Group';
            TableRelation = "BET FN Zone Group";
            ToolTip = 'Specifies the Zone Group that is used to calculate the inventory.';
        }
        field(5232694; "BET FN Allocation Zone Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Zone Group';
            TableRelation = "BET FN Zone Group";
            ToolTip = 'Specifies the Zone Group to allocate from.';
        }
        #region FN WHS Multipicking 2 Step
        field(5232695; "BET FN 2MP Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multipicking allowed';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';

            // trigger OnValidate()
            // begin
            //     if not "BET FN 2MP Allowed" then begin
            //         "BET FN 2MP Sales Ord Max Lns" := 0;
            //         "BET FN 2MP Sales Ord Max Qty" := 0;
            //         "BET FN 2MP Sales Ord Max SKU" := 0;
            //         "BET FN 2MP Max No Of Sales Ord" := 0;
            //         "BET FN 2MP Pick From Zone" := '';
            //     end;
            // end;
        }
        field(5232696; "BET FN 2MP Sales Ord Max Lns"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Lines';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232697; "BET FN 2MP Sales Ord Max Qty"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Qty';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232698; "BET FN 2MP Sales Ord Max SKU"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. SKU Q';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232699; "BET FN 2MP Max No Of Sales Ord"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. max. No. of S. O';
            MinValue = 0;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(5232700; "BET FN 2MP Pick From Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. Pick from Zone';
            TableRelation = Zone.Code where("Location Code" = field(Code));
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        #endregion FN WHS Multipicking 2 Step
        field(5232701; "BET FN Trans With Inv Cr Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer with Invoice/Credit Memo';
            ToolTip = 'Specifies if innercompany transfers are realized via invoices and credit memos instead of transfer orders.';
        }
        field(5232702; "BET FN Buying From Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor where(Blocked = const(" "));
            ToolTip = 'Specifies the Buy-from Vendor No.';
            trigger OnValidate()
            var
                InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if ("BET FN Buying From Vendor No" <> '') and ("BET FN Sell To Customer No" <> '') then
                    InnercompanyPostingMgt_LC.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232703; "BET FN Sell To Customer No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
            trigger OnValidate()
            var
                InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
            begin
                if ("BET FN Buying From Vendor No" <> '') and ("BET FN Sell To Customer No" <> '') then
                    InnercompanyPostingMgt_LC.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232704; "BET FN Avail Loc Gr Sales Ord"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Availability Location Group Sales Order';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group that is used to calculate the sales order quantities.';
        }
        field(5232705; "BET FN Loc Gr Fltr Ut Cst Calc"; Code[10])
        {
            Caption = 'Location Group Filter Unit Cost Calculate';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies "Loc.Group Filter Unit Cost Calculate".';
        }
        field(5232706; "BET FN Area"; Code[10])
        {
            Caption = 'Area';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Area.';
        }
        field(5232707; "BET FN Area Name"; Text[50])
        {
            CalcFormula = lookup(Area.Text where(Code = field("BET FN Area")));
            Caption = 'Area Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Area Name.';
        }
        #region [shadow-stock]
        field(5594090; "BET FN Shadow Location"; Boolean)
        {
            Caption = 'Shadow Location';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Shadow Location.';
        }
        #endregion [shadow-stock]
        field(5594100; "BET FN Location Group Filter"; Code[10])
        {
            Caption = 'Location Group Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Location Group";
        }
        field(5594101; "BET FN Prepay. per Whse. Shpt."; Boolean)
        {
            Caption = 'Prepayment per Warehouse Shipment';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value of the BET FN Prepayment per Whse. Shpt. field.';
            trigger OnValidate()
            begin
                if "BET FN Prepay. per Whse. Shpt." then
                    Validate("Require Shipment", true);
            end;
        }
        field(5079200; "BET FN Location Category Code"; Code[20])
        {
            Caption = 'Location Category Code';
            TableRelation = "BET FN Location Attr Category";
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the category that the Location belongs to. Location categories also contain any assigned Location attributes.';
            trigger OnValidate()
            var
                LocationAttributeManagement: Codeunit "BET FN Loc Attr Mgt";
            begin
                if not IsTemporary() then
                    LocationAttributeManagement.InheritAttributesFromLocationCategory(Rec, "BET FN Location Category Code", xRec."BET FN Location Category Code");
                BETFNUpdateLocationCategoryId();
            end;
        }
        field(5079201; "BET FN Location Category Id"; Guid)
        {
            Caption = 'Location Category Id';
            DataClassification = SystemMetadata;
            TableRelation = "BET FN Location Attr Category".SystemId;

            trigger OnValidate()
            begin
                UpdateLocationCategoryCode();
            end;
        }
        field(5079202; "BET FN IC Drop Shipping"; Boolean)
        {
            Caption = 'IC Drop Shipping';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies that intercompany drop shipment is used with this location.';
            trigger OnValidate()
            var
                BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
            begin
                BETFNICDropShippingMgt.CheckWarehouseSetupForLocation(Rec);
            end;
        }
    }

    keys
    {

        key("BET FN Key10"; "BET FN Ranking", "BET FN Sequence")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key11"; "BET FN Ranking", "BET FN Sequence For Distrn")
        {
            MaintainSiftIndex = false;
        }
        key("BET FN Key12"; "BET FN Attached To Company")
        {
        }
    }
    #region [location-attributes]
    trigger OnRename()
    var
        BETFNLocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        BETFNLocationAttributeValueMapping.RenameLocationAttributeValueMapping(xRec.Code, Code);
    end;

    trigger OnDelete()
    var
        LocationAttributeValueMapping: Record "BET FN Loc Attr Value Mapping";
    begin
        LocationAttributeValueMapping.Reset();
        LocationAttributeValueMapping.SetRange("Table ID", Database::Location);
        LocationAttributeValueMapping.SetRange(Code, Code);
        LocationAttributeValueMapping.DeleteAll();
    end;
    #endregion [location-attributes]

    #region [location-attributes]
    /// <summary>
    /// BETFNUpdateLocationCategoryId.
    /// </summary>
    procedure BETFNUpdateLocationCategoryId()
    var
        LocationCategory: Record "BET FN Location Attr Category";
        GraphMgtGeneralTools: Codeunit "Graph Mgt - General Tools";
    begin
        if IsTemporary then
            exit;

        if not GraphMgtGeneralTools.IsApiEnabled() then
            exit;

        if "BET FN Location Category Code" = '' then begin
            Clear("BET FN Location Category Id");
            exit;
        end;

        if not LocationCategory.Get("BET FN Location Category Code") then
            exit;

        "BET FN Location Category Id" := LocationCategory.SystemId;
    end;

    /// <summary>
    /// UpdateLocationCategoryId.
    /// </summary>
    [Obsolete('#25904 Pending removal - replaced by procedure BETFNUpdateLocationCategoryId', '22.1')]
    procedure UpdateLocationCategoryId()
    var
        LocationCategory: Record "BET FN Location Attr Category";
        GraphMgtGeneralTools: Codeunit "Graph Mgt - General Tools";
    begin
        if IsTemporary then
            exit;

        if not GraphMgtGeneralTools.IsApiEnabled() then
            exit;

        if "BET FN Location Category Code" = '' then begin
            Clear("BET FN Location Category Id");
            exit;
        end;

        if not LocationCategory.Get("BET FN Location Category Code") then
            exit;

        "BET FN Location Category Id" := LocationCategory.SystemId;
    end;

    local procedure UpdateLocationCategoryCode()
    var
        ItemCategory: Record "BET FN Location Attr Category";
    begin
        if not IsNullGuid("BET FN Location Category Id") then
            ItemCategory.GetBySystemId("BET FN Location Category Id");

        "BET FN Location Category Code" := ItemCategory.Code;
    end;
    #endregion [location-attributes]

    [Obsolete('#25904 Pending removal - replaced by procedure BETFNOnBeforeOnValidate_BETFNDeliverWithINTranst', '22.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnValidate_BETFNDeliverWithINTranst(var Location: Record Location; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeOnValidate_BETFNDeliverWithINTranst(var Location: Record Location; var IsHandled: Boolean);
    begin
    end;

}
