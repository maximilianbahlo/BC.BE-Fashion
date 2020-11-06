/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079439 "Warehouse Shipment Line Ext" extends "Warehouse Shipment Line"
{
    // Fashion Keys:   Item No.,Location Code,Size Run,Size,Colour,Header Status,Shipment Date
    //                 Header Status
    //                 Source No.,Source Line No.,Source Subtype,Source Type
    //                 Item No.,Variant Code,Location Code  => Zuteilung
    //                 Allocation Document No.  => Zuteilung
    //                 Item No.,Location Code,Variant Code,Header Status,Shipment Date
    //                 Destination No.,Destination Type,Source Type,Source Subtype,Header Status  => CalcDeliveryStatus
    // 
    // Fashion MDE,Scan,WHS
    // 
    // BEDAV LT 06.01.15 UpdateAmountsToShip_FN nur bei Auftrag
    // BEDAV TK 02.09.2015 Ticket 205 TKFülle Betragsfelder
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV CLI 18.12.15 Anpassung Fkt. CreatePickDoc
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 13.03.2018 - #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 19.10.2018 - #1210 Berechnung Betrag auf WA-Zeile in Fkt. "FillWhseShpmtLineFields_FN" angepasst
    // beterna CLI 09.12.2018 - Feld 5079225Product Group Code im zuge Upgrade auf BC130 gelöscht
    // beterna CLI 30.07.2019 - Code-Isolierung: FN-Funktionen in COD5138701 "Whse. Shpt. Line Functions" ausgelagert:
    //                             - FillWhseShpmtLineFields_FN
    //                             - UpdateAmountsToShip_FN
    //                             - DeletePackageLines_FN
    //                        - Funktion "GetVariant_FN" wegen Nichtverwendung im Code gelöscht
    // beterna KWE 26.08.2019 - OnDelete(), Qty. to Ship - OnValidate(), Qty. to Ship (Base) - OnValidate(),
    //                          Variant Code - OnValidate() in COD5232641 ausgelagert

    // Alte Fashion Keys:
    // key(Key9; "Source Type", "Source Subtype", "Source No.", "Source Line No.", "Assemble to Order")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Qty. Outstanding", "Qty. Outstanding (Base)", Amount, "Amount (LCY)", "Amount Qty. to Ship", "Amount (LCY) Qty. to Ship";
    // }
    // key(Key10; "No.", "Source Type", "Source Subtype", "Source No.", "Source Line No.")
    // {
    //     MaintainSQLIndex = false;
    //     SumIndexFields = Quantity, "Qty. to Ship", "Qty. Shipped";
    // }
    // key(Key11; "Item No.", "Location Code", "Variant Code", "Due Date")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Qty. Outstanding (Base)", "Qty. Picked (Base)", "Qty. Shipped (Base)";
    // }
    // key(Key12; "Bin Code", "Location Code")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = Cubage, Weight;
    // }
    // key(Key13; "Item No.", "Location Code", "Size Run", Size, Colour, "Header Status", "Shipment Date")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Qty. Outstanding", "Qty. Outstanding (Base)", "Qty. to Ship";
    // }
    // key(Key14; "Header Status")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Qty. to Ship";
    // }
    // key(Key15; "Source No.", "Source Line No.", "Source Subtype", "Source Type")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key16; "Item No.", "Variant Code", "Location Code")
    // {
    // }
    // key(Key17; "Allocation Document No.")
    // {
    //     SumIndexFields = Quantity;
    // }
    // key(Key18; "Item No.", "Location Code", "Variant Code", "Header Status", "Shipment Date")
    // {
    //     SumIndexFields = "Qty. Outstanding", "Qty. Outstanding (Base)", "Qty. to Ship";
    // }
    // key(Key19; "Destination No.", "Destination Type", "Source Type", "Source Subtype", "Header Status")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = "Amount (LCY)";
    // }

    fields
    {
        field(5079200; "Allocation Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
            Description = 'FN';
        }
        field(5079202; "Sales Order Outst. Qty."; Decimal)
        {

            CalcFormula = Sum ("Sales Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                         "Document No." = FIELD("Source No."),
                                                                         "Line No." = FIELD("Source Line No.")));
            Caption = 'Sales Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);
            end;
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                SizesAss_LT: Record "Sizes Assigned";
                WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);

                if Size <> '' then begin
                    SizesAss_LT.Reset();
                    SizesAss_LT.Get("Size Run", Size);
                    "Size Sequence" := SizesAss_LT.Sequence;
                end else
                    "Size Sequence" := 0;
            end;
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ColAss_LT: Record "Colours Assigned";
                WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);

                if Colour <> '' then begin
                    ColAss_LT.Reset();
                    ColAss_LT.Get("Item No.", Colour);
                    "Colour Description" := ColAss_LT."Colour Description";
                end else
                    "Colour Description" := '';
            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
        }
        field(5079224; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079226; "Header Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Header Status';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(5079227; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079228; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Description = 'FN';
            Editable = false;
        }
        field(5079229; Comment; Boolean)
        {

            CalcFormula = Exist ("Sales Comment Line" WHERE("Document Type" = CONST(Order),
                                                            "No." = FIELD("Source No."),
                                                            "Document Line No." = FIELD("Source Line No.")));
            Caption = 'Comment';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079230; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            Description = 'FN';
            Editable = false;
        }
        field(5079231; "Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
        }
        field(5079232; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079233; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079234; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079235; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
            Description = 'FN';
        }
        field(5079236; "Amount Qty. to Ship"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount Qty. to Ship';
            Description = 'FN';
            Editable = false;
        }
        field(5079237; "Amount (LCY) Qty. to Ship"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY) Qty. to Ship';
            Description = 'FN';
            Editable = false;
        }
        field(5079238; "Quantity in Package"; Decimal)
        {

            CalcFormula = Sum ("Package Line".Quantity WHERE("Shipment No." = FIELD("No."),
                                                             "Shipment Line No." = FIELD("Line No.")));
            Caption = 'Quantity in Package';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079239; "Line Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Line Discount Amount';
            Description = 'FN';
        }
        field(5079240; "Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Line Amount';
            Description = 'FN';
        }
        field(5079241; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5079242; "Inv. Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079243; "VAT Clause Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Clause Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Clause";
        }
        field(5079244; "Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            Description = 'FN';
        }
        field(5079245; "Currency Code Sug. Ret. Price"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Suggested Retail Price';
            Description = 'FN';
        }
        field(5079246; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            Description = 'FN';
            Editable = false;
            TableRelation = "Customer Price Group";
        }
        field(5232650; "Zone for Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            Description = 'FN WHS';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5232651; "Assigned User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned User ID';
            Description = 'FN WHS';
            TableRelation = "Warehouse Employee" WHERE("Location Code" = FIELD("Location Code"));
        }
        field(5407507; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Description = 'FN Scan';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;
        }
        field(5407508; "Quantity for manual Package"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity for manual Package';
            DecimalPlaces = 0 : 2;
            Description = 'FN Scan';
            MinValue = 0;

            trigger OnValidate()
            var
                ScanMgt_LC: Codeunit "General Scan Mgt.";
            begin
                // Fashion Scan...
                ScanMgt_LC.CheckQtyManualPackage(Rec);
                // ...Fashion Scan
            end;
        }
        field(5407509; "Qty. Packed TMP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Packed TMP';
            Description = 'FN MDE BEDAV FL 11.03.16 --> nur tmp. gefüllt / in MDE Kommissionierung verwendet';
        }
        field(5407510; "Total Volumen"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Volumen';
            Description = 'FN MDE BEDAV FL 11.03.16 --> nur tmp. gefüllt / in MDE Kommissionierung verwendet';
        }
        field(5407511; "Total Gross Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Gross Weight';
            Description = 'FN MDE BEDAV FL 11.03.16 --> nur tmp. gefüllt / in MDE Kommissionierung verwendet';
        }
    }
}
