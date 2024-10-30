/// <summary>
/// [fn-core]
/// Modules: [scancheck] [restacking] [price-management] [core-data-creation] [inventory-valuation]
/// </summary>
table 5079200 "BET FN Fashion Setup"
{
    // Fashion DISTR, [e-mail], INV, [nos], OV, PK, [commission], SM, WHS
    // 
    // BEDAV USC 25.10.12 Feld 87 "Non Def. Doc. Dim from System" entfernt
    // BEDAV USC 29.01.13 Feld 5079401 "Posted Retail Price Reductions" angelegt
    // BEDAV USC 07.06.13 Feld 500..501 angelegt
    // BEDAV USC 04.07.13 Feld 500..501 Name, Caption und Funktionsweise geändert
    // BEDAV BSF 11.03.14 - OV neues Feld "Order Proposal Nos."
    // FN WHS "Purch. Location Group" entfernt, da auf die Lagerorte verschoben
    // BEDAV THK 23.04.14 - Feld 5232711 angelegt
    // BEDAV FL 12.05.14 Feld 86000, wird ausschließlich in der Tabelle 86000 für die automatische Anlage der Nr. Serien je Mandant verwendet!!!
    // BEDAV FL 26.09.14 Feld 99 "Non Gross Sales Price necess." --> wenn dieser Haken gesetzt ist, dann ist kein zwingender Lagerwert VK in Zugangsposten notwendig
    // BEDAV USC 30.09.14 Feld 20 Replacements entfernt
    // BEDAV SF 26.03.15 new field 5232712
    // BEDAV SF 28.03.15 new field 5232713..5232714
    // BEDAV SF 29.03.15 new field 5232715
    // BEDAV CLI 06.08.15 Feld 5232718 hinzugefügt
    // BEDAV MTH 07.08.15 Neues Feld Delivery 613 "Distribution Nos." - Order Split
    // BEDAV USC 26.08.15 Feld 310 Receipt Propose Qty. entfernt, das es nirgends verwendet wird (Ticket 523)
    // BEDAV USC 14. + 15.10.15 BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 06.11.15 Feld "Purchase only allowed variants" entfernt, Steuerung muss auf Kreditor erfolgen
    // BEDAV FD 17.12.15 Felder 102..104 für Sanktionsverwaltung (SM)
    // BEDAV FD 18.12.15 Vorgabe von Reduzierungsebene für die Erfassung von Bruttopreisabschriften
    // BEDAV SF 04.03.16 new field 106
    // BEDAV SF 09.03.16 new fields 107..110
    // BEDAV SF 10.03.16 new field 111
    // BEDAV ASH 160314 Felder 5079402 - 5079405 (Lagerkorrekturbelege)
    // BEDAV SF 15.03.16 new fields 120..125 (Delete OLD Datas)
    // BEDAV SF 23.03.16 new fields 700..702
    // BEDAV USC 05.04.16 nicht benötigte Felder gelöscht:
    //                      - 610 Phys. Inventory Nos.
    //                      - 611 Inventory Adjustment Nos.
    //                      - 612 Phys. Inventory Doc. Nos.
    //                      - 73 NOS Receipt Tolerance Days
    //                      - 74 Print Report Description
    // BEDAV CLI 06.04.16 neues Feld 5407701 Check Warehouse Employee  Prüfe Lagermitarbeiter  Boolean
    // BEDAV SF 09.05.16  new field 5232719
    // BEDAV SF 19.05.16  new field 5232720
    // BEDAV SF 14.06.16 new field 5232721
    // beterna DAN 27.10.17 Feld 35 Standard-Retourenlager, Feld 5407802 man. Umschichtung
    // beterna DAN 09.11.17 Felder 800, 801 für Handling Kreditorenfarbe
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)
    //                      alle Posting Group-Felder auf Code20 umgestellt (Upgrade NAV2018)
    // beterna DAN 10.04.18 Post direct Transfer with FN
    // beterna MTH 08.10.18 Feld 5407837 "Collective Invoice Nos."
    // beterna CLI 02.11.18 #1117 - Field 51 Create Item from Description
    // beterna SKe 27.05.2019 - Field 5407838..5407841.
    // beterna KWE 06.12.2019 - Field 5407853..5407854
    // beterna KWE 09.12.2019 - Field 5407855..5407859

    Caption = 'BE-terna Fashion Setup';
    DataCaptionFields = "Key";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Key"; Code[10])
        {
            Caption = 'Key';
        }
        field(2; "Central Warehouse Whole Sale"; Code[10])
        {
            Caption = 'Central Warehouse Whole Sale';
            TableRelation = Location;
        }
        field(3; "Central Warehouse Retail"; Code[10])
        {
            Caption = 'Central Warehouse Retail';
            TableRelation = Location;
        }
        field(4; "Single Ident Allowed"; Boolean)
        {
            Caption = 'Single Ident Allowed';
        }
        field(5; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            OptionCaption = 'incl. VAT,excl. VAT';
            OptionMembers = "incl. VAT","excl. VAT";
        }
        field(6; "Default Distribution Option"; Option)
        {
            Caption = 'Default Distribution Option';
            InitValue = Ranking;
            OptionCaption = 'Proposal,Packing Unit,Ranking';
            OptionMembers = Proposal,"Packing Unit",Ranking;
        }
        field(7; "Create EAN card automaticly"; Boolean)
        {
            Caption = 'Create EAN card automatically';
            InitValue = true;
        }
        field(8; "Tracking Code Group Ident"; Code[20])
        {
            Caption = 'Tracking Code Group Ident';
            TableRelation = "Item Tracking Code";
        }
        field(9; "Tracking Code Single Ident"; Code[20])
        {
            Caption = 'Tracking Code Single Ident';
            TableRelation = "Item Tracking Code";
        }
        field(10; "Negativ Inventory allowed"; Boolean)
        {
            Caption = 'Negativ Inventory allowed';
        }
        field(11; "Group Ident Nos."; Code[20])
        {
            Caption = 'Group Ident Nos.';
            TableRelation = "No. Series";
        }
        field(12; "Single Ident Nos."; Code[20])
        {
            Caption = 'Single Ident Nos.';
            TableRelation = "No. Series";
        }
        field(15; "EAN Codes"; Code[20])
        {
            Caption = 'EAN Codes';
            TableRelation = "No. Series";
        }
        field(16; Redistribution; Code[20])
        {
            Caption = 'Redistribution';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteTag = '25.0';
            ObsoleteReason = '#33434 Field will be removed, because of usage.';
        }
        field(17; "Label Print Job Nos."; Code[20])
        {
            Caption = 'Label Print Job Nos.';
            TableRelation = "No. Series";
        }
        field(18; "Retail Price Reductions"; Code[20])
        {
            Caption = 'Retail Price Reductions';
            TableRelation = "No. Series";
        }
        field(19; Distributions; Code[20])
        {
            Caption = 'Distributions';
            TableRelation = "No. Series";
        }
        field(21; Gratifications; Code[20])
        {
            Caption = 'Gratifications';
            TableRelation = "No. Series";
        }
        field(22; Stocktakings; Code[20])
        {
            Caption = 'Stocktakings';
            TableRelation = "No. Series";
        }
        field(23; Allocations; Code[20])
        {
            Caption = 'Allocations';
            TableRelation = "No. Series";
        }
        field(25; "Receipt Book"; Code[20])
        {
            Caption = 'Receipt Book';
            TableRelation = "No. Series";
        }
        field(26; "Sales Order Corrections"; Code[20])
        {
            Caption = 'Sales Order Corrections';
            TableRelation = "No. Series";
        }
        field(27; "Sales Distribution"; Code[20])
        {
            Caption = 'Sales Distribution';
            TableRelation = "No. Series";
        }
        field(28; "Stocktaking Bin Check"; Code[20])
        {
            Caption = 'Stocktaking Bin Check';
            TableRelation = "No. Series";
        }
        field(29; Productplanning; Code[20])
        {
            Caption = 'Productplanning';
            TableRelation = "No. Series";
        }
        field(30; "Consignment Invoices"; Code[20])
        {
            Caption = 'Consignment Invoices';
            TableRelation = "No. Series";
        }
        field(31; "Whole Sale Price List"; Code[20])
        {
            Caption = 'Whole Sale Price List';
            TableRelation = "No. Series";
        }
        field(33; Replenishments; Code[20])
        {
            Caption = 'Replenishments';
            TableRelation = "No. Series";
        }
        field(34; "Posted Sales Order Corrections"; Code[20])
        {
            Caption = 'Posted Sales Order Corrections';
            TableRelation = "No. Series";
        }
        field(35; "Default Return Location"; Code[10])
        {
            Caption = 'Default Return Location';
            Description = 'beterna DAN 27.10.17';
            TableRelation = Location;
        }
        field(36; "Post direct Transfer with FN"; Boolean)
        {

            Caption = 'Post direct Transfer with FN';
            Description = 'beterna DAN 10.04.18';
            InitValue = true;
        }
        field(40; FDim1; Code[20])
        {
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(41; FDim2; Code[20])
        {
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(42; FDim3; Code[20])
        {
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(44; FDim4; Code[20])
        {
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(45; FDim5; Code[20])
        {
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(46; FDim6; Code[20])
        {
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(47; FDim7; Code[20])
        {
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(48; FDim8; Code[20])
        {
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(49; FDim9; Code[20])
        {
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(50; FDim10; Code[20])
        {
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimensions";

            trigger OnValidate()
            begin
                CheckEntries();
            end;
        }
        field(61; "Division used"; Boolean)
        {
            Caption = 'Division used';
            InitValue = true;
        }
        field(62; "Main Waregroups used"; Boolean)
        {
            Caption = 'Main Waregroups used';
            InitValue = true;
        }
        field(63; "Brands used"; Boolean)
        {
            Caption = 'Brands used';
        }
        field(65; "Use Calendar for Purchase"; Boolean)
        {
            Caption = 'Use Calendar for Purchase';
        }
        field(66; "Use Calendar for Sale"; Boolean)
        {
            Caption = 'Use Calendar for Sale';
        }
        field(68; "Save Lot-No.-Info-Record"; Boolean)
        {
            Caption = 'Save Lot-No.-Info-Record';
        }
        field(69; "Save Serial-No.-Info-Record"; Boolean)
        {
            Caption = 'Save Serial-No.-Info-Record';
        }
        field(70; "Purch. Invoice updates Receipt"; Boolean)
        {
            Caption = 'Purch. Invoice updates Receipt';
        }
        field(71; "Printjob One Piece One Line"; Boolean)
        {
            Caption = 'Printjob One Piece One Line';
        }
        field(75; "Retail Price Group"; Code[10])
        {
            Caption = 'Retail Price Group';
            TableRelation = "Customer Price Group";
        }
        field(77; "Item Creation Season Change"; Boolean)
        {
            Caption = 'Item Creation Season Change';
        }
        field(78; "Filter empty lines (Purchase)"; Boolean)
        {
            Caption = 'Filter empty lines (Purchase)';
        }
        field(14; "Img Attachment Type (Purchase)"; Code[10])
        {
            Caption = 'Img Attachment Type (Purchase)';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = const(Database::"Purchase Line"));
        }
        field(20; "Img Attachment Type (Sales)"; Code[10])
        {
            Caption = 'Img Attachment Type (Sales)';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = const(Database::"Sales Line"));
        }
        field(79; "Filter empty lines (Sales)"; Boolean)
        {
            Caption = 'Filter empty lines (Sales)';
        }
        field(80; "Complete Whse. Receipts"; Boolean)
        {
            Caption = 'Complete Whse. Receipts';
        }
        field(81; "Complete Whse. Shipment"; Boolean)
        {
            Caption = 'Complete Whse. Shipment';
        }
        field(82; "Sales Preorder Order Type"; Code[10])
        {
            Caption = 'Sales Preorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));

            trigger OnValidate()
            begin
                if ("Sales Preorder Order Type" <> '') and ("Sales Preorder Order Type" = "Sales Reorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Sales Preorder Order Type"), FieldCaption("Sales Reorder Order Type"));
            end;
        }
        field(83; "Sales Reorder Order Type"; Code[10])
        {
            Caption = 'Sales Reorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));

            trigger OnValidate()
            begin
                if ("Sales Reorder Order Type" <> '') and ("Sales Reorder Order Type" = "Sales Preorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Sales Reorder Order Type"), FieldCaption("Sales Preorder Order Type"));
            end;
        }
        field(84; "Purch. Preorder Order Type"; Code[10])
        {
            Caption = 'Purch. Preorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));

            trigger OnValidate()
            begin
                if ("Purch. Preorder Order Type" <> '') and ("Purch. Preorder Order Type" = "Purch. Reorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Purch. Preorder Order Type"), FieldCaption("Purch. Reorder Order Type"));
            end;
        }
        field(85; "Purch. Reorder Order Type"; Code[10])
        {
            Caption = 'Purch. Reorder Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));

            trigger OnValidate()
            begin
                if ("Purch. Reorder Order Type" <> '') and ("Purch. Reorder Order Type" = "Purch. Preorder Order Type") then
                    Error(XMustNotBeLikeYErr, FieldCaption("Purch. Reorder Order Type"), FieldCaption("Purch. Preorder Order Type"));
            end;
        }
        field(86; "Sales Price per Shipment Date"; Boolean)
        {
            Caption = 'Sales Price per Shipment Date';
        }
        field(89; "Cumulative Availability"; Boolean)
        {
            Caption = 'Cumulative Availability';
        }
        field(90; Packages; Code[20])
        {
            Caption = 'Packages';
            TableRelation = "No. Series";
        }
        field(91; "Complete Transfer Order"; Boolean)
        {
            Caption = 'Complete Transfer Order';
        }
        field(92; "Use Colour Seasons"; Boolean)
        {
            Caption = 'Use Colour Seasons';
        }
        field(94; "NOS Proposal"; Code[20])
        {
            Caption = 'NOS Proposal';
            TableRelation = "No. Series";
        }
        field(95; Bundle; Code[20])
        {
            Caption = 'Bundles';
            TableRelation = "No. Series";
        }
        field(96; Advices; Code[20])
        {
            Caption = 'Advices';
            TableRelation = "No. Series";
        }
        field(98; "Disable Reservation"; Boolean)
        {
            Caption = 'Disable Reservation';

            trigger OnValidate()
            var
                ReservationEntry_LT: Record "Reservation Entry";
                ReservationEntriesExistingErr: Label 'Reservation Entries existing.';
            begin
                if "Disable Reservation" then begin
                    ReservationEntry_LT.Reset();
                    if not ReservationEntry_LT.IsEmpty() then
                        Error(ReservationEntriesExistingErr);
                end;
            end;
        }
        field(99; "Non Gross Sales Price necess."; Boolean)
        {
            Caption = 'Non Gross Sales Price necess.';
            Description = 'BEDAV FL 26.09.14';
        }
        field(100; "Shop Class Sales Period"; DateFormula)
        {
            Caption = 'Shop Class Sales Period';
            Description = 'BEDAV MTH 02.07.15';
        }
        field(101; "Calculation Type Shop Class"; Option)
        {
            Caption = 'Calculation Type Shop Class';
            Description = 'BEDAV MTH 17.07.15';
            OptionCaption = 'Share of Branches %,Turnover Distribution %';
            OptionMembers = "Share of Branches %","Turnover Distribution %";
        }
        field(102; "Default Sanction Account"; Code[20])
        {
            Caption = 'Default Sanction Acount';
            Description = 'SM, BEDAV FD 17.12.15';
            TableRelation = "G/L Account" where("Direct Posting" = const(true));
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';

            // trigger OnValidate()
            // var
            //     GLAccount_LT: Record "G/L Account";
            //     GLAccountDoesNotExistErr: Label 'GL Account %1 does not exist.', Comment = '%1';
            //     GLAccountIsNotDirectAccountErr: Label 'GL Account %1 is not a direct account.', Comment = '%1';
            // begin
            //     GLAccount_LT.Reset();
            //     if not GLAccount_LT.Get("Default Sanction Account") then
            //         Error(GLAccountDoesNotExistErr, "Default Sanction Account");

            //     if not GLAccount_LT."Direct Posting" then
            //         Error(GLAccountIsNotDirectAccountErr, "Default Sanction Account");
            // end;
        }
        field(103; "Sanction Nos."; Code[20])
        {
            Caption = 'Sanction Nos.';
            Description = 'SM, BEDAV FD 17.12.15';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(104; "Sanction Templ. Nos."; Code[20])
        {
            Caption = 'Sanction Templ. Nos.';
            Description = 'SM, BEDAV FD 17.12.15';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(105; "Default Reduction Level"; Option)
        {
            Caption = 'Default Reduction Level';
            Description = 'BEDAV FD 18.12.15';
            InitValue = "Item Colour";
            OptionCaption = 'Item,Item Colour';
            OptionMembers = Item,"Item Colour";
        }
        field(106; "Matrix View for non editable"; Code[10])
        {
            Caption = 'Matrixview for non editable';
            Description = 'BEDAV SF 04.03.16';
        }
        field(107; "Posted Advice Nos."; Code[20])
        {
            Caption = 'Posted Advice Nos.';
            Description = 'BEDAV SF 09.03.16';
            TableRelation = "No. Series";
        }
        field(108; "Dif. AdviceGenB. Posting Group"; Code[20])
        {
            Caption = 'Dif. Advice GenBus. Posting Group';
            Description = 'BEDAV SF 09.03.16';
            TableRelation = "Gen. Business Posting Group";
        }
        field(109; "Dif. Advice Reason Code"; Code[10])
        {
            Caption = 'Dif. Advice Dif. Advice Reason Code';
            Description = 'BEDAV SF 09.03.16';
            TableRelation = "Reason Code";
        }
        field(110; "Finish Advice automatically"; Boolean)
        {
            Caption = 'Finish Advice automatically';
            Description = 'BEDAV SF 09.03.16';
        }
        field(111; "Advice Qty.Diff.Type"; Option)
        {
            Caption = 'Adivce Qty.Diff.Type';
            Description = 'BEDAV SF 10.03.16';
            OptionCaption = 'Pos./Neg. Adj.,Purchase';
            OptionMembers = "Pos./Neg. Adj.",Purchase;
        }
        field(122; "Delete Printjobs"; DateFormula)
        {
            Caption = 'Delete Printjobs';
            Description = 'BEDAV SF 15.03.16';
        }
        field(124; "Delete Picking Proposals"; DateFormula)
        {
            Caption = 'Delete Picking Proposals';
            Description = 'BEDAV SF 15.03.16';
        }
        field(125; "Delete Session Events"; DateFormula)
        {
            Caption = 'Delete Session Events';
            Description = 'BEDAV SF 15.03.16';
        }
        field(126; "Delete EDI Event Journals"; DateFormula)
        {
            Caption = 'Delete EDI Event Journals';
            Description = 'Delete EDI Event Journals';
        }
        field(130; "Freight List Nos."; Code[20])
        {
            Caption = 'Freight List Nos.';
            Description = 'Fashion beterna SFI 12.06.18 LL';
            TableRelation = "No. Series";
        }
        field(131; "Registered Freight List Nos."; Code[20])
        {
            Caption = 'Registered Freight List Nos.';
            Description = 'Fashion beterna SFI 12.06.18 LL';
            TableRelation = "No. Series";
        }
        field(140; "Package Scan Nos."; Code[20])
        {
            Caption = 'Package Scans';
            TableRelation = "No. Series";
        }
        field(300; "Current Purchase Season"; Code[10])
        {
            Caption = 'Current Purchase Season';
            TableRelation = "BET FN Season";
        }
        field(301; "Current Sales Season"; Code[10])
        {
            Caption = 'Current Sales Season';
            TableRelation = "BET FN Season";
        }
        field(302; "Check Current Sales Season"; Boolean)
        {
            Caption = 'Check Current Sales Season';
        }
        field(308; "Current Season Of Evaluation"; Code[10])
        {
            Caption = 'Current Season Of Evaluation';
            TableRelation = "BET FN Season";
        }
        field(330; "PostWithemptGen.Bus.PosGr.allo"; Boolean)
        {
            Caption = 'Posting with empty Gen. Bus. Posting Gr. allowed';
            Description = 'BEDAV SF 18.03.16';
        }
        field(352; "Item Numbering"; Option)
        {
            Caption = 'Item Numbering';
            OptionCaption = 'Item,Item Category';
            OptionMembers = Item,"Item Category";
            ObsoleteState = Removed;
            ObsoleteReason = '#18466 Pending removal - field is no longer used.';
            ObsoleteTag = '21.1';
        }
        field(395; "Letter of Credits"; Code[20])
        {
            Caption = 'Letter of Credits';
            TableRelation = "No. Series";
        }
        field(405; "Default Colour"; Code[35])
        {
            Caption = 'Default Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colour";
        }
        field(550; "EDI EAN Items allowed"; Boolean)
        {
            Caption = 'EDI EAN Items allowed';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(600; "Process Chain Nos."; Code[20])
        {
            Caption = 'Process Chain Nos.';
            Description = 'PK';
            TableRelation = "No. Series";
        }
        field(613; "Delivery Distribution Nos."; Code[20])
        {
            Caption = 'Order Split Nos.';
            Description = 'Order Split';
            TableRelation = "No. Series";
        }
        field(700; "Test E-Mail Address"; Text[80])
        {
            Caption = 'Test E-Mail Address';
            Description = 'BEDAV SF 23.03.16';
        }
        field(800; "Use Vendor Colour as Internal"; Boolean)
        {
            Caption = 'Use Vendor Colour as Internal';
        }
        field(801; "Source for Colour Description"; Option)
        {
            Caption = 'Source for Colour Description';
            OptionCaption = 'Internal Colour,Vendor Colour,Statistic Colour';
            OptionMembers = "Internal Colour","Vendor Colour","Statistic Colour";
        }
        field(13; "Company Start ID No. Series"; Code[5])
        {
            Caption = 'Company Start ID No. Series';
            Description = 'FN MIG FL 12.05.14';
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18884 field unused';
        }
        field(5079400; "Reduction realized by transfer"; Boolean)
        {
            Caption = 'Reduction realized by transfer';
        }
        field(5079401; "Posted Retail Price Reductions"; Code[20])
        {
            Caption = 'Posted Retail Price Reductions';
            Description = 'BEDAV USC 29.01.13';
            TableRelation = "No. Series";
        }
        field(5079402; "Logistic Corr. Nos."; Code[20])
        {
            Caption = 'Logistic Corr. Nos.';
            Description = 'BEDAV ASH 160314';
            TableRelation = "No. Series";
        }
        field(5079403; "Logistic Corr. PostingGroup"; Code[20])
        {
            Caption = 'Logistic Corr. PostingGroup';
            Description = 'BEDAV ASH 160314';
            TableRelation = "Gen. Business Posting Group";
        }
        field(5079404; "Logistic Corr. Reason Code"; Code[10])
        {
            Caption = 'Logistic Corr. Reason Code';
            Description = 'BEDAV ASH 160314';
            TableRelation = "Reason Code";
        }
        field(5079405; "Posted Logistic Corr. Nos."; Code[20])
        {
            Caption = 'Posted Logistic Corr. Nos.';
            Description = 'BEDAV ASH 160314';
            TableRelation = "No. Series";
        }
        field(5232710; "Order Proposal Nos."; Code[20])
        {
            Caption = 'Order Proposal Nos.';
            Description = 'OV';
            TableRelation = "No. Series";
        }
        field(5232711; "Posted Gratifications"; Code[20])
        {
            Caption = 'Posted Gratifications';
            Description = 'BEDAV THK 23.04.14';
            TableRelation = "No. Series";
        }
        field(5232712; "Assembly Order with Produc.Bom"; Boolean)
        {
            Caption = 'Assembly Order with Produc.Bom';
            Description = 'BEDAV SF 26.03.15';
        }
        field(5232713; "Noti.LinkAddress Legal Details"; Text[100])
        {
            Caption = 'Notification Link Address Legal Details';
            Description = 'BEDAV SF 28.03.15';
        }
        field(5232714; "Use Item No. 2 in Reports"; Boolean)
        {
            Caption = 'Use Item No. 2 in Reports';
            Description = 'BEDAV SF 28.03.15';
        }
        field(5232715; "Use Phys. Inventory Query"; Boolean)
        {
            Caption = 'Use Phys. Inventory Query';
            Description = 'BEDAV SF 29.03.15';
        }
        field(5232716; "Gen. Bus. Posting Group Tr."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group Tr.';
            Description = 'BEDAV CZ 20.04.15';
            TableRelation = "Gen. Business Posting Group";
        }
        field(5232717; "Gen. Bus. Posting Gr. P. Inv."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Gr. P. Inv.';
            Description = 'BEDAV CZ 20.04.15';
            TableRelation = "Gen. Business Posting Group";
        }
        field(5232718; "Symb. Invalid Variants Matrix"; Code[3])
        {
            Caption = 'Symbols Invalid Variants Matrix';
            Description = 'BEDAV CLI 06.08.15';
        }
        field(5232719; "Availability with Assembly Ord"; Boolean)
        {
            Caption = 'Availability with Assembly Ord';
            Description = 'BEDAV SF 09.05.16';
        }
        field(5232720; "Availability with Prod.Orders"; Boolean)
        {
            Caption = 'Availability with Prod.Orders';
            Description = 'BEDAV SF 19.05.16';
        }
        field(5232721; "Availability with Trans.Order"; Boolean)
        {
            Caption = 'Availability with Transfer Order';
            Description = 'BEDAV SF 14.06.16';
        }
        field(5407700; "Test Database"; Boolean)
        {
            Caption = 'Test Database';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(5407701; "Check Warehouse Employee"; Boolean)
        {
            Caption = 'Check Warehouse Employee';
        }
        field(5407802; "Reg. Inv. Restacking Nos."; Code[20])
        {
            Caption = 'Reg. Inv. Restacking Nos.';
            Description = 'beterna DAN 27.10.17';
            TableRelation = "No. Series";
        }
        field(5407837; "Collective Invoice Nos."; Code[20])
        {

            Caption = 'Collective Invoice Nos.';
            Description = 'beterna MTH 08.10.18';
            TableRelation = "No. Series";
        }
        field(5407838; "Use Order Type (Variable) Sal."; Boolean)
        {

            Caption = 'Use Order Type (Variable) (Sales)';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407839; "Use Order Type (Variable) Pur."; Boolean)
        {

            Caption = 'Use Order Type (Variable) (Purchase)';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407840; "Centr. Whse. Def. Loc. In SO"; Boolean)
        {

            Caption = 'Use Central Whse. as Def. Location in Sales Order';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407841; "Use Item Category"; Boolean)
        {

            Caption = 'Use Item Category';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407842; "Use FN Item Variant"; Boolean)
        {

            Caption = 'Use Fashion Item Variant';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407843; "Init. Whse. Qty. to Ship"; Boolean)
        {

            Caption = 'Init. Qty. to Ship with 0 in Whse. Shipment';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407844; "Check Sales Doc. Ret. Reason"; Boolean)
        {

            Caption = 'Check Return Reason in Sales Documents';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407845; "Check Sales Doc. Unit Price"; Boolean)
        {

            Caption = 'Check Sales Price in Sales Documents';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407846; PostWithEmptVATBusPosGrAllowed; Boolean)
        {

            Caption = 'Posting with empty VAT Bus. Posting Gr. (Price) allowed';
            Description = 'beterna SKe 27.05.2019';
        }
        field(5407847; "Check PO Exp. Rec. Date"; Boolean)
        {

            Caption = 'Check Exp. Receipt Date in Purchase Order';
            Description = 'beterna SKe 04.06.2019';
        }
        field(5407848; "Check PO Order Date"; Boolean)
        {

            Caption = 'Check Order Date in Purchase Order';
            Description = 'beterna SKe 04.06.2019';
        }
        field(5407849; "Check Purch Doc. Ret. Reason"; Boolean)
        {

            Caption = 'Check Return Reason in Purchase Documents';
            Description = 'beterna SKe 04.06.2019';
        }
        field(5407850; "Check Whse. Ship. Status"; Boolean)
        {

            Caption = 'Whse. Shipment check Status ';
            Description = 'beterna SKe 20.06.2019';
        }
        field(5407851; "Check Whse. Ship Ship. Agent"; Boolean)
        {

            Caption = 'Whse. Shipment check Shipping Agent';
            Description = 'beterna SKe 20.06.2019';
        }
        field(5407852; "Item Variant mandatory for BOM"; Boolean)
        {

            Caption = 'Item Variant mandatory for BOM';
            Description = 'beterna SKe 08.08.2019';
        }
        field(5407853; "Allow Whse. Ship. Del. Before"; Date)
        {

            Caption = 'Allow Whse. Ship. Del. Before';
            Description = 'beterna KWE 06.12.2019';
        }
        field(5407854; "Allow Whse. Rcpt. Del. Before"; Date)
        {

            Caption = 'Allow Whse. Rcpt. Del. Before';
            Description = 'beterna KWE 06.12.2019';
        }
        field(5407855; "Allow Trans. Ship. Del. Before"; Date)
        {

            Caption = 'Allow Trans. Ship. Del. Before';
            Description = 'beterna KWE 09.12.2019';
        }
        field(5407856; "Allow Trans. Rcpt. Del. Before"; Date)
        {

            Caption = 'Allow Trans. Rcpt. Del. Before';
            Description = 'beterna KWE 09.12.2019';
        }
        field(5407857; "Allow Assembly Del. Before"; Date)
        {

            Caption = 'Allow Assembly Del. Before';
            Description = 'beterna KWE 09.12.2019';
        }
        field(5407858; "Allow Phys. Invt. Mod. Before"; Date)
        {

            Caption = 'Allow Phys. Invt. Mod. Before';
            Description = 'beterna KWE 09.12.2019';
        }
        field(5407859; "Allow Phys. Invt. Del. Before"; Date)
        {

            Caption = 'Allow Phys. Invt. Del. Before';
            Description = 'beterna KWE 09.12.2019';
        }
        field(5407860; "Default Rounded Price Code"; Code[10])
        {
            Caption = 'Default Rounded Price Code';
            TableRelation = "BET FN Rounded Prices Header".Code;
        }
        #region [scancheck]
        field(5407861; "Scan Check Nos."; Code[20])
        {
            Caption = 'Scan Check Nos.';
            Description = 'beterna SFI 06.04.20';
            TableRelation = "No. Series";
        }
        #endregion [scancheck]
        #region [core-data-creation]
        field(5407862; "Item Creation Purchase Price"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Item Creation Purchase Price List';
        }
        field(5407863; "Item Creation Sales Price"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Item Creation Sales Price List';
        }
        #endregion [core-data-creation]
        #region [price-management]
        field(5407864; "Price Mgt Sales Price List"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Price Mgt Sales Price List';
        }
        field(5407865; "Use Price Notif. Entry"; Boolean)
        {
            Caption = 'Use Price Notifications';
            InitValue = true;
            ObsoleteState = Pending;
            ObsoleteReason = '#31289 - Will be removed in the future';
            ObsoleteTag = '24.0';
            trigger OnValidate()
            var
                BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                ConfirmManagement: Codeunit "Confirm Management";
                UsePriceNotifEntryQst: Label 'Are you sure you want to switch to the new Price Management Location design?';
            begin
                if Rec."Use Price Notif. Entry" = true then
                    if ConfirmManagement.GetResponse(UsePriceNotifEntryQst, false) then
#pragma warning disable AL0432
                        BETFNPriceMgt.UpdatePriceMgtLocation();
#pragma warning restore AL0432
            end;
        }
        #endregion [price-management]
        #region [inventory-valuation]
        field(5594080; "Inventory Valuation Nos."; Code[20])
        {
            Caption = 'Inventory Valuation Nos.';
            TableRelation = "No. Series";
        }
        field(5594081; "Revaluation Journal Template"; Code[10])
        {
            Caption = 'Revaluation Journal Template';
            TableRelation = "Item Journal Template";
        }
        field(5594082; "Gen. Bus. Posting Group Reval."; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group Reval.';
            TableRelation = "Gen. Business Posting Group";
        }
        #endregion [inventory-valuation]
        #region [purch-order-split]
        field(5594083; "Split Order Nos."; Code[20])
        {
            Caption = 'Split Order Nos.';
            TableRelation = "No. Series";
        }
        #endregion [purch-order-split]
        #region [shadow-stock]
        field(5594090; "Pos.Adj.Shadow Posting Group"; Code[20])
        {
            Caption = 'Pos.Adj.Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }
        field(5594091; "Pos.Adj.Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Pos.Adj.Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
        }
        field(5594092; "Neg.Adj.Shadow Posting Group"; Code[20])
        {
            Caption = 'Neg.Adj.Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }
        field(5594093; "Neg.Adj.Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Neg.Adj.Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
        }
        field(5594094; "Transfer Shadow Inv.PostingGrp"; Code[20])
        {
            Caption = 'Transfer Shadow Inv.PostingGrp';
            TableRelation = "Inventory Posting Group";
        }
        field(5594095; "Transfer Shadow Posting Group"; Code[20])
        {
            Caption = 'Transfer Shadow Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }
        #endregion [shadow-stock]
        #region [restacking and pullback]
        field(5594100; "Pull Back Nos."; Code[20])
        {
            Caption = 'Pullback Nos.';
            TableRelation = "No. Series";
        }
        field(5594101; "Restacking Nos."; Code[20])
        {
            Caption = 'Restacking Nos.';
            TableRelation = "No. Series";
        }
        field(5594102; "Rest. default Max. Qty. To-Loc"; Decimal)
        {
            Caption = 'Restacking Default Max. Qty. To-Loc';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(5594103; "Restacking Scan Nos."; Code[20])
        {
            Caption = 'Restacking Scan Nos.';
            TableRelation = "No. Series";
        }
        #endregion [restacking and pullback]
        field(5594104; "Use FN Whse. Posting CODs"; Boolean)
        {
            Caption = 'Use BE-terna Fashion Posting';
            InitValue = true;
        }
        field(5594105; "Create Barcodes with BE-Code"; Boolean)
        {
            Caption = 'Create Barcodes with BE-Code';
            InitValue = true;
        }
        #region [deficiency]
        field(5594106; "Default Deficiency Account"; Code[20])
        {
            Caption = 'Default Deficiency Acount';
            TableRelation = "G/L Account" where("Direct Posting" = const(true));

            trigger OnValidate()
            var
                GLAccount_LT: Record "G/L Account";
                GLAccountDoesNotExistErr: Label 'GL Account %1 does not exist.', Comment = '%1';
                GLAccountIsNotDirectAccountErr: Label 'GL Account %1 is not a direct account.', Comment = '%1';
            begin
                GLAccount_LT.Reset();
                if not GLAccount_LT.Get("Default Deficiency Account") then
                    Error(GLAccountDoesNotExistErr, "Default Deficiency Account");

                if not GLAccount_LT."Direct Posting" then
                    Error(GLAccountIsNotDirectAccountErr, "Default Deficiency Account");
            end;
        }
        field(5594107; "Deficiency Nos."; Code[20])
        {
            Caption = 'Deficiency Nos.';
            TableRelation = "No. Series";
        }
        field(5594108; "Deficiency Tmplt Nos."; Code[20])
        {
            Caption = 'Deficiency Tmplt. Nos.';
            TableRelation = "No. Series";
        }
        # endregion [deficiency]
        field(5594110; "Consignment Calculation"; Enum "BET FN Consignment Calculation")
        {
            Caption = 'Consignment Calculation';
        }
        field(5594111; "Advanced Consignment Handling"; Boolean)
        {
            Caption = 'Advanced Consignment Handling';
            InitValue = true;
            ObsoleteState = Pending;
            ObsoleteReason = '#31289 - Will be removed in the future.';
            ObsoleteTag = '24.0';
        }
        field(5594112; "Consignment Invoicing"; Enum "BET FN Consignment Invoicing")
        {
            Caption = 'Consignment Invoicing';
        }
        field(5594113; "Suppress Commit"; Boolean)
        {
            Caption = 'Suppress Commit';
            InitValue = true;
        }
        field(5594114; "CsdrRets in SalesEntrsToRplnsh"; Boolean)
        {
            Caption = 'Consider Returns in Sales Entries to Replenish';
        }
        field(5594115; "Item Picture Level"; Enum "BET FN Item Picture Level")
        {
            Caption = 'Item Picture Level';
        }
        field(5594116; "Skip manual whse event test"; Boolean)
        {
            Caption = 'Skip Manual Whse.-Event Test';
        }
        #region [intercompany]
        field(5594117; "IC Order Nos."; Code[20])
        {
            Caption = 'IC Order Nos.';
            TableRelation = "No. Series".Code;
        }
        field(5594118; "IC Order Type (Sale)"; Code[10])
        {
            Caption = 'IC Order Type (Sale)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(24; "IC Order Type (Purchase)"; Code[10])
        {
            Caption = 'IC Order Type (Purchase)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        #endregion
        field(32; "Check Identcard existing"; Boolean)
        {
            Caption = 'Check Identcard existing';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(5594119; "Use FN Production Handling"; Boolean)
        {
            Caption = 'Use Fashion Production Handling';
            DataClassification = CustomerContent;
        }
        field(5594120; "Overwrite ExtDocNo on SlsHdr"; Boolean)
        {
            Caption = 'Overwrite External Document No. on Sales Order';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(37; "Advanced Invt Inf with Lots"; Boolean)
        {
            Caption = 'Advanced Inventory Information with Lots';
            DataClassification = CustomerContent;
        }
        field(38; "Over-Receipt Percent Handling"; Enum "BET FN Over-Receipt Check Type")
        {
            Caption = 'Over-Receipt Percent Handling';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Rec."Over-Receipt Percent Handling" <> xRec."Over-Receipt Percent Handling" then
                    Clear(Rec."Max. Over-Receipt %");
            end;
        }
        field(39; "Max. Over-Receipt %"; Decimal)
        {
            Caption = 'Maximum Over-Receipt %';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;

            trigger OnValidate()
            begin
                if Rec."Max. Over-Receipt %" <> 0 then
                    Rec.TestField("Over-Receipt Percent Handling", Rec."Over-Receipt Percent Handling"::Limited);
            end;
        }
        field(60; "Allow O.-Rec. without Wh. Rec."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Over-Receipt without Whse. Rec.';
        }
        field(64; "Under-Rec. Cancel Reason Code"; Code[10])
        {
            Caption = 'Under-Receipt Cancel Reason Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Cancel Reason".Code;
        }
    }

    keys
    {
        key(Key1; "Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        YouCannotDeleteErr: Label 'You cannot delete %1.', Comment = '%1: Fashion Setup';
    begin
        Error(YouCannotDeleteErr, TableCaption());
    end;

    var
        ValueEntry_GT: Record "Value Entry";
        XMustNotBeLikeYErr: Label '%1 must not be like %2.', Comment = '%1, %2';

    /// <summary>
    /// CheckEntries.
    /// </summary>
    procedure CheckEntries()
    var
        YouCannotChangeDimensionsErr: Label 'There are Postings. You can not change the dimensions.';
    begin
        ValueEntry_GT.Reset();
        if not ValueEntry_GT.IsEmpty() then
            Error(YouCannotChangeDimensionsErr);
    end;

    /// <summary>
    /// CheckIfReservationIsDisabled.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfReservationIsDisabled(): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        exit(FashionSetup_LT."Disable Reservation");
    end;

    /// <summary>
    /// IsTestDatabase.
    /// </summary>
    /// <param name="ShowErrorIfDatabasIsNoTestDatabase_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsTestDatabase(ShowErrorIfDatabasIsNoTestDatabase_P: Boolean): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashionSetup_LT.Reset();
        if not FashionSetup_LT.FindFirst() then
            exit(false);

        if ShowErrorIfDatabasIsNoTestDatabase_P then
            if not FashionSetup_LT."Test Database" then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Test Database"));

        exit(FashionSetup_LT."Test Database");
    end;
}

