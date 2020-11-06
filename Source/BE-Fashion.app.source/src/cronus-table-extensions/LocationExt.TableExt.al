/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407866 "Location Ext" extends Location
{
    // Fashion Keys: Ranking,Sequence
    //               Sequence
    //               Ranking,Sequence for distribution
    // Fashion BE.Commerce (BC)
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
    // beterna OST 12.01.18 BE.Commerce-Umstellung auf Events
    // beterna USC 28.02.2018 - #1074 Code10 => Code20 bei Item Category Filter
    // beterna MTH 31.05.18 Anp. Feld "Advice Default Target Location"
    // beterna SFI 08.06.18 Ticket 1118 new field 5232705 Lagerortgruppenfilter Einstandspreis
    // beterna SFI 11.06.18 Ticket 1118 Anp. in Fkt.CheckValueEntryWithoutCostAmount erweiter um Artikelprüfung
    // beterna FD 05.09.18  - Zuordnung Bundesland für Filialsteuerung in Kampagnen
    // beterna KWE 26.07.2019 - Fkt. "ValidateShortcutDimCode_FN", "CheckPostingNotAllowed", "CheckCompanyLocation",
    //                          "CheckValueEntryWithoutCostAmount" in COD5138712 ausgelagert
    // beterna KWE 16.08.2019 - OnDelete() in COD5407827 ausgelagert
    //                        - Use Cross-Docking - OnValidate() & Directed Put-away and Pick - OnValidate() FN-Code entfernt

    // Alte FN Keys
    // key(Key4; Ranking, Sequence)
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key5; Sequence)
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key6; Ranking, "Sequence for distribution")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key7; "Attached to Company")
    // {
    // }

    fields
    {
        field(5079240; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = Retail;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;

            trigger OnValidate()
            var
                ItemEntry_LT: Record "Item Ledger Entry";
                TypeChangeNotAllowedErr: Label 'Changing Type is not allowed, because they are open item entries in location %1.', Comment = '%1';
            begin
                if xRec.Type <> Type then begin
                    ItemEntry_LT.SetCurrentKey("Lot No.", "Item No.", "Location Code", Open);
                    ItemEntry_LT.SetFilter("Lot No.", '<>%1', '');
                    ItemEntry_LT.SetRange("Location Code", Code);
                    ItemEntry_LT.SetRange(Open, true);
                    if not ItemEntry_LT.IsEmpty() then
                        Error(TypeChangeNotAllowedErr, Code);
                end;
            end;
        }
        field(5079241; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(5079242; "Replenishment from Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment from Location';
            Description = 'FN NOS';
            TableRelation = Location;
        }
        field(5079243; "Sequence for distribution"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence for distribution';
            Description = 'FN NOS';
        }
        field(5079244; "Ranking Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking Base';
        }
        field(5079245; Ranking; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Ranking';
        }
        field(5079344; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activ';
        }
        field(5079345; "Main Warehouse"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Warehouse';
        }
        field(5079347; "Deliver with In-Transit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deliver with In-Transit';

            trigger OnValidate()
            var
                TransLocation_LT: Record Location;
                NoTransitLocation_LT: Record Location;
                Route_LT: Record "Transfer Route";
                TransLocationString_L: Code[10];
                CreateTransitLocationQst: Label 'Create Transit Location %1 ?', Comment = '%1';
            begin
                if "Deliver with In-Transit" then begin
                    TestField("Use As In-Transit", false);
                    TransLocationString_L := '#' + CopyStr(Code, 1, 9);
                    if TransLocation_LT.Get(TransLocationString_L) then
                        TransLocation_LT.TestField("Use As In-Transit")
                    else
                        if Confirm(CreateTransitLocationQst, true, TransLocationString_L) then begin
                            TransLocation_LT.Reset();
                            TransLocation_LT.Init();
                            TransLocation_LT := Rec;
                            TransLocation_LT.Code := TransLocationString_L;
                            TransLocation_LT.Name := 'TRANSIT ' + CopyStr(Name, 1, 22);
                            TransLocation_LT."Use As In-Transit" := true;
                            TransLocation_LT."Deliver with In-Transit" := false;
                            TransLocation_LT.Shop := false;
                            TransLocation_LT."Ranking Base" := 0;
                            TransLocation_LT.Ranking := 0;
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
        field(5079348; Shop; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shop';
        }
        field(5079349; "Direct Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Shipment';
        }
        field(5079350; "Allocated Transitlocation"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocated Transitlocation';
            Description = 'FN NOS';
            TableRelation = Location;
        }
        field(5079351; "Location Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Price Group';
            Description = 'FN FL 26.09.14 - Table Filter beachten';
            TableRelation = "Customer Price Group".Code WHERE("Currency Code" = FILTER(= ''),
                                                               "Price Includes VAT" = CONST(true));
        }
        field(5079352; "Posting not allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting not allowed';
        }
        field(5079377; "Replenished Qty."; Decimal)
        {

            CalcFormula = Sum ("Replenishment Line".Quantity WHERE("Location Code" = FIELD(Code)));
            Caption = 'Replenished Qty.';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079378; "Sales (Quantity)"; Decimal)
        {

            CalcFormula = - Sum ("Item Ledger Entry".Quantity WHERE("Location Code" = FIELD(Code),
                                                                   "Posting Date" = FIELD("Date Filter"),
                                                                   "Item Category Code" = FIELD("Item Category Filter"),
                                                                   Colour = FIELD("Colour Filter"),
                                                                   "Size Run" = FIELD("Size Run Filter"),
                                                                   Size = FIELD("Size Filter"),
                                                                   "Entry Type" = CONST(Sale)));
            Caption = 'Sales (Quantity)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079390; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'FN USC 14.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = Colour;
        }
        field(5079391; "Size Run Filter"; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "Size Runs Total";
        }
        field(5079392; "Size Filter"; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "Sizes Total";
        }
        field(5079394; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(5079395; "Item Category Filter"; Code[20])
        {

            Caption = 'Item Category Filter';
            Description = 'FN, USC 28.02.18 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(5079396; "Check Printjob Exists Whs.Rec."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs.Rec.';
        }
        field(5079397; "Check Printjob Exists Whs.Shp."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Printjob Exists Whs.Shp.';
        }
        field(5079398; "Advice Default Target Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Default Target Location';
            TableRelation = Location.Code WHERE("Advice Location" = CONST(false));

            trigger OnValidate()
            var
                Location_LT: Record Location;
                CannotBeErr: Label 'cannot be %1.', Comment = '%1';
            begin
                if "Advice Default Target Location" = Code then
                    FieldError("Advice Default Target Location", StrSubstNo(CannotBeErr, Code));

                //beterna MTH 31.05.18...
                if "Advice Default Target Location" <> '' then begin
                    Location_LT.Get("Advice Default Target Location");
                    Location_LT.TestField("Advice Location", false);
                end;

                "Advice Location" := "Advice Default Target Location" <> '';
                //...beterna MTH 31.05.18
            end;
        }
        field(5079399; "Advice Location QM"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location QM';
            TableRelation = Location;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079400; "Advice Location"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Location';
        }
        field(5079401; "No. of GLN"; Integer)
        {

            CalcFormula = Count ("GLN Participants" WHERE("Source Type" = FILTER(Location),
                                                          "Source No." = FIELD(Code)));
            Caption = 'No. of GLN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079402; "Attached to Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Company';
            Description = 'FN BSF 09.07.2015';
            TableRelation = Company;

            trigger OnValidate()
            var
                Company_LT: Record Company;
                ItemLedgerEntry_LT: Record "Item Ledger Entry";
                LocationCannotBeAssignedToCompanyErr: Label 'Location %1 can not be assigned to the company %2 since this location is already has item ledger entries in company %3.', Comment = '%1, %2, %3';
            begin
                // Fashion BEDAV BSF 09.07.2015 ...
                if "Attached to Company" <> '' then begin
                    Company_LT.FindSet();
                    repeat
                        if Company_LT.Name <> "Attached to Company" then begin
                            ItemLedgerEntry_LT.ChangeCompany(Company_LT.Name);
                            ItemLedgerEntry_LT.Reset();
                            ItemLedgerEntry_LT.SetCurrentKey("Entry Type", "Location Code");
                            ItemLedgerEntry_LT.SetRange("Location Code", Code);
                            if not ItemLedgerEntry_LT.IsEmpty() then
                                Error(LocationCannotBeAssignedToCompanyErr, Code, "Attached to Company", Company_LT.Name);
                        end;
                    until Company_LT.Next() = 0;
                end;
                // ... Fashion BEDAV BSF 09.07.2015
            end;
        }
        field(5079403; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            AccessByPermission = TableData "Shipping Agent Services" = R;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";

            trigger OnValidate()
            begin
                if "Shipping Agent Code" <> xRec."Shipping Agent Code" then
                    Validate("Shipping Agent Service Code", '');
            end;
        }
        field(5079404; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(5079405; "No Check Unit Cost necessary"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Check Unit Cost necessary';
            Description = 'FN FL 19.04.16';

            trigger OnValidate()
            var
                PostWithoutUnitCostQst: Label 'Post any Pos. Adjustment without Unit Cost for Location %1. Continue?', Comment = '%1';
            begin
                // Fashion BEDAV FL 20.04.16 ...
                if "No Check Unit Cost necessary" and (CurrFieldNo = FieldNo("No Check Unit Cost necessary")) then
                    if not Confirm(PostWithoutUnitCostQst, false, Code) then
                        Validate("No Check Unit Cost necessary", false);
                // ...Fashion BEDAV FL 20.04.16
            end;
        }
        field(5138632; "Global Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'FN THK 27.03.14; USC 04.04.16 Code10 => Code20';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 1, "Global Dimension 1 Code");
            end;
        }
        field(5138633; "Global Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            Description = 'FN THK 27.03.14; USC 04.04.16 Code10 => Code20';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            var
                LocationFunctions_LC: Codeunit "Location Functions";
            begin
                LocationFunctions_LC.ValidateShortcutDimCode_FN(Rec, 2, "Global Dimension 2 Code");
            end;
        }
        field(5138634; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'FN LT 04.05.15';
        }
        field(5138635; "Allow Sales Inv. with ItemShip"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales Inv. with ItemShip';
            Description = 'FN FL 23.02.16';
        }
        field(5138636; "Allow Sales CrM. with ItemShip"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Sales CrM. with ItemShip';
            Description = 'FN FL 23.02.16';
        }
        field(5138637; "Allow Purch Inv. with ItemShip"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch Inv. with ItemShip';
            Description = 'FN FL 23.02.16';
        }
        field(5138638; "Allow Purch CrM. with ItemShip"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Purch CrM. with ItemShip';
            Description = 'FN FL 23.02.16';
        }
        field(5232650; "Purchase Return Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Return Bin Code';
            Description = 'FN WHS';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD(Code));
        }
        field(5232651; "Sales Return Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Return Bin Code';
            Description = 'FN WHS';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD(Code));
        }
        field(5232684; "Avail. Loc. Group Pos.Transf."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Pos.Transf.';
            Description = 'FN BEDAV SF 14.06.16';
            TableRelation = "Location Group";
        }
        field(5232685; "Avail. Loc. Group Neg.Transf."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Neg.Transf.';
            Description = 'FN BEDAV SF 14.06.16';
            TableRelation = "Location Group";
        }
        field(5232686; "Avail. Loc. Group Prod.Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Prod.Model';
            Description = 'FN BEDAV SF 19.05.16';
            TableRelation = "Location Group";
        }
        field(5232687; "Avail. Loc. Group Prod.Ingred."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Prod.Ingred.';
            Description = 'FN BEDAV SF 19.05.16';
            TableRelation = "Location Group";
        }
        field(5232688; "Avail. Loc. Group Ass. Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Ass. Model';
            Description = 'FN BEDAV SF 09.05.16';
            TableRelation = "Location Group";
        }
        field(5232689; "Avail. Loc. Group Ass. Ingred."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Ass. Ingredient';
            Description = 'FN BEDAV SF 09.05.16';
            TableRelation = "Location Group";
        }
        field(5232690; "Avail. Loc. Group Purchase"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Purchase';
            Description = 'FN WHS';
            TableRelation = "Location Group";
        }
        field(5232691; "Avail. Loc. Group Sales"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Sales';
            Description = 'FN WHS';
            TableRelation = "Location Group";
        }
        field(5232692; "Avail. Loc. Group Inventory"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Inventory';
            Description = 'FN WHS';
            TableRelation = "Location Group";
        }
        field(5232693; "Avail. Inventory Zone Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Inventory Zone Group';
            Description = 'FN WHS';
            TableRelation = "Zone Group";
        }
        field(5232694; "Allocation Zone Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Zone Group';
            Description = 'FN WHS';
            TableRelation = "Zone Group";
        }
        field(5232695; "2 Step Multip. allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = '2 Step Multipicking allowed';
            Description = 'FN WHS Multipicking 2 Step';

            trigger OnValidate()
            begin
                // Fashion WHS...
                // BEDAV FL 07.04.16...
                if not "2 Step Multip. allowed" then begin
                    "2 St. Multip. S. O. max. Lines" := 0;
                    "2 St. Multip. S. O. max. Qty" := 0;
                    "2 St. Multip. S. O. max. SKU Q" := 0;
                    "2 St. Multip. max. No. of S. O" := 0;
                    "2 St. Multip. Pick from Zone" := '';
                end;
                // ...BEDAV FL 07.04.16
                //  ...Fashion WHS
            end;
        }
        field(5232696; "2 St. Multip. S. O. max. Lines"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Lines';
            Description = 'FN WHS Multipicking 2 Step';
            MinValue = 0;
        }
        field(5232697; "2 St. Multip. S. O. max. Qty"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. Qty';
            Description = 'FN WHS Multipicking 2 Step';
            MinValue = 0;
        }
        field(5232698; "2 St. Multip. S. O. max. SKU Q"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. S. O. max. SKU Q';
            Description = 'FN WHS Multipicking 2 Step';
            MinValue = 0;
        }
        field(5232699; "2 St. Multip. max. No. of S. O"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. max. No. of S. O';
            Description = 'FN WHS Multipicking 2 Step';
            MinValue = 0;
        }
        field(5232700; "2 St. Multip. Pick from Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = '2 St. Multip. Pick from Zone';
            Description = 'FN WHS Multipicking 2 Step';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD(Code));
        }
        field(5232701; "Transfer with Invoice/Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer with Invoice/Credit Memo';
            Description = 'FN BEDAV TJ 08.02.17';
        }
        field(5232702; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            Description = 'FN BEDAV TJ 08.02.17';
            TableRelation = Vendor WHERE(Blocked = CONST(" "));

            trigger OnValidate()
            var
                InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
            begin
                if ("Buy-from Vendor No." <> '') and ("Sell-to Customer No." <> '') then
                    InnercompanyPostingMgt_LC.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232703; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Description = 'FN BEDAV TJ 08.02.17';
            TableRelation = Customer;

            trigger OnValidate()
            var
                InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
            begin
                if ("Buy-from Vendor No." <> '') and ("Sell-to Customer No." <> '') then
                    InnercompanyPostingMgt_LC.CheckCustomerAndVendor(Rec);
            end;
        }
        field(5232704; "Avail. Loc. Group Sales Order"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Avail. Loc. Group Sales Order';
            Description = 'FN beterna THK 07.07.17';
            TableRelation = "Location Group";
        }
        field(5232705; "Loc.Group Filter UnitCost Calc"; Code[10])
        {

            Caption = 'Loc.Group Filter Unit Cost Calculate';
            DataClassification = CustomerContent;
            Description = 'FN beterna SFI 08.06.18';
            TableRelation = "Location Group";
        }
        field(5232706; "Area"; Code[10])
        {

            Caption = 'Area';
            DataClassification = CustomerContent;
            Description = 'FN beterna FD 05.09.18';
        }
        field(5232707; "Area Name"; Text[30])
        {

            CalcFormula = Lookup (Area.Text WHERE(Code = FIELD(Area)));
            Caption = 'Area Name';
            Description = 'FN beterna FD 05.09.18';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
